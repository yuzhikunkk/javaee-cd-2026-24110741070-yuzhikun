# ShopManager 店铺记账与库存管理系统

- 题目：店铺记账与库存管理系统（仓储与库存管理方向）
- 抽题编号：以《选题确认单》为准
- 技术栈：Java EE 8（Servlet 4.0 / JSP / EL）、JDK 8、Apache Tomcat 9、MySQL 8、JDBC

系统围绕小型店铺的进货、销售与记账流程，实现商品档案、分类与供应商维护、采购入库、销售/报损出库、收支流水和统计报表。入库与出库在单事务内同步更新库存并自动生成收支流水，保证账实一致。

## 目录说明

| 路径 | 内容 |
|---|---|
| `src/com/shop/entity` | 9 个实体类，与 `shop_db` 9 张表一一对应 |
| `src/com/shop/servlet` | 8 个 Servlet，承担登录、基础档案、出入库、收支与报表请求 |
| `src/com/shop/filter` | `LoginFilter`，未登录请求跳转登录页 |
| `src/com/shop/util` | `DBUtil`（JDBC 连接）与 `EncodingFilter`（UTF-8 编码） |
| `webapp` | JSP 页面、`static/css/style.css`、`WEB-INF/web.xml`、公共导航与数据库驱动 |
| `db/shop_db.sql` | 建库脚本与初始化演示数据，可一键建库 |
| `docs/需求` | 需求规格说明书 |
| `docs/设计` | 架构设计说明书、数据库设计说明书、接口清单 |
| `docs/测试` | 测试用例集、测试报告 |
| `docs/部署说明.md` | 从零部署步骤，对应 `DEPLOY.md` |
| `docs/工程总结报告.md` | 工程复盘与设计取舍 |
| `AI_LOG.md` | AI 协作记录 |

## 运行步骤

1. 安装 JDK 8、Tomcat 9、MySQL 8，确认 `java -version` 为 1.8.x。
2. 导入数据库：`mysql -u root -p < db/shop_db.sql`。
3. 按本机 MySQL 账号密码修改 `src/com/shop/util/DBUtil.java` 中的 `USERNAME` 与 `PASSWORD`，重新编译到 `webapp/WEB-INF/classes`。
4. 将 `webapp` 打包为 `ShopManager.war`（或直接在 IDE 中部署 docBase=`webapp`、contextPath=`/ShopManager`），放入 Tomcat 9 的 `webapps` 目录并启动。
5. 浏览器访问 `http://localhost:8080/ShopManager/login.jsp`，默认演示账号 `admin` / `123456`。

详细的故障排查与非 IDE 访问验证见 `docs/部署说明.md`。

## 数据库初始化

`db/shop_db.sql` 包含建库、9 张表及演示数据（管理员、4 个分类、3 家供应商、6 个商品、1 张入库单、1 张出库单、4 条收支流水）。单据编号与业务时间一致，入库/出库与其自动生成的流水时间严格一致。导入后应看到 9 张表，且 `sys_user` 中存在 `admin` 账号。

## AI 工具使用声明

开发过程中使用 AI 编程工具辅助代码补全、语法与 API 查询、报错解释、测试骨架生成和文档措辞整理（对应课程 L1 自由使用范围）。涉及需求拆解、架构与数据库设计草案、核心业务规则梳理及文档补全的实质性协作，均在 `AI_LOG.md` 中逐条记录时间、工具、目的、提示要点、产出摘要与采纳修改情况。核心代码均在理解后由本人复核与调整，答辩时可说明调用链与设计取舍。
