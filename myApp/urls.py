from django.urls import path,include
from myApp import views

urlpatterns = [
    path("home/", views.home,name="home"),
    path("login/", views.login,name="login"),
    path("register/", views.register,name="register"),
    path("logOut/", views.logOut,name="logOut"),
    path("selfInfo/", views.selfInfo,name="selfInfo"),
    path("tableData/", views.tableData,name="tableData"),
    path("typeChar/", views.typeChar,name="typeChar"),
    path("bookInfoChar/", views.bookInfoChar,name="bookInfoChar"),
    path("commentChar/", views.commentChar,name="commentChar"),
    path("yearChar/", views.yearChar,name="yearChar"),
    path("titleCloud/", views.titleCloud,name="titleCloud"),
    path("summaryCloud/", views.summaryCloud,name="summaryCloud"),
    path("recomBook/", views.recomBook,name="recomBook"),
]
