*** Settings ***
Library           Collections
Library           Screenshot
Library           SeleniumLibrary

*** Test Cases ***
TEST
    LOG    ZFC    #PRINT
    #变量
    ${a}    Set Variable    100
    LOG    ${a}
    #字符串拼接
    ${str}    Catenate    SEPARATOR=    人工    223
    LOG    ${str}
    #定义列表
    @{list}    Create List    A    B    C
    LOG    ${list}
    #定义字典
    &{dic}    Create Dictionary    姓名=张三    age=20
    LOG    ${dic}
    ${key}    Get From Dictionary    ${dic}    姓名
    LOG    ${dic}
    Screenshot.Take Screenshot

复杂关键字
    #执行python方法
    Import Library    D:/社区版/pythonProject/num.py
    ${result}    sum    10    20
    log    ${result}
    #执行python方法-py文件
    Import Library    D:/社区版/pythonProject/num.py
    ${x}    Evaluate    int(10)
    ${y}    Evaluate    int(20)
    ${result}    sum    ${x}    ${y}
    log    ${result}
    #控制流-条件判断
    ${cj}    Set Variable    85
    Run Keyword If    ${cj}<60    log    不合格
    ...    else if    ${cj}<80    log    良好
    ...    else    log    优秀
    #for循环
    FOR    ${x}    IN    APPLE    ORANGE
    log    ${x}
    END
    #for循环
    @{list}    Create List    A    B    C
    FOR    ${x}    IN    @{list}
    log    ${x}
    END
    #for循环
    FOR    ${x}    IN RANGE    1    11
    Run Keyword If    ${x}== 6    EXIT FOR LOOP
    log    ${x}
    END

BAIDU
    #打开浏览器，加载网页
    Open Browser    http://www.baidu.com    chrome
    #设置隐式等待
    sleep    3
    #浏览器最大化
    Maximize Browser Window
    #指定高度宽度
    Set Window Size    600    800
    ${w}    ${h}    Get Window Size
    sleep    3
    #定位到搜索框，点击百度一下    元素定位    Input text    click button

    #后退
    Go Back
    Go To    http://www.ZFC.EDU.cn
    Reload Page
    #获取地址 标题
    ${title}    Get Title
    ${location}    Get Location
    #关闭浏览器
    Close Browser

百度搜索
    #打开浏览器，加载网页
    Open Browser    http://www.baidu.com    chrome
    #定位到搜索框，点击百度一下    元素定位    Input text    click button
    Comment    Input text    id=kw    浙江金融职业学院
    Comment    click button    id=su
    Comment    sleep    3
    #点链接新闻
    Click Element    partial link=新
    sleep    3
    #关闭浏览器
    Close Browser

关键字使用
    ${a}    Set Variable
    BuiltIn.Should Be Empty    ${a}
    BuiltIn.Should Be Equal    ZFC    zfc    ignore_case=True
    BuiltIn.Should Be True    1==1
    BuiltIn.Should Contain    ZFC    F

登录O2O
    #登录O2O网站
    Open Browser    http://127.0.0.1:8013/web/index.html#/login    chrome
    Sleep    3
    Input Text    css=input[placeholder="请输入账号"]    user123    #用户名输入
    Input Text    xpath=//input[@placeholder="请输入密码"]    user123    #用户密码输入
    Click Element    css=button[class="ubtn ubtn-red ubtn-w"]    \    #点击登录
    Sleep    3
    #搜索商品"毛巾"并查看
    Input Text
    Sleep
    Click Element
