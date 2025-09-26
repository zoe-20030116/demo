# 创建APP
APP功能使得项目更加规范化，创建APP把项目相应功能划分不同的模块
settings应该注释    # "django.middleware.csrf.CsrfViewMiddleware" 避免跨域导致无法登录
python manage.py startapp myApp
python manage.py makemigrations
python manage.py migrate

# 创建管理员
python manage.py createsuperuser
下载simpleui django后端样式
在settings的INSTALLED_APPS第一行写出"simpleui"代表应用后端样式
打开myApp下的admin.py文件 编写后端显示样式