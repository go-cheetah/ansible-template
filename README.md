# ansible-template

cheetah 的 Ansible 模板仓库（`go-cheetah/ansible-template`）。

使用方式：

```bash
cheetah create ansible -n <project>
```

## 仓库结构说明

- `*.tmpl` 文件在生成时会被渲染（变量：`{{ .Title }}` = 项目名），后缀 `.tmpl` 会被去掉；其余脚本原样复制。
- `README.md.tmpl` 渲染后是生成项目的 README（生成时覆盖本仓库 README 的复制副本）。
- `AGENTS.md.tmpl` 渲染后是生成项目的 AI 编码约束（保持 <= 40 行）。
- `config/config.ini.tmpl` 里的示例 IP/密码仅用于占位；用户应填写目标主机信息且不提交真实凭据。

## 维护约定

- 规范优先落到 Makefile（`lint`/`test`/`verify`/`run`）、CI 与 `docs/adr`，而不是写长文档。
- `start.sh` 的加载顺序是架构约束，调整前需同步更新 `AGENTS.md` 与 ADR。
- 本模板为非 Go 项目，不套用 Go 的 lint/测试工具链；`make verify` 以 `bash -n` 为基础，工具可用时补充 shellcheck / ansible-lint / `--syntax-check`。
- 修改后在本仓库同步 `internal/command/templates/ansible` 克隆，并用 cheetah 生成示例项目跑 `make verify` 验证。
