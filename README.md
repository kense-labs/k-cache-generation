# k-cache-generation

K0694 · 代次失效 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

代次(Epoch) O(1) 缓存整体失效引擎，推进当前代次即逻辑失效全部旧代次条目，拒绝非正步长。

## 架构与安装

根门面 [`cache_generation.k`](cache_generation.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import cache_generation;`：

```sh
k add kense-labs/k-cache-generation --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](cache_generation.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：初始代次 1..3、推进步长 0..3 与条目所属代次 1..3 共 36 组代次校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
