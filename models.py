from config import app
from datetime import datetime
from flask_sqlalchemy import SQLAlchemy

db = SQLAlchemy(app)#Database简称db

#一个类就是一个表,一个属性就是一列
#从用户表创建存放数据的模型类users
class users(db.Model):
    __tablename__ = 'users'#用于数据库表名与类名不一致时检索使用,此处单纯示例
    UID = db.Column(db.Integer, primary_key=True, autoincrement=True)
    username = db.Column(db.String(20))
    password = db.Column(db.String(20))
    jianjie = db.Column(db.String(255))
    email = db.Column(db.String(50))
    collections = db.relationship('collections', back_populates='user')

#从镜头表创建存放数据的模型类lens
class lens(db.Model):
    __tablename__ = 'lens'
    ranking = db.Column(db.Integer, primary_key=True)
    lensname = db.Column(db.String(50))
    filter_size = db.Column(db.String(10))
    F_max = db.Column(db.String(10))
    frame = db.Column(db.String(10))
    usages = db.Column(db.String(10))
    mount = db.Column(db.String(20))
    classes = db.Column(db.String(20))
    weights = db.Column(db.String(20))
    focus_range = db.Column(db.String(50))
    CFD = db.Column(db.String(100))
    price = db.Column(db.Integer)
    links = db.Column(db.String(255))
    collections = db.relationship('collections', back_populates='lens')
    
#从评论表创建存放数据的模型类reviews
#评论的属性有:评论id,评分(1-10),评分对象镜头,评分主体,评分用户id,评分时间,以及两个外键:用户,镜头
class reviews(db.Model):
    __tablename__ = 'reviews'
    id = db.Column(db.Integer, primary_key=True, autoincrement=True)
    score = db.Column(db.Integer)
    lensname = db.Column(db.String(50), db.ForeignKey('lens.lensname'), nullable=False)
    body = db.Column(db.Text, nullable=False)
    timestamp = db.Column(db.DateTime, default=datetime.now)
    u_id = db.Column(db.Integer, db.ForeignKey('users.UID'), nullable=False)
    
    user = db.relationship('users', backref=db.backref('reviews'))
    lens = db.relationship('lens', backref=db.backref('reviews'))
    
    
#从关注表创建存放数据的模型类
# class Follower(db.Model):
#     __tablename__ = 'followers'
#     follow_id = db.Column(db.Integer, primary_key=True, autoincrement=True)
#     follower_id = db.Column(db.Integer, db.ForeignKey('users.UID'))
#     following_id = db.Column(db.Integer, db.ForeignKey('users.UID'))

#     # 定义关系：一个关注者（Follower）关联到一个用户（User）
#     follower_user = db.relationship('User', foreign_keys=[follower_id], backref=db.backref('following', lazy='dynamic'))
#     following_user = db.relationship('User', foreign_keys=[following_id], backref=db.backref('followers', lazy='dynamic'))

    
#从收藏表创建存放数据的模型类collections
#收藏的属性有:用户UID,收藏镜头,收藏时间,以及两个外键:用户,镜头
class collections(db.Model):
    __tablename__ = 'collections'
    u_id = db.Column(db.Integer, db.ForeignKey('users.UID'), primary_key=True)
    lensname = db.Column(db.String(50), db.ForeignKey('lens.lensname'), primary_key=True)

    user = db.relationship('users', back_populates='collections')
    lens = db.relationship('lens', back_populates='collections')

#从回复表创建存放数据的模型类replies
class replies(db.Model):
    __tablename__ = 'replies'
    id = db.Column(db.Integer, primary_key=True, autoincrement=True)
    body = db.Column(db.Text, nullable=False)
    timestamp = db.Column(db.DateTime, default=datetime.now)
    u_id = db.Column(db.Integer, db.ForeignKey('users.UID'), nullable=False)
    r_id = db.Column(db.Integer, db.ForeignKey('reviews.id'), nullable=False)
    
    user = db.relationship('users', backref=db.backref('replies'))
    review = db.relationship('reviews', backref=db.backref('replies'))
