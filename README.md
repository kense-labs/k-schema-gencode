# k-schema-gencode

K0400 · 命名和导入规划 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

代码生成导入与命名规划器，按字典序去重排序导入模块、自动拦截自导入循环与非法模块名，保证重复生成字节完全一致。

## 架构与安装

根门面 [`schema_gencode.k`](schema_gencode.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import schema_gencode;`：

```sh
k add kense-labs/k-schema-gencode --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](schema_gencode.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：覆盖乱序重复导入去重排序、自导入循环拒绝、非法模块名与空列表共 32 组样本。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
