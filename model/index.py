import os

import numpy as np

os.environ.setdefault("DJANGO_SETTINGS_MODULE", "djangoProject.settings")
from django import setup
setup()

from myApp.models import *


class MF:
    def __init__(self, R, k=2, alpha=0.1, beta=0.8, iterations=10):
        """
        初始化矩阵分解模型
        R: 用户-物品评分矩阵
        k: 隐藏因子的数量（即矩阵分解后的维度）
        alpha: 学习率
        beta: 正则化参数
        iterations: 训练的迭代次数
        """
        self.R = R  # 用户-物品评分矩阵
        self.k = k  # 隐藏因子的数量
        self.alpha = alpha  # 学习率
        self.beta = beta  # 正则化参数
        self.iterations = iterations  # 训练迭代次数
        self.num_users, self.num_items = R.shape  # 获取用户数和物品数

        # 随机初始化用户矩阵P和物品矩阵Q
        self.P = np.random.rand(self.num_users, self.k)
        self.Q = np.random.rand(self.num_items, self.k)

        # 用户和物品的偏置项
        self.b_u = np.zeros(self.num_users)
        self.b_i = np.zeros(self.num_items)
        # 全局偏置项（全体用户对全体物品的平均评分）
        self.b = np.mean(R[R > 0])

    def full_matrix(self):
        """
        计算完整的评分矩阵
        该矩阵包含每个用户对所有物品的预测评分
        """
        return self.b + self.b_u[:, np.newaxis] + self.b_i[np.newaxis, :] + self.P.dot(self.Q.T)

    def train(self):
        """
        训练模型
        使用随机梯度下降算法（SGD）来优化用户和物品的特征矩阵
        """
        for _ in range(self.iterations):
            for i in range(self.num_users):
                for j in range(self.num_items):
                    if self.R[i][j] > 0:  # 仅考虑用户评分过的物品
                        # 计算预测评分与实际评分之间的误差
                        eij = self.R[i][j] - self.full_matrix()[i][j]
                        for f in range(self.k):
                            # 更新用户矩阵P和物品矩阵Q的隐因子
                            self.P[i][f] += self.alpha * (2 * eij * self.Q[j][f] - self.beta * self.P[i][f])
                            self.Q[j][f] += self.alpha * (2 * eij * self.P[i][f] - self.beta * self.Q[j][f])
                        # 更新用户和物品的偏置项
                        self.b_u[i] += self.alpha * (eij - self.beta * self.b_u[i])
                        self.b_i[j] += self.alpha * (eij - self.beta * self.b_i[j])
            # 输出每轮的误差（用于调试和查看训练效果）
            cost = self.compute_cost()
            # print(f"迭代 {_ + 1}：成本 {cost}")

    def compute_cost(self):
        """
        计算当前模型的总误差
        """
        cost = 0
        for i in range(self.num_users):
            for j in range(self.num_items):
                if self.R[i][j] > 0:
                    eij = self.R[i][j] - self.full_matrix()[i][j]
                    cost += eij**2
                    for f in range(self.k):
                        cost += (self.beta / 2) * (self.P[i][f]**2 + self.Q[j][f]**2)
        return cost


def getAllData():
    """
    获取用户评分数据，返回一个列表，每个元素是一个元组 (用户ID, 图书ID, 评分)
    这里假设评分数据存储在 UserBookRating 表中
    """
    ratings = UserBookRating.objects.all()  # 获取所有评分记录

    # 将查询结果转化为元组列表，格式为 (用户ID, 图书ID, 评分)
    data = [(rating.user.id, rating.book.id, rating.rating) for rating in ratings]

    return data


def getUIMat(obs_dataset):
    """
    将用户评分数据转化为用户-物品评分矩阵
    """
    users = list(set([x[0] for x in obs_dataset]))  # 获取所有唯一用户
    items = list(set([x[1] for x in obs_dataset]))  # 获取所有唯一物品（图书）

    # 为用户和图书创建索引映射
    user_index = {user: idx for idx, user in enumerate(users)}
    item_index = {item: idx for idx, item in enumerate(items)}

    # 初始化评分矩阵R
    R = np.zeros((len(users), len(items)))
    for user_id, item_id, rating in obs_dataset:
        R[user_index[user_id], item_index[item_id]] = rating  # 填充评分矩阵

    return R

def getRandomHotBooksFromDB(count=12, exclude_ids=None):
    """
    从数据库获取随机热门图书作为兜底推荐
    
    Args:
        count: 需要获取的图书数量
        exclude_ids: 需要排除的图书ID列表
    
    Returns:
        list: 图书ID列表
    """
    if exclude_ids is None:
        exclude_ids = []
    
    try:
        # 优先获取高评分图书（评分 >= 7.5）
        high_rated_books = BookList.objects.filter(
            rate__gte='7.5'
        ).exclude(
            id__in=exclude_ids
        ).order_by('?')[:count]
        
        result_ids = [book.id for book in high_rated_books]
        
        # 如果高评分图书不够，补充其他图书
        if len(result_ids) < count:
            additional_count = count - len(result_ids)
            additional_books = BookList.objects.exclude(
                id__in=exclude_ids + result_ids
            ).order_by('-rate')[:additional_count]  # 按评分排序
            
            result_ids.extend([book.id for book in additional_books])
        
        return result_ids[:count]
        
    except Exception as e:
        print(f"获取随机热门图书时发生错误: {e}")
        # 最基础的兜底策略
        try:
            basic_books = BookList.objects.exclude(
                id__in=exclude_ids
            ).order_by('id')[:count]
            return [book.id for book in basic_books]
        except:
            return []  # 如果连基础查询都失败，返回空列表


def modelFn(each_user):
    """
    基于协同过滤算法为指定用户推荐图书
    增强了异常处理和多层兜底机制
    """
    try:
        startList = getAllData()  # 获取所有评分数据
        
        # 如果没有评分数据，返回热门图书
        if not startList or len(startList) == 0:
            print("没有评分数据，返回随机热门图书")
            return getRandomHotBooksFromDB(12)
        
        # 验证评分数据的质量
        if len(startList) < 5:  # 评分数据太少
            print(f"评分数据过少({len(startList)}条)，返回随机热门图书")
            return getRandomHotBooksFromDB(12)
        
        obs_dataset = [(user_id, item_id, rating) for user_id, item_id, rating in startList]  # 准备数据
        
        # 验证数据集
        if not obs_dataset:
            raise ValueError("处理后的数据集为空")
        
        R = getUIMat(obs_dataset)  # 创建用户-物品评分矩阵
        
        # 验证评分矩阵
        if R.shape[0] == 0 or R.shape[1] == 0:
            raise ValueError(f"评分矩阵维度异常: {R.shape}")
        
        # 获取所有用户和图书的ID列表
        users = list(set([x[0] for x in obs_dataset]))
        items = list(set([x[1] for x in obs_dataset]))  # 这些是真实的图书ID
        
        # 创建用户和图书的索引映射
        user_index = {user: idx for idx, user in enumerate(users)}
        item_index = {item: idx for idx, item in enumerate(items)}
        
        # 确保用户ID在有效范围内
        if each_user not in user_index:
            # 如果用户不在评分数据中，返回热门图书
            print(f"用户ID {each_user} 不在评分数据中，返回随机热门图书")
            return getRandomHotBooksFromDB(12)
        
        user_idx = user_index[each_user]  # 获取用户在矩阵中的索引
        
        # 验证用户索引
        if user_idx < 0 or user_idx >= R.shape[0]:
            raise ValueError(f"用户索引超出范围: {user_idx}")
        
        # 创建并训练MF模型
        mf = MF(R, k=min(10, min(R.shape) - 1), alpha=0.05, beta=0.02, iterations=50)  # 动态调整k值
        mf.train()  # 训练模型
        
        # 获取指定用户的预测评分
        user_ratings = mf.full_matrix()[user_idx].tolist()
        
        # 验证预测结果
        if not user_ratings or len(user_ratings) != len(items):
            raise ValueError("预测评分结果异常")
        
        # 生成推荐的图书列表，将矩阵索引转换回真实的图书ID
        topN = [(items[i], user_ratings[i]) for i in range(len(user_ratings)) if R[user_idx][i] == 0]  # 只推荐用户未评分的图书
        
        # 验证推荐候选
        if not topN:
            print("用户已对所有图书评分，返回随机热门图书")
            return getRandomHotBooksFromDB(12)
        
        topN = sorted(topN, key=lambda x: x[1], reverse=True)  # 根据预测评分排序
        recommended_book_ids = [book_id for book_id, _ in topN[:12]]  # 获取前12本推荐的图书ID
        
        # 验证推荐的图书ID是否存在于数据库中
        valid_book_ids = []
        for book_id in recommended_book_ids:
            try:
                if BookList.objects.filter(id=book_id).exists():
                    valid_book_ids.append(book_id)
            except Exception as e:
                print(f"验证图书ID {book_id} 时发生错误: {e}")
                continue
        
        # 如果有效推荐不足12本，用热门图书补充
        if len(valid_book_ids) < 12:
            print(f"有效推荐只有{len(valid_book_ids)}本，用随机热门图书补充")
            additional_books = getRandomHotBooksFromDB(
                12 - len(valid_book_ids), 
                exclude_ids=valid_book_ids
            )
            valid_book_ids.extend(additional_books)
        
        # 最终验证
        if not valid_book_ids:
            raise ValueError("所有推荐策略都未能产生有效结果")
        
        return valid_book_ids[:12]
        
    except Exception as e:
        # 所有推荐策略失败时的最终兜底
        print(f"推荐算法执行失败: {e}，使用最终兜底策略")
        try:
            return getRandomHotBooksFromDB(12)
        except Exception as fallback_error:
            print(f"兜底策略也失败: {fallback_error}，返回空列表")
            return []



if __name__ == '__main__':
    # 获取推荐图书的ID
    recommended_book_ids = modelFn(1)
    print(f"推荐的图书ID: {recommended_book_ids}")
    # 从数据库中获取推荐的图书
    bookRes = []
    for book_id in recommended_book_ids:
        book = BookList.objects.get(id=book_id)  # 根据图书ID获取图书信息
        bookRes.append(book.title)
    print(bookRes)