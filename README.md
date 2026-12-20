# k-language-bpe

K1742 · 字节对编码 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

字节对编码（BPE）单轮非重叠相邻令牌对合并器，严格满足 out_len + merges == in_len 长度守恒。

## 架构与安装

根门面 [`language_bpe.k`](language_bpe.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import language_bpe;`：

```sh
k add kense-labs/k-language-bpe --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](language_bpe.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：输入序列长度、合并对命中次数与新令牌编号合法性共 24 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
