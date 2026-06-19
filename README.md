# 新闻展示手机程序

课程作业 Project 1a：新闻展示手机程序。

## 技术栈

- 后端：Java 17、Spring Boot 3、JdbcTemplate
- 数据库：H2 文件数据库，兼容 MySQL 模式
- 前端：HTML、CSS、JavaScript
- 开发工具：IDEA 打开后端项目，VS Code 可单独打开 `frontend` 前端目录

## 项目结构

```text
news-mobile-project
├─ pom.xml
├─ frontend                  # VS Code 可运行的正式前端代码
├─ src/main/java             # Java 后端代码
├─ src/main/resources
│  ├─ application.yml
│  ├─ schema.sql             # 数据库表和视图
│  ├─ data.sql               # 初始化演示数据
│  └─ static                 # Spring Boot 直接访问的前端页面
└─ api-test.http             # 接口测试文件
```

## IDEA 运行后端

1. 用 IDEA 打开本文件夹：`E:\yidong\news-mobile-project`
2. 等待 Maven 自动下载依赖。
3. 打开 `src/main/java/com/example/newsmobile/NewsMobileApplication.java`。
4. 点击 main 方法旁边的绿色运行按钮。
5. 浏览器访问 `http://localhost:8080`。

## VS Code 运行前端

1. 先确保 Java 后端已经启动。
2. 用 VS Code 打开 `E:\yidong\news-mobile-project\frontend`。
3. 在 VS Code 终端执行 `npm start`。
4. 浏览器访问 `http://localhost:5500`。
5. 页面会自动请求 `http://localhost:8080` 的后端接口。

## 常用接口

- `GET http://localhost:8080/api/categories`：新闻分类
- `GET http://localhost:8080/api/news?category=recommend`：新闻列表
- `GET http://localhost:8080/api/news/1`：新闻详情
- `GET http://localhost:8080/api/videos`：视频列表
- `GET http://localhost:8080/api/favorites`：收藏列表
- `POST http://localhost:8080/api/favorites/1/toggle`：收藏或取消收藏

## 数据库控制台

后端启动后访问 `http://localhost:8080/h2-console`。

连接信息：

```text
JDBC URL: jdbc:h2:file:./data/news_mobile_app
User Name: sa
Password: 留空
```

如果连接失败，可以使用 `application.yml` 中完整的 JDBC URL。
