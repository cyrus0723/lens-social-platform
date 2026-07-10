from datetime import datetime

from flask import Blueprint, jsonify, redirect, render_template, request, session, url_for

from models import db
from models import lens as models_lens
from models import reviews as models_reviews
from models import users as models_users

lens = Blueprint("lens", __name__, url_prefix="/lens")


@lens.route("/<int:ranking>")
def lensinfo(ranking):
    lens_item = models_lens.query.get_or_404(ranking)
    lens_reviews = models_reviews.query.filter_by(lensname=lens_item.lensname).all()

    if session.get("user_id"):
        user = models_users.query.get_or_404(session.get("user_id"))
        return render_template(
            "详情页.html",
            lens=lens_item,
            users=user,
            reviews=lens_reviews,
        )

    return render_template("详情页.html", lens=lens_item, reviews=lens_reviews)


@lens.route("/<int:ranking>/upload", methods=["GET", "POST"])
def uploadreview(ranking):
    if not session.get("user_id"):
        return redirect(url_for("auth.login"))

    lens_item = models_lens.query.get_or_404(ranking)
    if request.method != "POST":
        return redirect(url_for("lens.lensinfo", ranking=lens_item.ranking))

    body = (request.form.get("body") or "").strip()
    try:
        score = int(request.form.get("score") or 5)
    except ValueError:
        return jsonify({"error": "评分不合法"}), 400
    if score < 1 or score > 10:
        return jsonify({"error": "评分必须在 1 到 10 之间"}), 400

    if not body:
        return jsonify({"error": "评论内容不能为空"}), 400

    new_review = models_reviews(
        lensname=lens_item.lensname,
        body=body,
        score=score,
        u_id=session["user_id"],
        timestamp=datetime.now(),
    )
    db.session.add(new_review)
    db.session.commit()
    return redirect(url_for("lens.lensinfo", ranking=lens_item.ranking))


@lens.route("/chart")
def chart():
    return render_template("图表页.html")


@lens.route("/table")
def table():
    return render_template("表格页.html")
