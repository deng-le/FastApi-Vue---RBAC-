"""
模型统一导出
作用: 保证定义模型时 Base 只被创建一次, 所有模型共享一个 Base

sqlacodegen 可快速生成模型类
pip install sqlacodegen pymysql
sqlacodegen --outfile models.py mysql+pymysql://用户名:密码@localhost/库名

默认生成全部表
# 单表
sqlacodegen mysql+pymysql://root:密码@127.0.0.1:3306/库名 --tables user --outfile models.py

# 多表（逗号分隔）
sqlacodegen mysql+pymysql://root:密码@127.0.0.1:3306/库名 --tables user,role,user_role --outfile models.py
"""
from sqlalchemy.orm import DeclarativeBase


class Base(DeclarativeBase):
    """所有模型类的基类"""
    pass

from app.models.user import User
from app.models.relation import UserRole, RoleMenu
from app.models.role import Role
from app.models.menu import Menu

__all__ = ["Base", "User", "UserRole", "Role", "RoleMenu","Menu"]