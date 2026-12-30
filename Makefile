.PHONY: all run lint test verify generate clean

SHELL := /bin/bash

all: run

# 运行：校验配置、生成 inventory、执行 playbook
run:
	bash start.sh

# 静态 lint（工具存在时执行，缺失时给出安装命令）
lint:
	@if command -v shellcheck >/dev/null 2>&1; then \
		shellcheck start.sh config/*.sh core/*.sh || exit 1; \
	else \
		echo "shellcheck 未安装，跳过 shellcheck。安装：apt-get install shellcheck"; \
	fi
	@if command -v ansible-lint >/dev/null 2>&1; then \
		ansible-lint playbooks/site.yml || exit 1; \
	else \
		echo "ansible-lint 未安装，跳过 ansible-lint。安装：pip install ansible-lint"; \
	fi

# 语法检查：shell 脚本 + playbook（ansible 存在时）
test:
	@for f in start.sh config/*.sh core/*.sh; do bash -n "$$f" || exit 1; done
	@echo "shell 语法检查通过"
	@if command -v ansible-playbook >/dev/null 2>&1; then \
		ansible-playbook --syntax-check -i localhost, playbooks/site.yml || exit 1; \
	else \
		echo "ansible-playbook 未安装，跳过 playbook 语法检查。安装：apt-get install ansible"; \
	fi

# 验收：lint + 语法检查
verify: lint test

# inventory 由 start.sh 运行时生成，无需静态生成代码
generate:
	@echo "inventory 在 bash start.sh 执行时生成；无需静态生成代码。"

clean:
	rm -f /tmp/inventory.*
