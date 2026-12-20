# k-etl-reconcile

K0759 · 源目标对账 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

源目标对账核验器，校验行数完全一致且数值总和漂移在容差 tolerance 之内，超差或行数不符报告明确偏差。

## 架构与安装

根门面 [`etl_reconcile.k`](etl_reconcile.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import etl_reconcile;`：

```sh
k add kense-labs/k-etl-reconcile --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](etl_reconcile.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：源目标行数差异 0..1、数值总和差 0..4 与容差 -1..2 共 32 组对账核验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
