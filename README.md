# k-education-links

K1973 · 交叉引用校验 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

文档站交叉引用目标校验器，将全部出链目标 ID 与已注册页面/锚点集合核对并精确报告断链数量。

## 架构与安装

根门面 [`education_links.k`](education_links.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import education_links;`：

```sh
k add kense-labs/k-education-links --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](education_links.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：全有效链接、单个/多个悬空断链与空目标表共 16 组交叉引用校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
