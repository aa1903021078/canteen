# AGENTS.md

使用中文与我进行沟通。

## 项目简介

校园食堂点餐管理系统，前后端分离架构。包含管理后台和学生前台两个界面。

## 技术栈

- **后端**：Spring Boot 3.3.1 / Java 21 / MyBatis / MySQL / PageHelper / JWT / Hutool
- **前端**：Vue 3 / Vite / Element Plus / Axios / ECharts / wangEditor / Sass

## 项目结构

```
canteen/
├── springboot/                      # 后端项目
│   ├── pom.xml
│   ├── files/                       # 上传文件存储目录
│   └── src/main/
│       ├── java/com/example/
│       │   ├── SpringbootApplication.java
│       │   ├── common/              # 公共模块
│       │   │   ├── Result.java      # 统一响应封装
│       │   │   ├── Constants.java
│       │   │   ├── config/          # 配置（CORS、JWT拦截器、Web配置）
│       │   │   └── enums/           # 枚举（ResultCodeEnum、RoleEnum）
│       │   ├── controller/          # REST 控制器
│       │   ├── entity/              # 实体类（Account 为基类）
│       │   ├── mapper/              # MyBatis Mapper 接口
│       │   ├── service/             # 业务逻辑层
│       │   ├── exception/           # 异常处理（GlobalExceptionHandler）
│       │   └── utils/               # 工具类（TokenUtils）
│       └── resources/
│           ├── application.yml      # 配置文件（端口 9090）
│           └── mapper/              # MyBatis XML 映射文件
└── vue/                             # 前端项目
    ├── package.json
    ├── vite.config.js
    └── src/
        ├── main.js
        ├── App.vue
        ├── router/index.js          # 路由配置
        ├── utils/request.js         # Axios 请求封装
        └── views/
            ├── Login.vue / Register.vue / 404.vue
            ├── Manager.vue          # 管理后台布局
            ├── Front.vue            # 学生前台布局
            ├── manager/             # 管理后台页面
            └── front/               # 学生前台页面
```

## 代码规范

### 后端

- **分层结构**：Controller → Service → Mapper，逐层调用
- **统一响应**：所有接口返回 `Result` 对象，成功用 `Result.success()` / `Result.success(data)`，失败用 `Result.error(msg)`
- **实体类**：手写 getter/setter，不使用 Lombok；`Account` 是 `Admin` 和 `Student` 的父类
- **依赖注入**：使用 `@Resource` 注解
- **API 风格**：`@PostMapping("/add")`、`@PutMapping("/update")`、`@DeleteMapping("/delete/{id}")`、`@GetMapping("/selectAll")`
- **分页查询**：使用 PageHelper，返回 `PageInfo` 对象
- **数据库字段映射**：MyBatis 开启了驼峰命名自动转换（`map-underscore-to-camel-case: true`）

### 前端

- **UI 框架**：Element Plus，图标使用 `@element-plus/icons-vue`
- **HTTP 请求**：通过 `utils/request.js` 封装的 Axios 实例
- **路由**：管理后台 `/manager/*`，学生前台 `/front/*`
- **富文本编辑器**：wangEditor
- **图表**：ECharts

## 业务模块

| 模块 | 实体 | 说明 |
|------|------|------|
| 用户管理 | Admin / Student | 管理员和学生，继承 Account |
| 菜品分类 | Category | 菜品的分类管理 |
| 菜品管理 | Dish | 菜品 CRUD |
| 点单 | DishItem | 学生购物车/点单 |
| 订单 | Orders / OrdersItem | 订单及订单明细 |
| 公告 | Notice | 系统公告 |
| 资讯 | Information | 资讯发布与详情 |
| 轮播图 | Sideshow | 首页轮播图 |
| 反馈 | Feedback | 反馈建议 |
| 浏览记录 | History | 菜品浏览记录 |
| 点赞/收藏 | Praise / Collect | 菜品点赞与收藏 |
| 搜索 | Search | 搜索记录 |
| 统计 | Statistics（仅Controller） | 数据统计 |
| AI 客服 | AiCustomerService（仅前端） | AI 客服对话 |

## 运行

- **后端**：端口 `9090`，数据库 `canteen`（远程 MySQL）
- **前端**：`npm run dev` 启动开发服务器
