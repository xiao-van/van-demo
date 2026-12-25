*** Settings ***
Resource          ./登录业务逻辑.txt

*** Test Cases ***
01登录成功
    登录O2O    user123    user123

02用户名错误
    登录O2O    user23    user123

03密码错误
    登录O2O    user123    admin

登录用例
    [Template]    登录O2O
    user123    user123
    user23    user123
    user123    admin

*** Keywords ***
登录O2O
    [Arguments]    ${username}    ${password}
    打开浏览器
    输入用户名    ${username}
    输入密码    ${password}
    点击登录按钮
