import os
import random

os.environ.setdefault("DJANGO_SETTINGS_MODULE", "djangoProject.settings")
from django import setup
setup()
from myApp.models import User, BookList, UserBookRating

def generate_random_ratings():
    users = User.objects.all()
    books = list(BookList.objects.all())
    count = 0

    for user in users:
        sampled_books = random.sample(books, min(1, len(books)))  # 每人打1本书（如果想打多本可以调整这里的参数）
        for book in sampled_books:
            # 使用 update_or_create 方法检查是否存在记录，若存在则更新，否则创建新记录
            obj, created = UserBookRating.objects.update_or_create(
                user=user,
                book=book,
                defaults={'rating': round(random.uniform(1.0, 5.0), 1)}  # 如果记录存在，就更新评分；如果不存在，就创建
            )
            if created:
                print(f"生成评分：用户 {user.username} -> 《{book.title}》：{obj.rating} 分")
            else:
                print(f"更新评分：用户 {user.username} -> 《{book.title}》：{obj.rating} 分")
            count += 1

    print(f"已成功生成 {count} 条评分数据")

if __name__ == '__main__':
    generate_random_ratings()
