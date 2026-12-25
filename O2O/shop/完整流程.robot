*** Settings ***
Library           SeleniumLibrary
Resource          登录业务逻辑.txt
Resource          购物.txt
Resource          O2O_MALL.txt

*** Test Cases ***
登录
    O2O登录    user123    user123
    o2o_mall    毛巾
