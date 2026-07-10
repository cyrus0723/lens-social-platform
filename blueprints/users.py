from flask import Blueprint, jsonify, redirect, render_template, request, session, url_for

from models import db
from models import reviews as models_reviews
from models import users as models_users

users = Blueprint("users", __name__, url_prefix="/users")


@users.route("/<int:UID>")
def homepage(UID):
    user = models_users.query.get_or_404(UID)
    if session.get("user_id") != user.UID:
        return render_template("他人主页.html", users=user)
    return render_template("个人主页.html", users=user)


@users.route("/update_profile", methods=["POST"])
def update_profile():
    if not session.get("user_id"):
        return redirect(url_for("auth.login"))

    user = models_users.query.get_or_404(session["user_id"])
    username = request.form.get("new_username")
    jianjie = request.form.get("jianjie")

    if username:
        user.username = username
    user.jianjie = jianjie or ""

    try:
        db.session.commit()
        return f'変更しました！<a href="/users/{user.UID}">戻る</a>'
    except Exception as exc:
        db.session.rollback()
        return jsonify({"success": False, "message": "プロフィール更新に失敗しました：" + str(exc)}), 500


@users.route("/reset", methods=["GET", "POST"])
def reset():
    if not session.get("user_id"):
        return redirect(url_for("auth.login"))

    user = models_users.query.get_or_404(session["user_id"])
    if request.method == "POST":
        old_password = request.form.get("password")
        new_password = request.form.get("password1")
        new_password2 = request.form.get("password2")

        if user.password != old_password:
            return "原パスワードが違います！"
        if user.password == new_password:
            return "新しいパスワードは現在のパスワードと同じにできません！"
        if new_password != new_password2:
            return "入力した2つの新しいパスワードが一致しません！"

        user.password = new_password
        db.session.commit()
        session.pop("user_id", None)
        return 'パスワードを変更しました！<a href="/auth/login">再ログイン</a>してください'

    return f"""
        デバッグ用：アカウントは{user.username}、パスワードは{user.password}
        <form action="/users/reset" method="POST">
            現在のパスワード：<input type="password" name="password"><br>
            新しいパスワード：<input type="password" name="password1"><br>
            确认新しいパスワード：<input type="password" name="password2"><br>
            <input type="submit" value="変更を確定">
        </form>
    """


@users.route("/logout")
def logout():
    session.pop("user_id", None)
    return '已退出登录！<a href="/">戻る排行页</a>'


@users.route("/<int:UID>/post")
def userpost(UID):
    user = models_users.query.get_or_404(UID)
    user_reviews = models_reviews.query.filter_by(u_id=user.UID).all()
    return render_template("个人发帖.html", users=user, reviews=user_reviews)
