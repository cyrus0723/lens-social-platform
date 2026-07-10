# Lens Social Platform

一个基于 Flask 的镜头排行榜与镜头社交平台。项目围绕相机镜头数据展示、排行榜浏览、详情页、图表分析、用户登录注册、个人主页和评论互动等功能展开，适合作为 Python Web、数据库建模、模板渲染和数据可视化的综合练习项目。

## 项目功能

### 1. 镜头排行榜

- 首页展示热门镜头 TOP50 数据。
- 每条镜头数据包含排名、型号、价格、图片、热度和评分展示。
- 支持从排行榜跳转到镜头详情页。
- 支持按镜头名称进行关键词搜索。

### 2. 镜头详情页

- 展示单个镜头的核心参数：
  - 镜头型号
  - 参考价格
  - 镜头分类
  - 镜头重量
  - 镜头画幅
  - 镜头卡口
  - 最近对焦距离
  - 焦距范围
  - 最大光圈
  - 滤镜尺寸
- 展示镜头图片与相关导航入口。
- 登录用户可以在详情页发表评论。
- 未登录用户会看到登录提示。

### 3. 用户系统

- 用户注册。
- 用户登录。
- 用户退出登录。
- Session 登录状态保持。
- 个人主页展示用户 UID、邮箱、用户名和简介。
- 支持修改用户名和个人简介。
- 支持修改密码。
- 支持查看用户发布过的评论。

### 4. 评论系统

- 登录用户可以对镜头提交评论。
- 评论包含：
  - 评论内容
  - 评分
  - 评论用户
  - 评论时间
  - 对应镜头
- 镜头详情页会展示该镜头下的所有评论。

### 5. 数据图表页

- 使用 ECharts 实现镜头数据可视化。
- 图表页包含：
  - 镜头卡口类型统计
  - 镜头焦段统计
  - 价格箱线图
  - 滤镜尺寸与最大光圈统计
  - 镜头画幅与分类占比
  - 镜头热门关键词词云
- ECharts 主库已放入本地静态目录，避免浏览器因为 CDN 访问失败导致图表不显示。

### 6. 表格页

- 以表格方式展示镜头数据。
- 提供从表格行跳转到镜头详情页的入口。

## 技术实现

### 后端

- Python
- Flask
- Flask-SQLAlchemy
- SQLAlchemy ORM
- Blueprint 模块化路由
- Session 登录状态管理

### 前端

- HTML 模板
- Jinja2 模板渲染
- CSS 页面样式
- Bootstrap / Klorofil 风格后台模板资源
- ECharts 数据可视化
- ECharts WordCloud 词云插件

### 数据库

项目默认使用 SQLite，本地运行时会自动创建：

```text
lens.sqlite3
```

首次启动时，项目会读取 `lens.sql` 中的演示数据并自动导入 SQLite，因此不需要本机安装或启动 MySQL。

如果希望连接 MySQL，可以通过环境变量覆盖默认连接：

```powershell
$env:DATABASE_URL="mysql+pymysql://user:password@localhost/test"
```

## 项目结构

```text
.
├── app.py                 # Flask 应用入口，注册蓝图和首页/搜索路由
├── all.py                 # 兼容入口，代理到 app.py
├── config.py              # Flask 配置和数据库连接配置
├── db_init.py             # SQLite 本地数据库自动初始化与演示数据导入
├── models.py              # SQLAlchemy 数据模型
├── lens.sql               # 原始演示数据 SQL
├── requirements.txt       # Python 依赖
├── blueprints/
│   ├── auth.py            # 登录、注册
│   ├── users.py           # 用户主页、资料修改、密码修改、退出登录
│   ├── lens.py            # 镜头详情、评论上传、图表页、表格页
│   ├── follow.py          # 关注功能预留蓝图
│   └── reviews.py         # 评论功能预留蓝图
├── templates/             # Jinja2 HTML 模板
└── static/                # CSS、JS、图片和前端第三方资源
```

## 数据模型

### users

用户表，保存用户账号信息：

- `UID`
- `username`
- `password`
- `jianjie`
- `email`

### lens

镜头表，保存镜头排行榜与参数数据：

- `ranking`
- `lensname`
- `filter_size`
- `F_max`
- `frame`
- `usages`
- `mount`
- `classes`
- `weights`
- `focus_range`
- `CFD`
- `price`
- `links`

### reviews

评论表，保存用户对镜头的评分和评论内容：

- `id`
- `score`
- `lensname`
- `body`
- `timestamp`
- `u_id`

### collections

收藏关系表，用于描述用户与镜头之间的收藏关系。

### replies

回复表，用于后续扩展评论回复功能。

## 快速开始

### 1. 克隆项目

```bash
git clone https://github.com/cyrus0723/lens-social-platform.git
cd lens-social-platform
```

### 2. 创建虚拟环境

Windows PowerShell：

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
```

macOS / Linux：

```bash
python -m venv .venv
source .venv/bin/activate
```

### 3. 安装依赖

```bash
pip install -r requirements.txt
```

### 4. 启动项目

```bash
python app.py
```

或使用 Flask CLI：

```bash
flask --app app run
```

默认访问地址：

```text
http://127.0.0.1:5000/
```

## 演示账号

初始化数据中包含以下演示账号：

```text
用户名：admin
密码：123
```

```text
用户名：xkh
密码：666
```

## 关键路由

| 路由 | 功能 |
| --- | --- |
| `/` | 镜头排行榜首页 |
| `/search` | 镜头搜索 |
| `/auth/login` | 登录 |
| `/auth/register` | 注册 |
| `/users/<UID>` | 用户主页 |
| `/users/update_profile` | 修改用户资料 |
| `/users/reset` | 修改密码 |
| `/users/logout` | 退出登录 |
| `/users/<UID>/post` | 用户评论列表 |
| `/lens/<ranking>` | 镜头详情页 |
| `/lens/<ranking>/upload` | 提交评论 |
| `/lens/chart` | 数据图表页 |
| `/lens/table` | 数据表格页 |

## 最近修复与优化

- 修复未启动 MySQL 时首页无法打开的问题，默认改为 SQLite。
- 新增本地数据库自动初始化逻辑。
- 修复注册 GET 请求没有返回页面的问题。
- 修复未登录用户访问资料修改、评论提交时可能触发异常的问题。
- 修复评论上传中错误变量判断导致的逻辑问题。
- 修复退出登录时 Session 不存在导致报错的问题。
- 修复图表页依赖外部 ECharts CDN 导致本地浏览器不显示图表的问题。
- 为图表容器设置明确宽高，提升默认浏览器渲染稳定性。
- 将旧入口 `all.py` 收敛为当前应用入口代理，避免两套代码逻辑分叉。

## 后续可扩展方向

- 密码哈希存储，避免明文密码。
- 关注功能完整实现。
- 镜头收藏功能完整实现。
- 评论回复功能完整实现。
- 后台管理镜头数据。
- 基于真实镜头数据动态生成图表。
- 增加分页、排序和筛选功能。
- 增加单元测试和端到端测试。

## 项目定位

本项目适合作为 Flask Web 应用课程设计或个人作品集项目，重点展示：

- Flask 蓝图拆分
- ORM 数据建模
- 模板渲染
- 登录态管理
- 本地数据库初始化
- 图表可视化
- 传统 HTML/CSS/JS Web 项目组织方式
