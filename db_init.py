import ast
import re
from datetime import datetime
from pathlib import Path

from config import app
from models import db
from models import lens as Lens
from models import reviews as Review
from models import users as User


def init_local_database():
    if not app.config["SQLALCHEMY_DATABASE_URI"].startswith("sqlite:"):
        return

    with app.app_context():
        db.create_all()
        if User.query.first() or Lens.query.first():
            return

        sql_path = Path(app.root_path) / "lens.sql"
        if not sql_path.exists():
            return

        sql = sql_path.read_text(encoding="utf-8")
        _seed_users(sql)
        _seed_lens(sql)
        db.session.flush()
        _seed_reviews(sql)
        db.session.commit()


def _insert_values(sql, table_name):
    pattern = re.compile(rf"INSERT INTO `{table_name}`.*?VALUES \((.*?)\);")
    for match in pattern.finditer(sql):
        values = match.group(1).replace("NULL", "None")
        yield ast.literal_eval(f"({values},)")


def _seed_users(sql):
    for _, username, password, email, jianjie in _insert_values(sql, "users"):
        db.session.add(
            User(username=username, password=password, email=email, jianjie=jianjie)
        )


def _seed_lens(sql):
    for row in _insert_values(sql, "lens"):
        db.session.add(
            Lens(
                ranking=row[0],
                lensname=row[1],
                filter_size=row[2],
                F_max=row[3],
                frame=row[4],
                usages=row[5],
                mount=row[6],
                classes=row[7],
                weights=row[8],
                focus_range=row[9],
                CFD=row[10],
                price=row[11],
                links=row[12],
            )
        )


def _seed_reviews(sql):
    for _, lensname, body, score, timestamp, u_id in _insert_values(sql, "reviews"):
        db.session.add(
            Review(
                lensname=lensname,
                body=body,
                score=score,
                timestamp=datetime.strptime(timestamp, "%Y-%m-%d"),
                u_id=u_id,
            )
        )
