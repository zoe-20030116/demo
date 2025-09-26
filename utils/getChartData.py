from utils.getPublicData import *

import json

userList = list(getAllUserList())
bookList = list(getAllBookList())


def getHomeDatapage():
    userLen = len(userList)
    maxPrice = 0
    maxPriceBookName = ''
    typeLen = []
    maxRate = 0
    maxPageNum = 0
    rateList = []
    for i in bookList:
        rateList.append(float(i.rate))
        if maxPrice < int(i.price):
            maxPrice = int(i.price)
            maxPriceBookName = i.title

        typeLen.append(i.tag)

        if maxRate < float(i.rate):
            maxRate = float(i.rate)

        if maxPageNum < int(i.pageNum):
            maxPageNum = int(i.pageNum)
    typeLen = len(list(set(typeLen)))
    rateList = list(set(rateList))
    rateListNum = [0 for x in range(len(rateList))]
    rateList = list(sorted(rateList, key=lambda x: x, reverse=True))

    createUserDic = {}
    for u in userList:
        time = u.creatTime.strftime('%Y-%m-%d')
        if createUserDic.get(time, -1) == -1:
            createUserDic[time] = 1
        else:
            createUserDic[time] += 1
    for i in bookList:
        for index, j in enumerate(rateList):
            if float(i.rate) == j:
                rateListNum[index] += 1
    createUserList = []
    for k, v in createUserDic.items():
        createUserList.append({
            'name': k,
            'value': v
        })
    commentList = []
    for i in bookList:
        comments = json.loads(i.commentList)
        for j in comments:
            commentList.append(j)

    return userLen, typeLen, maxPrice, maxPriceBookName, maxRate, maxPageNum, rateList, rateListNum, createUserList, commentList


def changePassword(uname, passwordData):
    oldPwd = passwordData['oldPassword']
    newPwd = passwordData['newPassword']
    checkPwd = passwordData['checkPassword']
    user = User.objects.get(username=uname)
    if oldPwd != user.password: return '原密码不正确'
    if newPwd != checkPwd: return '密码确认失败'

    user.password = newPwd
    user.save()


def getBookTypeList():
    typeList = []
    for i in bookList:
        typeList.append(i.tag)
    return list(set(typeList))


def getBookPriceData(defaultType):
    typeBook = []
    for i in bookList:
        if defaultType == i.tag:
            typeBook.append(i)

    xData = ['50元', '100元', '150元', '200元', '300元', '300元以上']
    yData = [x for x in range(len(xData))]
    for i in typeBook:
        if int(i.price) < 50:
            yData[0] += 1
        elif int(i.price) < 100:
            yData[1] += 1
        elif int(i.price) < 150:
            yData[2] += 1
        elif int(i.price) < 200:
            yData[3] += 1
        elif int(i.price) < 300:
            yData[4] += 1
        elif int(i.price) > 300:
            yData[5] += 1
    return xData, yData


def getBookPageData(defaultType):
    typeBook = []
    for i in bookList:
        if defaultType == i.tag:
            typeBook.append(i)

    xData = ['小于150页', '小于300页', '小于500页', '小于800页', '800页以上']
    yData = [x for x in range(len(xData))]
    for i in typeBook:
        if int(i.pageNum) < 150:
            yData[0] += 1
        elif int(i.pageNum) < 300:
            yData[1] += 1
        elif int(i.pageNum) < 500:
            yData[2] += 1
        elif int(i.pageNum) < 800:
            yData[3] += 1
        elif int(i.pageNum) > 800:
            yData[4] += 1

    return xData, yData


def getCommentLenCharData(defaultType):
    typeBook = []
    for i in bookList:
        if defaultType == i.tag:
            typeBook.append(i)
    xData = ['小于500', '小于1000', '小于1500', '小于2000', '小于10000', '10000以上']
    yData = [x for x in range(len(xData))]
    for i in typeBook:
        if int(i.comment_len) < 500:
            yData[0] += 1
        elif int(i.comment_len) < 1000:
            yData[1] += 1
        elif int(i.comment_len) < 1500:
            yData[2] += 1
        elif int(i.comment_len) < 2000:
            yData[3] += 1
        elif int(i.comment_len) < 10000:
            yData[4] += 1
        elif int(i.comment_len) > 10000:
            yData[5] += 1

    return xData, yData

def getCommentStar(defaultType):
    # 过滤出符合类型的书籍
    typeBook = [book for book in bookList if book.tag == defaultType]

    # 定义长度分类标签和初始化计数（全部初始化为0）
    xData = ['小于10', '小于20', '小于50', '小于100', '100以上']
    yData = [0] * len(xData)    # 总体评论数量
    yData1 = [0] * len(xData)   # 星级1
    yData2 = [0] * len(xData)   # 星级2
    yData3 = [0] * len(xData)   # 星级3
    yData4 = [0] * len(xData)   # 星级4
    yData5 = [0] * len(xData)   # 星级5

    # 遍历每本书的评论数据
    for book in typeBook:
        comments = json.loads(book.commentList)
        for comment in comments:
            # 处理content字段为列表的情况：如果有多个元素，可以拼接为一个字符串
            if isinstance(comment['content'], list):
                content_text = ''.join(comment['content'])
            else:
                content_text = comment['content']

            content_len = len(content_text)

            # 统计总体评论数量
            if content_len < 10:
                yData[0] += 1
            elif content_len < 20:
                yData[1] += 1
            elif content_len < 50:
                yData[2] += 1
            elif content_len < 100:
                yData[3] += 1
            else:
                yData[4] += 1

            # 根据星级统计各自的评论数量
            star = comment['start']
            if star == 1:
                if content_len < 10:
                    yData1[0] += 1
                elif content_len < 20:
                    yData1[1] += 1
                elif content_len < 50:
                    yData1[2] += 1
                elif content_len < 100:
                    yData1[3] += 1
                else:
                    yData1[4] += 1
            elif star == 2:
                if content_len < 10:
                    yData2[0] += 1
                elif content_len < 20:
                    yData2[1] += 1
                elif content_len < 50:
                    yData2[2] += 1
                elif content_len < 100:
                    yData2[3] += 1
                else:
                    yData2[4] += 1
            elif star == 3:
                if content_len < 10:
                    yData3[0] += 1
                elif content_len < 20:
                    yData3[1] += 1
                elif content_len < 50:
                    yData3[2] += 1
                elif content_len < 100:
                    yData3[3] += 1
                else:
                    yData3[4] += 1
            elif star == 4:
                if content_len < 10:
                    yData4[0] += 1
                elif content_len < 20:
                    yData4[1] += 1
                elif content_len < 50:
                    yData4[2] += 1
                elif content_len < 100:
                    yData4[3] += 1
                else:
                    yData4[4] += 1
            elif star == 5:
                if content_len < 10:
                    yData5[0] += 1
                elif content_len < 20:
                    yData5[1] += 1
                elif content_len < 50:
                    yData5[2] += 1
                elif content_len < 100:
                    yData5[3] += 1
                else:
                    yData5[4] += 1

    # 生成用于饼图的数据结构
    pieData = [{'name': name, 'value': value} for name, value in zip(xData, yData)]
    pieData1 = [{'name': name, 'value': value} for name, value in zip(xData, yData1)]
    pieData2 = [{'name': name, 'value': value} for name, value in zip(xData, yData2)]
    pieData3 = [{'name': name, 'value': value} for name, value in zip(xData, yData3)]
    pieData4 = [{'name': name, 'value': value} for name, value in zip(xData, yData4)]
    pieData5 = [{'name': name, 'value': value} for name, value in zip(xData, yData5)]
    print(pieData)
    print(pieData1)
    return pieData, pieData1, pieData2, pieData3, pieData4, pieData5

def getYearBook():
    yearData = {}
    for i in bookList:
        # 去除空格并提取年份，处理各种可能的年份格式
        year_str = i.year.strip()
        if year_str:
            # 提取年份，支持 "2022-10" 或 "2022" 格式
            year = year_str.split('-')[0].strip()
            if year and year.isdigit() and len(year) == 4:
                if yearData.get(year, -1) == -1:
                    yearData[year] = 1
                else:
                    yearData[year] += 1
    
    rateData = {}
    for key, value in yearData.items():
        if rateData.get(key, -1) == -1:
            rateData[key] = []

    for i in bookList:
        year_str = i.year.strip()
        if year_str:
            year = year_str.split('-')[0].strip()
            if year and year.isdigit() and len(year) == 4:
                for key, value in rateData.items():
                    if year == key:
                        try:
                            rate_value = float(i.rate)
                            value.append(rate_value)
                        except ValueError:
                            # 如果评分无法转换为浮点数，跳过
                            continue
    
    # 计算平均评分
    for key, value in rateData.items():
        if value:  # 确保列表不为空
            sum_rate = sum(value)
            rateData[key] = round(sum_rate / len(value), 1)
        else:
            rateData[key] = 0.0
    
    # 按年份数值从小到大排序
    sorted_years = sorted(yearData.keys(), key=lambda x: int(x))
    sorted_year_counts = [yearData[year] for year in sorted_years]
    sorted_year_rates = [rateData[year] for year in sorted_years]
    
    return sorted_years, sorted_year_counts, sorted_year_rates

