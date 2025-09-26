from django.db import models

# Create your models here.

class BookList(models.Model):
    id = models.AutoField("id",primary_key=True)
    bookId = models.CharField("书籍编号",max_length = 255,default='')
    tag = models.CharField("类型",max_length = 255,default='')
    title = models.CharField("书名",max_length = 255,default='')
    cover = models.CharField("封面",max_length = 2555,default='')
    author = models.CharField("作者",max_length = 255,default='')
    press = models.CharField("出版社",max_length = 255,default='')
    year = models.CharField("出版年份",max_length = 255,default='')
    pageNum = models.CharField("页码",max_length = 255,default='')
    price = models.CharField("价格",max_length = 255,default='')
    rate = models.CharField("评分",max_length = 255,default='')
    startList = models.CharField("星级列表",max_length = 255,default='')
    summary = models.TextField("描述",default='')
    detailLink = models.CharField("详情链接",max_length = 2555,default='')
    createTime = models.CharField("创建时间",max_length = 2555,default='')
    comment_len = models.CharField("评论数量",max_length = 255,default='')
    commentList = models.TextField("评论列表",default='')

    class Meta:
        db_table = 'booklist'

class User(models.Model):
    id = models.AutoField("id", primary_key=True)
    username = models.CharField("用户名",max_length = 255,default='')
    password = models.CharField("密码",max_length = 255,default='')
    creatTime = models.DateField("创建时间",auto_now_add=True)

    class Meta:
        db_table = 'user'

class UserBookRating(models.Model):
    user = models.ForeignKey('User', on_delete=models.CASCADE)  # 外键，指向 User 表
    book = models.ForeignKey('BookList', on_delete=models.CASCADE)  # 外键，指向 BookList 表
    rating = models.FloatField("评分")  # 用户对书籍的评分
    created_at = models.DateTimeField("评分时间", auto_now_add=True)  # 评分时间

    class Meta:
        db_table = 'user_book_rating'  # 数据库表名
        unique_together = ('user', 'book')  # 每个用户只能对每本书评分一次
