import os
os.environ.setdefault("DJANGO_SETTINGS_MODULE", "djangoProject.settings")

from django import setup
setup()

from faker import Faker
from myApp.models import *  # 请根据实际的应用名称修改

# 创建 Faker 实例
fake = Faker()

# 生成并插入 30 个随机用户
def generate_random_users(num_users=30):
    for _ in range(num_users):
        # 使用 Faker 生成随机数据
        username = fake.email()  # 随机生成用户名
        password = fake.password()  # 随机生成密码
        creatTime = fake.date()  # 随机生成创建日期

        # 创建用户对象并保存到数据库
        user = User(username=username, password=password, creatTime=creatTime)
        user.save()

# 调用函数插入 30 个随机用户
# generate_random_users(30)

# 生成并插入随机用户评分数据
def generate_random_ratings(num_ratings=100):
    users = User.objects.all()  # 获取所有用户
    books = BookList.objects.all()  # 获取所有书籍

    for _ in range(num_ratings):
        # 随机选择用户和书籍
        user = fake.random_element(users)
        book = fake.random_element(books)

        # 检查该用户是否已对该书籍评分
        if UserBookRating.objects.filter(user=user, book=book).exists():
            continue  # 如果已评分，跳过这个评分

        # 随机生成评分 (1 到 5 之间)
        rating = round(fake.random_number(1, 5), 1)

        # 创建评分对象并保存到数据库
        rating_obj = UserBookRating(user=user, book=book, rating=rating)
        rating_obj.save()

# 调用函数生成 100 条评分数据
generate_random_ratings(100)
