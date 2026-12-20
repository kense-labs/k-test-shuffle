# k-test-shuffle

K0850 · 测试顺序扰动 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

确定性种子测试顺序扰动器（Fisher-Yates + LCG），保证相同种子可重放且重排结果严格为 0..n-1 的双射排列。

## 架构与安装

根门面 [`test_shuffle.k`](test_shuffle.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import test_shuffle;`：

```sh
k add kense-labs/k-test-shuffle --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](test_shuffle.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：用例数 0..6 与 6 种确定性种子共 36 组双射排列校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
