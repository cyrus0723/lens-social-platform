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
            return "ユーザー名が存在しません！"
        if user.password != password:
            return "パスワードが違います！"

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
            return "登録に失敗しました。ユーザー名とパスワードは必須です。"
        if users.query.filter_by(username=username).first():
            return "登録に失敗しました。ユーザー名はすでに存在します。"
        if password != password2:
            return "登録に失敗しました。入力した2つのパスワードが一致しません。"

        new_user = users(
            username=username,
            password=password,
            email=email,
            jianjie="まだ自己紹介がありません",
        )
        db.session.add(new_user)
        db.session.commit()
        return '登録が完了しました！<a href="/auth/login">ログイン</a>してください'

    return render_template("登录页.html")
