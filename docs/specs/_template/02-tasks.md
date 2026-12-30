# <需求名> 任务

按阶段顺序执行，前一阶段验证通过后再进下一阶段。每条任务都要能单独验证；写不出「怎么验证」，说明还没切够，要再拆。

## 1. 需求与契约

- [ ] 复制 `docs/specs/_template/` 为 `docs/specs/<需求名>/`，填写 `01-spec.md`（验证：背景、做什么、不做什么、对外契约、验收条件均已填写）
- [ ] 确认配置格式与入口不变（验证：`config/config.ini` 每行仍为 `IP 用户名 密码 端口`，`bash start.sh --help` 正常输出）

## 2. 配置与校验

- [ ] 新增默认变量放在 `config/config.sh`，派生变量放在 `config/set_config.sh`（验证：`bash -n config/*.sh` 通过）
- [ ] 配置校验覆盖新增要求（验证：`bash start.sh --help` 可跑通配置加载与校验流程）

## 3. 角色与 inventory

- [ ] 在 `playbooks/roles/<role>/tasks/main.yml` 编写任务，并在 `playbooks/site.yml` 挂载（验证：任务文件存在且被 `site.yml` 引用）
- [ ] inventory 生成逻辑正确，不提交真实凭据（验证：检查 `core/gen_inventory_file.sh` 输出没有写入仓库）

## 4. 语法检查

- [ ] 本地语法检查通过（验证：`make verify` 通过；未安装 ansible 时会跳过 playbook 语法检查并打印安装命令）
- [ ] 安装 ansible 后检查 playbook 语法（验证：`ansible-playbook --syntax-check -i localhost, playbooks/site.yml` 通过；未装记「未验证」）

## 5. 验收与留痕

- [ ] 目标主机执行验证（验证：测试机执行 `bash start.sh` 后服务状态符合预期；无测试机记「未验证」）
- [ ] 勾选实际完成的任务，填写 `03-verify.md`（验证：三份文档齐全；没跑过的命令写「未验证」，不写成通过）
