# <需求名>

## 背景与目标

一句话说明为什么做、做完达到什么效果。
示例：给 `base` 角色增加 NTP 时间同步任务，保证初始化后的主机时间一致。

## 做什么

- 示例：`playbooks/roles/base/tasks/main.yml` 增加安装并启动 NTP 的任务
- 示例：任务在 `playbooks/site.yml` 已挂载的 `base` 角色内执行

## 明确不做什么

- 示例：不新增角色，不改动 `config/config.ini` 的主机清单格式
- 示例：不改动 `start.sh` 的加载顺序

## 对外契约

- 配置：`config/config.ini` 每行 `IP 用户名 密码 端口`
- 入口：`bash start.sh`（校验配置 -> 生成 inventory -> 执行 playbook）
- 角色：`playbooks/site.yml` 与 `playbooks/roles/<role>/tasks/main.yml`

## 验收条件

- [ ] 示例：`make verify` 通过
- [ ] 示例：`bash start.sh --help` 正常输出帮助
- [ ] 示例：目标主机执行后服务已启动（需在测试机验证）

## 尚未确定的问题

- 无（有就逐条列出，不要先按猜测实现）
