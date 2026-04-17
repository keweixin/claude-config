#!/bin/bash
#
# 项目初始化脚本
# 用法: init-project.sh [--template <template-name>] [--name <project-name>]
#

set -e

TEMPLATES_DIR="$HOME/.claude/project-templates"
SCRIPTS_DIR="$HOME/.claude/scripts"

# 颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 可用模板列表
TEMPLATES=(
    "default"
    "nextjs-supabase"
    "go-microservice"
    "django-drf"
    "rust-axum"
    "python-fastapi"
)

# 帮助信息
show_help() {
    cat << EOF
${BLUE}项目初始化脚本${NC}

用法: $0 [选项]

选项:
    --template, -t <name>    选择模板 (可选，默认交互式选择)
    --name, -n <name>         项目名称 (可选)
    --list, -l                列出可用模板
    --help, -h                显示帮助信息

可用模板:
$(printf "    %s\n" "${TEMPLATES[@]}")

示例:
    $0 --template go-microservice --name my-service
    $0 --list
EOF
}

# 列出模板
list_templates() {
    echo -e "${BLUE}可用模板:${NC}\n"
    for t in "${TEMPLATES[@]}"; do
        template_file="$TEMPLATES_DIR/template-$t.md"
        if [ -f "$template_file" ]; then
            # 提取模板描述 (第一行 # 之后的内容)
            description=$(head -n 1 "$template_file" | sed 's/^# //')
            printf "    ${GREEN}%-20s${NC} %s\n" "$t" "$description"
        fi
    done
    echo ""
}

# 交互式选择模板
select_template() {
    echo -e "${BLUE}选择模板:${NC}\n"
    for i in "${!TEMPLATES[@]}"; do
        printf "    ${YELLOW}%d)${NC} %s\n" $((i+1)) "${TEMPLATES[$i]}"
    done
    echo ""

    while true; do
        read -p "请选择 (1-${#TEMPLATES[@]}): " choice
        if [[ "$choice" =~ ^[0-9]+$ ]] && \
           [ "$choice" -ge 1 ] && \
           [ "$choice" -le ${#TEMPLATES[@]} ]; then
            SELECTED_TEMPLATE="${TEMPLATES[$((choice-1))]}"
            break
        fi
        echo -e "${RED}无效选择，请重试${NC}"
    done
}

# 交互式输入项目名称
input_project_name() {
    read -p "请输入项目名称: " PROJECT_NAME
    PROJECT_NAME=$(echo "$PROJECT_NAME" | tr ' ' '-' | tr '[:upper:]' '[:lower:]')
}

# 替换模板变量
replace_variables() {
    local template_file="$1"
    local output_file="$2"

    # 复制模板
    cp "$template_file" "$output_file"

    # 替换变量
    sed -i "s/{{PROJECT_NAME}}/$PROJECT_NAME/g" "$output_file"

    # 根据模板类型进行特定替换
    case "$SELECTED_TEMPLATE" in
        go-microservice)
            SERVICE_NAME=$(echo "$PROJECT_NAME" | sed 's/-/_/g')
            sed -i "s/{{SERVICE_NAME}}/$SERVICE_NAME/g" "$output_file"
            ;;
        django-drf)
            APP_NAME=$(echo "$PROJECT_NAME" | sed 's/-/_/g')
            sed -i "s/{{APP_NAME}}/$APP_NAME/g" "$output_file"
            ;;
    esac

    # 移除未替换的变量占位符警告 (可选)
    if grep -q '{{' "$output_file"; then
        echo -e "${YELLOW}警告: 以下变量未替换:${NC}"
        grep -o '{{[^}]*}}' "$output_file" | sort -u
        echo ""
    fi
}

# 主函数
main() {
    SELECTED_TEMPLATE=""
    PROJECT_NAME=""

    # 解析参数
    while [[ $# -gt 0 ]]; do
        case $1 in
            --template|-t)
                SELECTED_TEMPLATE="$2"
                shift 2
                ;;
            --name|-n)
                PROJECT_NAME="$2"
                shift 2
                ;;
            --list|-l)
                list_templates
                exit 0
                ;;
            --help|-h)
                show_help
                exit 0
                ;;
            *)
                echo -e "${RED}未知选项: $1${NC}"
                show_help
                exit 1
                ;;
        esac
    done

    # 验证模板目录
    if [ ! -d "$TEMPLATES_DIR" ]; then
        echo -e "${RED}错误: 模板目录不存在: $TEMPLATES_DIR${NC}"
        exit 1
    fi

    # 选择模板
    if [ -z "$SELECTED_TEMPLATE" ]; then
        select_template
    else
        # 验证模板存在
        if [[ ! " ${TEMPLATES[@]} " =~ " ${SELECTED_TEMPLATE} " ]]; then
            echo -e "${RED}错误: 未知模板: $SELECTED_TEMPLATE${NC}"
            echo "使用 --list 查看可用模板"
            exit 1
        fi
    fi

    # 输入项目名称
    if [ -z "$PROJECT_NAME" ]; then
        input_project_name
    fi

    # 检查项目目录
    if [ -d "$PROJECT_NAME" ]; then
        echo -e "${YELLOW}警告: 目录已存在: $PROJECT_NAME${NC}"
        read -p "是否继续? (y/N): " confirm
        if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
            echo "取消初始化"
            exit 0
        fi
    else
        mkdir -p "$PROJECT_NAME"
    fi

    # 复制模板
    TEMPLATE_FILE="$TEMPLATES_DIR/template-$SELECTED_TEMPLATE.md"
    OUTPUT_FILE="$PROJECT_NAME/CLAUDE.md"

    if [ ! -f "$TEMPLATE_FILE" ]; then
        echo -e "${RED}错误: 模板文件不存在: $TEMPLATE_FILE${NC}"
        exit 1
    fi

    # 替换变量并复制
    replace_variables "$TEMPLATE_FILE" "$OUTPUT_FILE"

    echo ""
    echo -e "${GREEN}✓ 项目初始化完成!${NC}"
    echo -e "  模板: ${BLUE}$SELECTED_TEMPLATE${NC}"
    echo -e "  项目: ${BLUE}$PROJECT_NAME${NC}"
    echo -e "  文件: ${BLUE}$OUTPUT_FILE${NC}"
    echo ""
    echo -e "下一步:"
    echo -e "  1. cd $PROJECT_NAME"
    echo -e "  2. 编辑 CLAUDE.md 替换剩余占位符"
    echo -e "  3. 开始开发!"
    echo ""
}

# 运行
main "$@"
