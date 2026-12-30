# AI 协作记录（AI_LOG）

记录实质性 AI 协作（对应课程 L2 须声明范围）。L1 范围的补全、语法与 API 查询、报错解释与措辞整理不逐条记录，已在 `README.md` 声明。

| 时间 | 工具 | 目的 | 提示要点 | 产出摘要 | 采纳与修改情况 |
|---|---|---|---|---|---|
| 2026-11-26 | WorkBuddy AI | 搭建 Java EE 8 运行环境 | 区分 Eclipse Dynamic Web Project 与 JakartaEE 项目，确认 JDK 8 + Tomcat 9 + Servlet 4.0 | 判定项目无 pom.xml、使用 `javax.*`，给出 JDK 8、Tomcat 9 与 Smart Tomcat 的配置路径，并核对编译产物位置 | 采纳，配好 JDK 8 与 Tomcat 9.0.122，将 20 个已编译类放入 `webapp/WEB-INF/classes`，部署路径 `/ShopManager` |
| 2026-11-27 | WorkBuddy AI | 排查中文乱码问题 | 表单提交含中文的商品名称与分类后，列表页显示为 `??`，修改后重新打开仍是乱码 | 现象重现：未统一请求编码时，以 UTF-8 页面提交「农夫山泉矿泉水」，`request.getParameter` 按默认 ISO-8859-1 解码写入 MySQL，列表与详情页均显示乱码；另在 URL 携带中文查询关键字时同样乱码。解决方案：新增 `EncodingFilter` 对 request/response 统一设置 UTF-8，并在 `web.xml` 中先于 `LoginFilter` 注册；JSP 统一 `pageEncoding="UTF-8"`；JDBC URL 加 `useUnicode=true&characterEncoding=UTF-8`；数据库与表使用 `utf8mb4` | 采纳。`EncodingFilter` 位于过滤器链首位，中文商品、分类、供应商名称及按名称模糊查询均正常显示，无乱码 |
| 2026-11-28 | WorkBuddy AI | 梳理需求边界与核心业务规则 | 从店铺记账与库存管理场景提炼一条业务主线，明确实现范围 | 明确入库增库存并记支出、销售出库扣库存并记收入、报损只扣库存不记账；剔除非本期扩展 | 采纳，按此口径编写需求规格说明书与接口清单 |
| 2026-12-02 | WorkBuddy AI | 设计数据库表结构与事务边界 | 用 9 张表覆盖档案、单据与自动流水，保证账实一致 | 确定 9 张表、单号与用户名唯一约束、`decimal` 金额口径、`biz_type + ref_id` 关联，以及出入库同一事务内 `FOR UPDATE` 校验并扣库存 | 采纳并复核 `StockInServlet`、`StockOutServlet` 的提交与回滚边界，在临时库验证一键建库 |
| 2026-12-05 | WorkBuddy AI | 整理设计、测试与部署文档 | 按项目实现核对架构、接口、表结构与测试用例 | 补齐 10 份文档：`README.md` 写运行方式与目录结构；`docs/需求/需求规格说明书.md` 写系统边界、用例、FR-01~09 与验收标准；`docs/设计/架构设计说明书.md` 写三层结构、过滤器顺序与 ADR；`docs/设计/数据库设计说明书.md` 写 E-R 模型、9 张表字段、索引与一致性设计；`docs/设计/接口清单.md` 写认证、档案、单据、财务与报表接口参数及跳转；`docs/测试/测试用例集.md` 与 `docs/测试/测试报告.md` 写 20 条用例与 302/200/一键建库回归结果；`docs/部署说明.md` 与 `docs/工程总结报告.md` 写环境配置与取舍复盘 | 采纳，逐项对照 Servlet、`db/shop_db.sql` 与回归结果修正描述；后续按评审意见补全 FR-03 供应商管理、UC-05 商品档案维护、`/finance` 与 `/report` 接口、9 张表字段明细，保持文档与代码一致 |
