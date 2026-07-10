-- Active: 1714353067718@@127.0.0.1@3306@lens
CREATE DATABASE IF NOT EXISTS `test` DEFAULT CHARACTER SET = 'utf8mb4';
USE `test`;

-- 创建用户表
CREATE TABLE IF NOT EXISTS users ( 
UID INTEGER AUTO_INCREMENT PRIMARY KEY,
username VARCHAR(20),
password VARCHAR(20),
email VARCHAR(40),
jianjie VARCHAR(100)
);

-- 创建镜头表
CREATE TABLE IF NOT EXISTS lens ( 
ranking INTEGER PRIMARY KEY,
lensname VARCHAR(50),
filter_size VARCHAR(10),
F_max VARCHAR(10),
frame VARCHAR(10),
usages VARCHAR(10),
mount VARCHAR(20),
classes VARCHAR(20),
weights VARCHAR(20),
focus_range VARCHAR(50),
CFD VARCHAR(100),
price INTEGER,
links VARCHAR(255),
INDEX idx_lensname (lensname) -- 添加索引以支持外键引用
);

-- 用户镜头收藏表(多对多关系所必须的第三张表)
CREATE TABLE IF NOT EXISTS collections ( 
u_id INTEGER,
lensname VARCHAR(50),
timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (u_id) REFERENCES users (UID),
FOREIGN KEY (lensname) REFERENCES lens (lensname),
PRIMARY KEY (u_id, lensname)
);

-- -- 用户关注表(多对多关系所必须的第三张表)
-- CREATE TABLE IF NOT EXISTS followers ( 
-- follow_id INTEGER AUTO_INCREMENT PRIMARY KEY,
-- follower_id INTEGER,
-- following_id INTEGER,
-- FOREIGN KEY (follower_id) REFERENCES users (UID),
-- FOREIGN KEY (following_id) REFERENCES users (UID)
-- );

-- 创建评论表
CREATE TABLE IF NOT EXISTS reviews ( 
id INTEGER AUTO_INCREMENT PRIMARY KEY,
lensname VARCHAR(50),
body TEXT,
score INTEGER,
timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
u_id INTEGER,
FOREIGN KEY (u_id) REFERENCES users (UID), -- 同样确保这里也是 UID
FOREIGN KEY (lensname) REFERENCES lens (lensname)
);

-- 创建回复表
CREATE TABLE IF NOT EXISTS replies ( 
id INTEGER AUTO_INCREMENT PRIMARY KEY,
body TEXT,
timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
u_id INTEGER,
r_id INTEGER,
FOREIGN KEY (u_id) REFERENCES users (UID),
FOREIGN KEY (r_id) REFERENCES reviews (id)
);

/* 导入用户数据 */
INSERT INTO `users` VALUES (NULL,'admin','123','admin@example.com','随便写点什么吧!');
INSERT INTO `users` VALUES (NULL,'xkh','666','xkh@example.com','我真的受不了辣!');
INSERT INTO `users` VALUES (NULL,'大牛牛','123','demo@example.com','大大大牛牛牛');


/* 导入镜头数据 */
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (1, '腾龙28-200mm f/2.8-5.6 Di III RXD', '67mm', 'F2.8-5.6', '全画幅镜头', '标准镜头', '索尼E卡口', '微单镜头', '575g', '28-200mm', '广角端：0.19m，长焦端：0.80m', 5490, 'https://2e.zol-img.com.cn/product/223_320x240/680/ceuIdB90FwCE.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (2, '索尼FE 24-70mm f/2.8 GM II（SEL2470GM2）', '82mm', 'F2.8', '135mm全画幅镜头', '标准镜头', 'FE卡口', '微单镜头', '约695g', '28-200mm', '0.21m（24mm处），0.3（70mm处）m', 14499, 'https://2e.zol-img.com.cn/product/225_320x240/870/cezm23ldPeK9w.png');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (3, '索尼FE 24-70mm f/2.8 GM（SEL2470GM）', '82mm', 'F2.8', '135mm全画幅镜头', '标准镜头', 'FE卡口', '微单镜头', '886g', '24-70mm', '0.38m', 14999, 'https://2e.zol-img.com.cn/product/221_320x240/716/celPAa7VHEqw.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (4, '尼康尼克尔 Z 24-200mm f/4-6.3 VR', '67mm', 'F4.0', '135mm全画幅镜头', '中长焦镜头', '尼康Z卡口', '微单镜头', '570g', '24-200mm', '0.5m', 6580, 'https://2b.zol-img.com.cn/product/223_320x240/703/ceFbGx0HdiIMU.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (5, '佳能RF 50mm f/1.8 STM', '43mm', 'F1.8', '全画幅镜头', '广角镜头', '佳能RF卡口', '微单镜头', '160g', '50mm', '0.3m', 1299, 'https://i4-prosmall-fd.zol-img.com.cn/t_s80x60/g7/M00/00/01/ChMkK2LsyOqIZDHtAAAO5Uf9W5AAAGAAgFhy_EAAA79654.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (6, '尼康尼克尔 Z DX 50-250mm f/4.5-6.3 VR', '62mm', 'F4.5-6.3', '全画幅镜头', '长焦镜头', '尼康Z卡口', '微单镜头', '405g', '50-250mm', '0.3m', 2500, 'https://2c.zol-img.com.cn/product/202_320x240/442/ceINmHjxisqw.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (7, '佳能RF 100-500mm f/4.5-7.1 L IS USM', '77mm', 'F4.5', '135mm全画幅镜头', '超长焦镜头', '佳能RF卡口', '微单镜头', '1370g', '100-500mm', '0.9m', 26999, 'https://2b.zol-img.com.cn/product/222_320x240/477/cexR8NDbM76c.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (8, '索尼FE 24-105mm f/4 G OSS（SEL24105G）', '77mm', 'F4.0', '135mm全画幅镜头', '标准镜头', '佳能RF卡口', '微单镜头', '663g', '24-105mm', '0.38m', 8499, 'https://2c.zol-img.com.cn/product/223_320x240/552/ceW4LvlLnMe3o.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (9, '佳能RF 24-70mm f/2.8 L IS USM', '82mm', 'F2.8', '135mm全画幅镜头', '标准镜头', '佳能RF卡口', '微单镜头', '900g', '24-70mm', '广角端：0.21m，远摄端：约0.38m', 15888, 'https://2d.zol-img.com.cn/product/196_320x240/257/cekejR8ZXZd9.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (10, '佳能EF 70-200mm f/2.8L IS III USM', '77mm', 'F2.8', '135mm全画幅镜头', '中长焦镜头', '佳能EF卡口', '单反镜头', '1480g', '70-200mm', '1.2m', 13999, 'https://2e.zol-img.com.cn/product/191_320x240/76/ceAEZaXG1Imc.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (11, '索尼FE 50mm f/1.2 GM', '72mm', 'F1.2', '全画幅镜头', '标准镜头', '索尼FE卡口', '微单镜头', '778g', '50mm', '0.4m', 17779, 'https://2d.zol-img.com.cn/product/226_320x240/977/cef5TVukfEAJo.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (12, '佳能RF 70-200mm f/2.8 L IS USM', '77mm', 'F2.8', '135mm全画幅镜头', '中长焦镜头', '佳能RF卡口', '微单镜头', '1070g', '70-200mm', '0.4m', 16999, 'https://2f.zol-img.com.cn/product/196_320x240/277/ceVuPghmITLw.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (13, '尼康尼克尔 Z 24-120mm f/4 S', '77mm', 'F4', '全画幅镜头', '长焦镜头', '尼康Z卡口', '微单镜头', '约630g', '24-120mm', '约0.35m', 7999, 'https://2e.zol-img.com.cn/product/223_320x240/724/ceYGOWFxt8EMk.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (14, '索尼E PZ 16-50mm f/3.5-5.6 OSS（SELP1650）', '40.5mm', 'F3.5-F5.6', 'APS画幅镜头', '标准镜头', 'E mount卡口', '微单镜头', '116g', '16-50mm', '0.25m', 899, 'https://2a.zol-img.com.cn/product/101_320x240/480/ceLJHleQbSKuY.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (15, '永诺50mm f/1.8', '52mm', 'F1.8', 'APS画幅镜头', '标准镜头', '佳能卡口', '微单镜头', '120g', '16-50mm', '0.45m', 320, 'https://2e.zol-img.com.cn/product/147_320x240/520/cemYDohmcFmw.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (16, '佳能EF 50mm f/1.4 USM', '58mm', 'F1.4', '135mm全画幅镜头', '标准镜头', '佳能EF卡口', '单反镜头', '290g', '50mm', '0.45m', 2499, 'https://2a.zol-img.com.cn/product/222_320x240/554/ceYT0wQ1Sz9To.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (17, '索尼20-70mm f/4.0 G', '82mm', 'F4.0', '135mm全画幅镜头', '标准镜头', 'FE卡口', '微单镜头', '886g', '20-70mm', '0.25m', 7999, 'https://2a.zol-img.com.cn/product/227_320x240/954/ceumxMqLxosCw.png');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (18, '尼康Nikkor Z 24-70mm f/2.8 S', '82mm', 'F2.8', '135mm全画幅镜头', '标准镜头', '尼康Z卡口', '微单镜头', '805g', '24-70mm', '0.38m', 14999, 'https://2a.zol-img.com.cn/product/196_320x240/884/ceObrM7UqtVJY.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (19, '佳能EF 24-105mm f/4L IS USM', '77mm', 'F4.0', '135mm全画幅镜头', '标准镜头', '佳能EF卡口', '单反镜头', '670g', '24-105mm', '0.45m', 7990, 'https://2b.zol-img.com.cn/product/221_320x240/949/ceEwIGkRm00ag.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (20, '适马85mm f/1.4 DG DN Art（索尼E卡口）', '77mm', 'F1.4', '135mm全画幅镜头', '中长焦镜头', '索尼E卡口', '微单镜头', '625g', '85mm', '0.85m', 6999, 'https://2c.zol-img.com.cn/product/223_320x240/492/cebZPGbNDU8s.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (21, '佳能EF 24-70mm f/2.8L II USM', '82mm', 'F2.8', '135mm全画幅镜头', '标准镜头', '佳能EF卡口', '单反镜头', '805g', '24-70mm', '0.38m', 12499, 'https://2e.zol-img.com.cn/product/221_320x240/878/ceK6tDYUCTNqw.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (22, '尼康尼克尔 Z 70-180mm f/2.8', '67mm', 'F2.8', '135mm全画幅镜头', '标准镜头', '尼康Z卡口', '微单镜头', '795g', '70-180mm', '70mm变焦位置：约0.27m;180mm变焦位置：约0.85m', 8899, 'https://2b.zol-img.com.cn/product/248_320x240/39/cewW90Fjntzss.png');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (23, '腾龙70-180mm f/2.8 Di III VXD', '67mm', 'F2.8', '135mm全画幅镜头', '中长焦镜头', '索尼E卡口', '微单镜头', '810g', '70-180mm', '0.85m', 7880, 'https://2c.zol-img.com.cn/product/223_320x240/750/ceoatjCY4LCk.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (24, '佳能RF 100-400mm f/5.6-8 IS USM', '67mm', 'F5.6-8', '全画幅镜头', '超远摄镜头', '佳能RF卡口', '微单镜头', '约635g', '100-400mm', '约0.88（200mm时）m', 5799, 'https://2f.zol-img.com.cn/product/226_320x240/877/cezFycgCmOMBw.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (25, '佳能RF 35mm f/1.8 Macro IS STM', '52mm', 'F5.6-8', '全画幅镜头', '广角镜头，微距镜头', '佳能RF卡口', '微单镜头', '305g', '35mm', '0.17m', 3298, 'https://2c.zol-img.com.cn/product/193_320x240/996/ceR40VBYZItiE.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (26, '适马24-70mm f/2.8 DG DN Art（索尼E卡口）', '82mm', 'F2.8', '135mm全画幅镜头', '标准镜头', '索尼E卡口', '微单镜头', '835g', '24-70mm', '0.18m', 6899, 'https://2e.zol-img.com.cn/product/223_320x240/802/ceQX8CgeEcBYA.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (27, '腾龙35-150mm f/2-2.8 Di III VXD', '82mm', 'F2-2.8', '全画幅镜头', '中长焦镜头', '索尼E卡口', '微单镜头', '1165g', '35-150mm', '广角端：0.33m;望远端：0.85m', 13300, 'https://2a.zol-img.com.cn/product/223_320x240/682/ce3gSn9ZD7zuQ.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (28, '尼康尼克尔 Z 40mm f/2', '52mm', 'F2', '全画幅镜头', '标准镜头', '尼康Z卡口', '微单镜头', '约170g', '40mm', '距焦平面约0.29m', 1999, 'https://2b.zol-img.com.cn/product/226_320x240/197/ced7wDyre2pU2.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (29, '佳能EF 70-200mm f/2.8L IS II USM', '77mm', 'F2.8', '135mm全画幅镜头', '中长焦镜头', '佳能EF卡口', '单反镜头', '1490g', '70-200mm', '1.2m', 11880, 'https://2c.zol-img.com.cn/product/221_320x240/646/ceFIkALdf1P2.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (30, '佳能RF 24-105mm f/4L IS USM', '77mm', 'F2.8', '135mm全画幅镜头', '中长焦镜头', '佳能RF卡口', '微单镜头', '700g', '24-105mm', '0.45m', 8699, 'https://2c.zol-img.com.cn/product/193_320x240/990/ceu3KGchcMspM.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (31, '索尼E PZ 18-105mm f/4.0 G OSS（SELP18105G）', '72mm', 'F4.0', 'APS画幅镜头', '中长焦镜头', 'E mount卡口', '微单镜头', '427g', '18-105mm', '0.45m', 3299, 'https://2e.zol-img.com.cn/product/118_320x240/308/cegWJXpiQ2iyQ.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (32, '索尼FE 70-200mm f/2.8 GM OSS II（SEL70200GM2）', '77mm', 'F2.8', '全画幅镜头', '中长焦镜头', 'E mount卡口', '微单镜头', '1045g', '70-200mm', '0.4-0.82m', 18999, 'https://2f.zol-img.com.cn/product/223_320x240/633/ceHSDEAums41M.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (33, '尼康尼克尔 Z 100-400mm f/4.5-5.6 VR S', '77mm', 'F4.5-5.6', '全画幅镜头', '长焦镜头', '尼康Z卡口', '微单镜头', '1355g', '100-400mm', '135mm变焦位置：约0:约0.78m;400mm变焦位置:约0.98m', 18999, 'https://2c.zol-img.com.cn/product/250_320x240/140/ce03aKAG0V5A.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (34, '索尼E 55-210mm f/4.5-6.3 OSS（SEL55210）', '49mm', 'F4.5', 'APS画幅镜头', '中长焦镜头', 'E mount卡口', '微单镜头', '345g', '55-210mm', '1m', 1299, 'https://2f.zol-img.com.cn/product/75_320x240/911/ceHs7MyoFvHQw.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (35, '索尼FE 35mm F1.8（SEL35F18F）', '55mm', 'F1.8', '35mm全画幅镜头', '广角镜头', '索尼E卡口', '微单镜头', '280g', '35mm', '0.22m', 4700, 'https://2a.zol-img.com.cn/product/199_320x240/456/cemtKlFj3GM.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (36, '尼康尼克尔 Z 50mm f/1.2 S', '82mm', 'F1.2', '135mm全画幅镜头', '标准镜头', '尼康Z卡口', '微单镜头', '1090g', '50mm', '0.45m', 14999, 'https://2f.zol-img.com.cn/product/207_320x240/839/cee6agsAYXEo.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (37, '适马56mm f/1.4 DC DN Contemporary（索尼口）', '55mm', 'F1.4', 'APS-C画幅镜头', '标准镜头', '索尼E卡口', '微单镜头', '280g', '50mm', '0.5m', 2599, 'https://2b.zol-img.com.cn/product/223_320x240/811/ce5kqP4oXEmbU.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (38, '尼康尼克尔 Z 70-200mm f/2.8 VR S', '77mm', 'F2.8', '135mm全画幅镜头', '长焦镜头', '尼康Z卡口', '微单镜头', '1360g', '70-200mm', '0.5m', 15599, 'https://2d.zol-img.com.cn/product/203_320x240/611/cem3gTy1vGLTs.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (39, '腾龙SP 70-300mm F/4-5.6 Di VC USD（A030）', '62mm', 'F4.0-5.6', '135mm全画幅镜头', '中长焦镜头', '佳能EF卡口，尼康F卡口', '微单镜头', '765g', '70-300mm', '1.5m', 2850, 'https://2d.zol-img.com.cn/product/180_320x240/331/ce8q9dvO4DrUM.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (40, '尼康尼克尔 Z 24-70mm f/4 S', '72mm', 'F4.0', '135mm全画幅镜头', '标准镜头', '尼康Z卡口', '微单镜头', '500g', '24-70mm', '0.3m', 6480, 'https://2b.zol-img.com.cn/product/192_320x240/309/cedRgKQYFdz4M.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (41, '尼康AF-S 尼克尔 24-120mm f/4G ED VR', '77mm', 'F4.0', '135mm全画幅镜头', '标准镜头', '尼康F卡口', '单反镜头', '约710g', '24-120mm', '0.45m', 5149, 'https://2a.zol-img.com.cn/product/223_320x240/720/celvrlRgiY8k.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (42, '富士XF 50-140mm f/2.8 R LM OIS WR', '72mm', 'F2.8', 'APS画幅镜头', '中长焦镜头', '富士XF卡口', '微单镜头', '995g', '50-140mm', '1m', 8699, 'https://2e.zol-img.com.cn/product/140_320x240/360/ce352GTQFBEqg.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (43, '尼康尼克尔 Z 180-600mm f/5.6-6.3 VR', '72mm', 'f5.6-6.3', '全画幅', '长焦镜头', '尼康Z卡口', '微单镜头', '1955g', '180-600mm', '1.3m', 12499, 'https://2d.zol-img.com.cn/product/246_320x240/409/ceSoF01GKREU.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (44, '腾龙17-70mm f/2.8 Di III-A VC RXD', '67mm', 'F2.8', 'APS画幅镜头', '标准镜头', '索尼E卡口', '微单镜头', '525g', '17-70mm', '广角端：0.19m，望远端：0.39m', 5220, 'https://2d.zol-img.com.cn/product/223_320x240/775/cecol40t8pn3s.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (45, '佳能RF 800mm f/11 IS STM', '95mm', 'F2.8', '135mm全画幅镜头', '超长焦镜头', '佳能RF卡口', '微单镜头', '1260g', '800mm', '6m', 5688, 'https://2c.zol-img.com.cn/product/206_320x240/780/ceaegqaKH13SM.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (46, '尼康AF-S 尼克尔 24-70mm f/2.8E ED VR', '82mm', 'F2.8', '135mm全画幅镜头', '标准镜头', '佳能RF卡口', '单反镜头', '约1070g', '24-70mm', '0.35m', 12799, 'https://2d.zol-img.com.cn/product/166_320x240/3/ce9TcnAOBSbm6.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (47, '佳能RF 100mm f/2.8 L MACRO IS USM', '67mm', 'F2.8', '全画幅镜头', '微距镜头', '佳能RF卡口', '微单镜头', '730g', '24-70mm', '0.26m', 10499, 'https://2b.zol-img.com.cn/product/226_320x240/17/cegv8VSKCvQU.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (48, '尼康Nikkor Z 14-30mm f/4 S', '82mm', 'f4', '135mm全画幅镜头', '超广角镜头', '尼康Z卡口', '微单镜头', '485g', '14-30mm', '0.28m', 8299, 'https://2f.zol-img.com.cn/product/196_320x240/719/ceqcber3KtFdM.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (49, '尼康AF-S 尼克尔 24-70mm f/2.8G ED', '77mm', 'F2.8', '135mm全画幅镜头', '标准镜头', '尼康F卡口', '单反镜头', '约900g', '24-70mm', '0.38m', 8899, 'https://2a.zol-img.com.cn/product/223_320x240/660/ce5Dxqa1GkszI.jpg');
INSERT INTO `lens`(`ranking`, `lensname`, `filter_size`, `F_max`, `frame`, `usages`, `mount`, `classes`, `weights`, `focus_range`, `CFD`, `price`, `links`) VALUES (50, '富士XC 50-230mm f/4.5-6.7 OIS', '58mm', 'F4.5-F6.7', 'APS画幅镜头', '中长焦镜头', '富士XF卡口', '微单镜头', '约900g', '50-230mm', '1.1m', 1399, 'https://2a.zol-img.com.cn/product/120_320x240/452/cesHHpgsSanv2.jpg');


/*导入评论数据 */
INSERT INTO `reviews`(`id`, `lensname`, `body`, `score`, `timestamp`, `u_id`) VALUES (NULL, '腾龙28-200mm f/2.8-5.6 Di III RXD','牛逼',6,'2003-7-23',1);
INSERT INTO `reviews`(`id`, `lensname`, `body`, `score`, `timestamp`, `u_id`) VALUES (NULL, '腾龙28-200mm f/2.8-5.6 Di III RXD','我是托儿啊托儿',10,'2003-7-23',2);


/* 算了怎么导也导不好,不导了,手动输入吧
-- 先看看安全目录吧
SHOW VARIABLES LIKE 'secure_file_priv';
LOAD DATA LOCAL INFILE './lens.csv' INTO TABLE lens FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 ROWS (ranking,
    lensname,
    filter_size,
    F_max,
    frame,
    usages,
    mount,
    classes,
    weights,
    focus_range,
    CFD,
    price
);*/
