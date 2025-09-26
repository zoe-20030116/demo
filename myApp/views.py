from django.shortcuts import render, redirect
from django.http import HttpResponseRedirect
from django.contrib import messages
from myApp.models import *
from utils.getPublicData import *
from utils.getChartData import *

from model.index import *
import random


# Create your views here.


def home(request):
    uname = request.session.get('username')
    userInfo = User.objects.get(username=uname)
    userLen, typeLen, maxPrice, maxPriceBookName, maxRate, maxPageNum, rateList, rateListNum, createUserList, commentList = getHomeDatapage()
    return render(request, 'index.html', {
        'userInfo': userInfo,
        'userLen': userLen,
        'typeLen': typeLen,
        'maxPrice': maxPrice,
        'maxPriceBookName': maxPriceBookName,
        'maxRate': maxRate,
        'maxPageNum': maxPageNum,
        'rateList': rateList,
        'rateListNum': rateListNum,
        'createUserList': createUserList,
        'commentList': commentList[:20],
    })


def selfInfo(request):
    uname = request.session.get('username')
    userInfo = User.objects.get(username=uname)
    if request.method == 'POST':
        res = changePassword(uname, request.POST)
        if res != None:
            messages.error(request, res)
            return HttpResponseRedirect('/myApp/selfInfo')

    return render(request, 'selfInfo.html', {
        'userInfo': userInfo,
    })


def tableData(request):
    uname = request.session.get('username')
    userInfo = User.objects.get(username=uname)
    tableInfo = getTableData()
    return render(request, 'tableData.html', {
        'userInfo': userInfo,
        'tableInfo': tableInfo,
    })


def typeChar(request):
    uname = request.session.get('username')
    userInfo = User.objects.get(username=uname)
    typeRes = getTypePieData()
    x1,y1,y2 = getTypeRateData()
    return render(request, 'typeChar.html', {
        'userInfo': userInfo,
        'typeRes': typeRes,
        'x1': x1,
        'y1': y1,
        'y2': y2,
    })
def bookInfoChar(request):
    uname = request.session.get('username')
    userInfo = User.objects.get(username=uname)
    typeList = getBookTypeList()
    defaultType = typeList[0]
    if request.GET.get('type'):defaultType = request.GET.get('type')
    print(defaultType)
    xData1,yData1 = getBookPriceData(defaultType)
    xData2,yData2 = getBookPageData(defaultType)
    return render(request, 'bookInfoChar.html', {
        'userInfo': userInfo,
        'typeList': typeList,
        'defaultType': defaultType,
        'xData1': xData1,
        'yData1': yData1,
        'xData2': xData2,
        'yData2': yData2,
    })

def commentChar(request):
    uname = request.session.get('username')
    userInfo = User.objects.get(username=uname)
    typeList = getBookTypeList()
    defaultType = typeList[0]
    if request.GET.get('type'):defaultType = request.GET.get('type')
    print(defaultType)
    xData1,yData1 = getCommentLenCharData(defaultType)
    pieData, pieData1, pieData2, pieData3, pieData4, pieData5 = getCommentStar(defaultType)
    return render(request, 'commentChar.html', {
        'userInfo': userInfo,
        'typeList': typeList,
        'defaultType': defaultType,
        'xData1': xData1,
        'yData1': yData1,
        'pieData': pieData,
        'pieData1': pieData1,
        'pieData2': pieData2,
        'pieData3': pieData3,
        'pieData4': pieData4,
        'pieData5': pieData5,
    })

def yearChar(request):
    uname = request.session.get('username')
    userInfo = User.objects.get(username=uname)
    x1,y1,y2 = getYearBook()
    return render(request, 'yearChar.html', {
        'userInfo': userInfo,
        'x1': x1,
        'y1': y1,
        'y2': y2,
    })
def titleCloud(request):
    uname = request.session.get('username')
    userInfo = User.objects.get(username=uname)
    return render(request, 'titleCloud.html', {
        'userInfo': userInfo,
    })

def summaryCloud(request):
    uname = request.session.get('username')
    userInfo = User.objects.get(username=uname)
    return render(request, 'summaryCloud.html', {
        'userInfo': userInfo,
    })
def login(request):
    if request.method == 'GET':
        return render(request, 'login.html', {})
    else:
        uname = request.POST.get('username')
        pwd = request.POST.get('password')
        try:
            user = User.objects.get(username=uname, password=pwd)
            request.session['username'] = uname
            return redirect('/myApp/home/')
        except:
            messages.error(request, '登录失败，请输入正确用户名与密码')
            return HttpResponseRedirect('/myApp/login/')


def logOut(request):
    request.session.clear()
    return HttpResponseRedirect('/myApp/login/')


def register(request):
    if request.method == "GET":
        return render(request, 'register.html', {})
    else:
        uname = request.POST.get('username')
        pwd = request.POST.get('password')
        rePwd = request.POST.get('checkPassword')
        message = ''
        try:
            User.objects.get(username=uname)
            message = '账号已存在'
            messages.error(request, message)
            return HttpResponseRedirect('/myApp/register/')
        except:
            if not uname or not pwd or not rePwd:
                message = '不允许为空'
                messages.error(request, message)
                return HttpResponseRedirect('/myApp/register/')
            elif pwd != rePwd:
                message = '两次密码不一致'
                messages.error(request, message)
                return HttpResponseRedirect('/myApp/register/')
            else:
                User.objects.create(username=uname, password=pwd)
        return render(request, 'login.html', {})


def recomBook(request):
    """
    为用户推荐图书，并渲染推荐结果
    包含完善的异常处理和兜底机制
    """
    uname = request.session.get('username')  # 获取当前用户的用户名
    userInfo = User.objects.get(username=uname)  # 获取用户信息
    user_id = userInfo.id  # 获取用户ID
    
    bookRes = []  # 推荐图书列表
    recommendationType = "个性化推荐"  # 推荐类型标识
    
    try:
        # 获取推荐图书的ID
        recommended_book_ids = modelFn(user_id)
        print(f"推荐的图书ID: {recommended_book_ids}")
        
        # 验证推荐结果
        if not recommended_book_ids or len(recommended_book_ids) == 0:
            raise ValueError("推荐算法返回空结果")
        
        # 去重推荐的图书ID，确保每个图书ID只出现一次
        unique_book_ids = list(set(recommended_book_ids))  # 转换为列表保持顺序
        
        # 从数据库中获取推荐的图书
        for book_id in unique_book_ids:
            try:
                # 使用 filter() 方法，避免 MultipleObjectsReturned 错误
                books = BookList.objects.filter(id=book_id)
                
                if books.exists():
                    # 获取第一个匹配的图书
                    book = books.first()
                    bookRes.append(book)
                else:
                    print(f"图书ID {book_id} 不存在")
            except Exception as e:
                print(f"获取图书ID {book_id} 时发生错误: {e}")
                continue
        
        # 检查获取到的图书数量
        if len(bookRes) == 0:
            raise ValueError("无法获取有效的推荐图书")
        elif len(bookRes) < 6:  # 如果推荐图书太少，补充热门图书
            print(f"推荐图书数量不足({len(bookRes)}本)，补充热门图书")
            fallbackBooks = getRandomHotBooks(12 - len(bookRes), exclude_ids=[book.id for book in bookRes])
            bookRes.extend(fallbackBooks)
            recommendationType = "个性化推荐 + 热门补充"
            
    except Exception as e:
        # 推荐算法失败时的兜底策略
        print(f"推荐算法执行失败: {e}，使用随机热门推荐")
        bookRes = getRandomHotBooks(12)
        recommendationType = "随机热门推荐"
    
    # 确保至少有一些推荐结果
    if len(bookRes) == 0:
        print("所有推荐策略都失败，使用最基础的图书列表")
        bookRes = getBasicBookRecommendations(12)
        recommendationType = "基础推荐"
    
    # 输出推荐信息
    print(f"最终推荐类型: {recommendationType}，推荐数量: {len(bookRes)}")
    
    # 渲染推荐图书的页面
    return render(request, 'recomBook.html', {
        'userInfo': userInfo,  # 用户信息
        'bookRes': bookRes[:12],  # 推荐的前12本图书
        'recommendationType': recommendationType,  # 推荐类型
    })


def getTableData():
    return bookList


def getTypePieData():
    typeDic = {}
    for i in bookList:
        if typeDic.get(i.tag, -1) == -1:
            typeDic[i.tag] = 1
        else:
            typeDic[i.tag] += 1
    typeRes = []
    for k, v in typeDic.items():
        typeRes.append({
            'name': k,
            'value': v
        })

    return typeRes


def getRandomHotBooks(count=12, exclude_ids=None):
    """
    获取随机热门图书作为兜底推荐
    
    Args:
        count: 需要获取的图书数量
        exclude_ids: 需要排除的图书ID列表
    
    Returns:
        list: 图书对象列表
    """
    if exclude_ids is None:
        exclude_ids = []
    
    try:
        # 获取评分较高的图书（评分 >= 7.0）
        high_rated_books = BookList.objects.filter(
            rate__gte='7.0'
        ).exclude(
            id__in=exclude_ids
        ).order_by('?')[:count]  # 随机排序
        
        if high_rated_books.count() >= count:
            return list(high_rated_books)
        
        # 如果高分图书不够，补充其他图书
        additional_count = count - high_rated_books.count()
        additional_books = BookList.objects.exclude(
            id__in=exclude_ids + [book.id for book in high_rated_books]
        ).order_by('?')[:additional_count]
        
        result = list(high_rated_books) + list(additional_books)
        return result[:count]
        
    except Exception as e:
        print(f"获取随机热门图书时发生错误: {e}")
        # 最基础的兜底策略
        return getBasicBookRecommendations(count, exclude_ids)


def getBasicBookRecommendations(count=12, exclude_ids=None):
    """
    最基础的图书推荐策略
    当所有其他策略都失败时使用
    
    Args:
        count: 需要获取的图书数量
        exclude_ids: 需要排除的图书ID列表
    
    Returns:
        list: 图书对象列表
    """
    if exclude_ids is None:
        exclude_ids = []
    
    try:
        # 简单按ID排序获取图书
        books = BookList.objects.exclude(
            id__in=exclude_ids
        ).order_by('id')[:count]
        
        return list(books)
        
    except Exception as e:
        print(f"获取基础推荐时发生错误: {e}")
        return []  # 返回空列表，模板会处理空情况


def getTypeRateData():
    typeData = {}
    for i in bookList:
        if typeData.get(i.tag, -1) == -1:
            typeData[i.tag] = 1
        else:
            typeData[i.tag] += 1
    rateData = {}
    for k, v in typeData.items():
        if rateData.get(k, -1) == -1:
            rateData[k] = []
    for i in bookList:
        for k, v in rateData.items():
            if i.tag == k:
                v.append(float(i.rate))
    for k, v in rateData.items():
        sum = 0
        for item in v:
            sum += item
        rateData[k] = round(sum / len(v), 1)
    return list(typeData.keys()), list(typeData.values()), list(rateData.values())
