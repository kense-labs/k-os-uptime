# k-os-uptime

K1080 · 系统运行时长 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

系统运行时长计算器，基于启动单调读数与当前单调读数计算运行秒数并分解为天/时/分/秒，拒绝时钟倒退。

## 架构与安装

根门面 [`os_uptime.k`](os_uptime.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import os_uptime;`：

```sh
k add kense-labs/k-os-uptime --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](os_uptime.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：时钟源可用性、启动读数与当前读数组合共 40 组运行时长计算与分解校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
