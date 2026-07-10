from flask import Blueprint, redirect, render_template, request, session, url_for

from models import db, users

auth = Blueprint("auth", __name__, url_prefix="/auth")


@auth.route("/login", methods=["GET", "POST"])
def login():
    if request.method == "POST":
        username = request.form.get("username")
        password = request.form.get("password")
        user = users.query.filter_by(username=username).first()

        if not user:
            return "用户名不存在！"
        if user.password != password:
            return "密码错误！"

        session["user_id"] = user.UID
        return redirect(url_for("users.homepage", UID=user.UID))

    return render_template("登录页.html")


@auth.route("/register", methods=["GET", "POST"])
def register():
    if request.method == "POST":
        username = request.form.get("username")
        password = request.form.get("password")
        password2 = request.form.get("password2")
        email = request.form.get("email")

        if not username or not password:
            return "注册失败！用户名和密码不能为空！"
        if users.query.filter_by(username=username).first():
            return "注册失败！用户名已存在！"
        if password != password2:
            return "注册失败！两次输入密码不一致！"

        new_user = users(
            username=username,
            password=password,
            email=email,
            jianjie="还没有自我介绍",
        )
        db.session.add(new_user)
        db.session.commit()
        return '注册成功！请<a href="/auth/login">登录</a>'

    return render_template("登录页.html")
