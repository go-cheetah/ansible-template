# ADR 0001：shell 预处理 + Ansible 执行

日期：2026-12-30
状态：已接受

## 背景

项目由 cheetah `ansible` 模板生成，面向通过 SSH 密码连接批量初始化主机。需要在执行 Ansible 前完成环境准备、参数校验与 inventory 生成。

## 决策

1. **shell 编排**：`start.sh` 是唯一入口，按固定顺序加载 `core/common.sh`、`config/config.sh`、`config/parm.sh`、`config/config.ini`、`config/check_config.sh`、`config/set_config.sh`、`core/gen_inventory_file.sh`，最后调用 `ansible-playbook -i inventory playbooks/site.yml --become`。
2. **配置分层**：`config/config.sh` 提供默认变量；`config/config.ini` 由用户填写主机清单（`IP 用户名 密码 端口`，每行一台），不提交真实凭据；`config/set_config.sh` 计算派生变量。
3. **inventory 运行时生成**：`core/gen_inventory_file.sh` 根据清单生成 `/tmp/inventory.<时间戳>`，不入库。
4. **role 组织**：`playbooks/site.yml` 作为入口，任务放在 `playbooks/roles/<role>/tasks/main.yml`，`base` 为示例角色。
5. **架构守护**：`make verify` 执行 shell 语法检查（`bash -n`），在工具可用时执行 shellcheck / ansible-lint / `ansible-playbook --syntax-check`，并在 CI 中运行。

## 后果

- 执行依赖 `ansible` 与 `sshpass`，且默认使用密码连接；生产环境建议改用 SSH 密钥并移除明文密码。
- 新增初始化任务优先在 `playbooks/roles` 中增加 role，并在 `site.yml` 中挂载，避免把逻辑堆进 `start.sh`。
