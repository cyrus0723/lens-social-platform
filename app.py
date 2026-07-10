from flask import render_template, request, redirect, url_for

from config import app
from models import lens as models_lens
from models import users as models_users
from blueprints.auth import auth
from blueprints.lens import lens
from blueprints.users import users
from db_init import init_local_database

app.register_blueprint(auth)
app.register_blueprint(users)
app.register_blueprint(lens)
init_local_database()


@app.route("/")
def index():
    all_users = models_users.query.all()
    all_lens = models_lens.query.all()
    return render_template("排行页.html", users=all_users, lens=all_lens)


@app.route("/search", methods=["GET", "POST"])
def search():
    if request.method != "POST":
        return redirect(url_for("index"))

    keyword = (request.form.get("keyword") or "").strip()
    all_users = models_users.query.all()
    all_lens = models_lens.query.all()
    results = [
        item
        for item in all_lens
        if not keyword or keyword.lower() in (item.lensname or "").lower()
    ]
    return render_template("排行页.html", users=all_users, lens=results)


if __name__ == "__main__":
    app.run(debug=True)
