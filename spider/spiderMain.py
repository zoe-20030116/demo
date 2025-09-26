import random
import re
import time
import json
import os
import django
import requests
import pandas as pd
import csv
from lxml import etree
from datetime import datetime

# 设置DJANGO_SETTINGS_MODULE环境变量
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'djangoProject.settings')
# 初始化Django
django.setup()
from myApp.models import BookList


def header_x():
    # 随机获取一个headers
    user_agents = [
        'Mozilla/5.0 (Windows NT 6.1; WOW64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/39.0.2171.95 Safari/537.36',
        'Mozilla/5.0 (Windows NT 6.1; WOW64; rv:34.0) Gecko/20100101 Firefox/34.0',
        'Mozilla/5.0 (Windows NT 6.1; WOW64) AppleWebKit/534.57.2 (KHTML, like Gecko) Version/5.1.7 Safari/534.57.2',
        'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.114 Safari/537.36',
        'Mozilla/5.0 (Windows NT 6.1; WOW64) AppleWebKit/537.1 (KHTML, like Gecko) Chrome/21.0.1180.71 Safari/537.1 LBBROWSER',
        'Mozilla/5.0 (Windows NT 5.1) AppleWebKit/535.11 (KHTML, like Gecko) Chrome/17.0.963.84 Safari/535.11 SE 2.X MetaSr 1.0'
    ]

    headers = {
        "User-Agent": random.choice(user_agents)
    }
    return headers


class Spider(object):
    def __init__(self, tag, page=0):
        self.tag = tag
        self.page = page
        self.bookId = 0
        self.init()  # 初始化CSV文件

    def init(self):
        if not os.path.exists('./temp.csv'):
            with open('./temp.csv', 'a', newline='', encoding='utf-8') as f:
                writer = csv.writer(f)
                writer.writerow(
                    ["bookId", "tag", "title", "cover", "author", "press", "year", "pageNum", "price", "rate",
                     "startList", "summary", "detailLink", "createTime", "comment_len", "comment_list"])

    def main(self):
        for i in range(self.page, self.page + 1):  # 只爬取一页，可以根据需求修改
            print(f'{self.tag} 开始爬取第 {i + 1} 页')

            # 拼接url，start控制从哪一页开始
            url = f'https://book.douban.com/tag/{self.tag}?start={i * 20}&type=T'
            print(url)

            headers = header_x()
            resp = requests.get(url, headers=headers)
            html = etree.HTML(resp.text)

            lis = html.xpath("//div[@id='subject_list']/ul/li")

            # 遍历每本书的信息
            for li in lis:
                try:
                    # 书名
                    title = li.xpath("./div[@class='info']/h2/a/@title")[0]
                    # 缩略图链接
                    cover = li.xpath("./div[@class='pic']/a/img/@src")[0]
                    # 出版信息
                    pub_info = li.xpath("./div[@class='info']/div[@class='pub']/text()")[0].strip().split('/')

                    # 出版社
                    press = pub_info[-3] if len(pub_info) >= 3 else '未知'
                    # 出版年
                    year = pub_info[-2] if len(pub_info) >= 2 else '未知'

                    if '-' not in year:
                        year = f"{year}-01"  # 添加默认月份

                    # 评价人数
                    grade = li.xpath(".//span[@class='pl']/text()")[0].strip()
                    # 处理grade 提取数字
                    comment_len = re.findall(r"\d+", grade)[0]

                    # 子链接
                    detailLink = li.xpath("./div[@class='info']/h2/a/@href")[0]

                    # 请求子页面，获取详细书籍信息
                    resp_son = requests.get(detailLink, headers=headers)
                    html_son = etree.HTML(resp_son.text)

                    # ISBN
                    isbn = html_son.xpath("//span[@class='pl' and text()='ISBN:']/following-sibling::text()")
                    isbn = isbn[0].strip() if isbn else '未知'

                    # 获取详细的书籍信息
                    author = html_son.xpath("//span[@class='pl' and text()=' 作者']/following-sibling::a/text()")
                    author = author[0].strip() if author else '未知'

                    # 页数
                    pageNum = html_son.xpath("//span[@class='pl' and text()='页数:']/following-sibling::text()")
                    pageNum = pageNum[0].strip() if pageNum else '0'
                    pageNum = re.findall(r"\d+", pageNum)[0] if pageNum != '未知' else '0'

                    # 处理定价：只提取数字部分并转换为整数
                    price = html_son.xpath("//span[@class='pl' and text()='定价:']/following-sibling::text()")
                    price = price[0].strip() if price else '0'
                    price = re.findall(r"\d+\.?\d*", price)[0] if price != '未知' else '0'
                    price = str(int(float(price)))  # 将价格转换为整数并确保为字符串类型
                    # print(price, type(price))

                    # 评分
                    rate = html_son.xpath("//strong[@class='ll rating_num ']/text()")
                    rate = rate[0].strip() if rate else '0'

                    # 获取评分分布
                    startList = []
                    try:
                        startList = [float(x.text.replace('%', '')) for x in
                                     html_son.xpath('//span[@class="rating_per"]')]
                    except:
                        startList = [0, 0, 0, 0, 0]  # 默认值

                    # 简介
                    intro_elements = html_son.xpath("//div[@id='link-report']//div[@class='intro']/p/text()")
                    if intro_elements:
                        summary = ' '.join([text.strip() for text in intro_elements])
                    else:
                        summary = '未知'

                    # 获取评论
                    comment_list = []
                    for c in html_son.xpath('//ul/li[@class="comment-item"]'):
                        try:
                            userName = c.xpath('.//h3/span[@class="comment-info"]/a[1]/text()')[0]

                            # 获取星级评分
                            star_class = c.xpath('.//h3/span[@class="comment-info"]/span[1]/@class')[0]
                            star_match = re.search(r'\d+', star_class)
                            start = int(int(star_match.group()) / 10) if star_match else 0  # 如果没有匹配到，设置默认值为 0

                            userId = random.randint(1, 100)
                            createTime = c.xpath('.//h3/span[@class="comment-info"]/a[2]/text()')[0][:10]
                            content = c.xpath('.//p[@class="comment-content"]/span/text()')
                            use = int(c.xpath('.//h3/span[@class="comment-vote"]/span[1]/text()')[0])

                            # 处理 location
                            location_nodes = c.xpath(
                                './/h3/span[@class="comment-info"]/span[@class="comment-location"]/text()')
                            location = location_nodes[0] if location_nodes else "未知"

                            comment_list.append({
                                'userName': userName,
                                'start': start,
                                'bookId': self.bookId,
                                'userId': userId,
                                'createTime': createTime,
                                'content': content,
                                'use': use,
                                'location': location,
                            })
                        except Exception as e:
                            print(f"评论解析错误: {e}")
                            continue

                    commentList = json.dumps(comment_list)
                    createTime = time.strftime("%Y-%m-%d %H:%M:%S", time.localtime())

                    # 保存到CSV
                    self.save_to_csv([
                        isbn,
                        self.tag,
                        title,
                        cover,
                        author,
                        press,
                        year,
                        pageNum,
                        price,
                        rate,
                        json.dumps(startList),
                        summary,
                        detailLink,
                        createTime,
                        comment_len,
                        commentList,
                    ])

                    print(f"成功爬取: {title} (ID: {self.bookId})")
                    self.bookId += 1

                except Exception as e:
                    print(f"爬取错误: {e}")
                    continue

                # 设置每条数据的时间间隔，避免请求过于频繁
                time.sleep(0.5)

            print(f"{self.tag} 第 {i + 1} 页爬取完成！")

        print(f"{self.tag} 数据爬取完成！")

    def save_to_csv(self, rowData):
        with open('./temp.csv', 'a', newline='', encoding='utf-8') as f:
            writer = csv.writer(f)
            writer.writerow(rowData)

    def clearData(self):
        df = pd.read_csv('./temp.csv')
        df.dropna(inplace=True)
        df.drop_duplicates(inplace=True)
        print("总数据条数为%d" % df.shape[0])
        return df.values

    def save_to_sql(self):
        data = self.clearData()
        success_count = 0

        for book in data:
            try:
                # 清理文本，移除无法编码的字符
                def clean_text(text):
                    if not isinstance(text, str):
                        return text
                    # 移除emoji和其他无法在MySQL中存储的字符
                    import re
                    # 移除emoji和其他4字节UTF-8字符
                    text = re.sub(r'[\U00010000-\U0010ffff]', '', text)
                    # 移除其他特殊字符
                    text = re.sub(r'[\uFE00-\uFE0F]', '', text)  # 变体选择器
                    text = re.sub(r'[\u200D\u200C]', '', text)   # 零宽连接符
                    return text.strip()

                # 定义要更新的字段
                defaults = {
                    'bookId': book[0],
                    'tag': clean_text(book[1]),
                    'title': clean_text(book[2]),
                    'cover': book[3],
                    'author': clean_text(book[4]),
                    'press': clean_text(book[5]),
                    'year': book[6],
                    'pageNum': book[7],
                    'price': book[8],
                    'rate': book[9],
                    'startList': book[10],
                    'summary': clean_text(book[11]),
                    'detailLink': book[12],
                    'createTime': book[13],
                    'comment_len': book[14],
                    'commentList': clean_text(book[15] if len(book) > 15 else ""),
                }

                # 首先检查是否存在重复记录
                existing_books = BookList.objects.filter(detailLink=book[12])
                if existing_books.count() > 1:
                    # 如果有多个重复记录，删除多余的，保留第一个
                    print(f"发现重复记录 {book[2]}，正在清理...")
                    for duplicate in existing_books[1:]:
                        duplicate.delete()
                    # 更新第一个记录
                    first_book = existing_books.first()
                    for key, value in defaults.items():
                        setattr(first_book, key, value)
                    first_book.save()
                    print(f"成功保存到数据库: {book[2]} (更新-去重)")
                    created = False
                else:
                    # 使用 detailLink 作为唯一标识
                    obj, created = BookList.objects.update_or_create(
                        detailLink=book[12],
                        defaults=defaults
                    )
                    print(f"成功保存到数据库: {book[2]} {'(新建)' if created else '(更新)'}")

                success_count += 1
            except Exception as e:
                print(f"保存数据库错误 {book[2]}: {e}")

        print(f"成功保存 {success_count} 条记录到数据库")


if __name__ == '__main__':
    # 定义要爬取的分类
    tags = ['生活', '动漫', '经济学', '小说', '教育', '科技', '历史', '文学', '财经', '计算机', '励志']

    # 运行模式：1-仅爬取，2-仅保存到数据库，3-爬取并保存
    mode = 2

    if mode == 2:
        # 仅保存到数据库模式：只处理一次，不循环所有标签
        print("仅保存到数据库模式：处理现有CSV数据")
        spiderObj = Spider('', 0)  # 标签名不重要，因为只是保存数据
        spiderObj.save_to_sql()  # 保存到数据库
        print("数据库保存完成，程序结束")
    else:
        # 爬取模式：循环处理所有标签
        for i in tags:
            print(f"开始处理标签: {i}")
            # 创建爬虫对象并开始爬取
            spiderObj = Spider(i, 0)

            if mode in [1, 3]:
                spiderObj.main()  # 爬取数据

            if mode in [2, 3]:
                spiderObj.save_to_sql()  # 保存到数据库
            
            print(f"标签 {i} 处理完成")
