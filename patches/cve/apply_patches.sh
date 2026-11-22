#!/bin/bash

SCRIPT_NAME="apply_patches.sh"
SCRIPT_VERSION="1.0.0"
SCRIPT_DESCRIPTION="自动获取内核版本号，查找对应内核版本补丁目录并应用所有补丁文件"

PATCH_DIR=""
# 设置错误处理
set -euo pipefail

# 初始化调试模式
DEBUG=${DEBUG:-0}

LOGI() {
	if [ "$DEBUG" = "1" ]; then
		echo "$@"
	fi
}

# 显示帮助信息
show_help() {
	echo "使用方法: $SCRIPT_NAME [选项]"
	echo
	echo "功能描述: $SCRIPT_DESCRIPTION"
	echo
	echo "选项:"
	echo "  -h, --help	 显示此帮助信息"
	echo "  -v, --version  显示脚本版本信息"
	echo "  -d, --debug	启用调试模式"
	echo
	echo "使用示例:"
	echo "  1. 基本使用:"
	echo "	 $SCRIPT_NAME"
	echo "  2. 显示帮助信息:"
	echo "	 $SCRIPT_NAME --help"
	echo "  3. 显示版本信息:"
	echo "	 $SCRIPT_NAME --version"
	echo "  4. 启用调试模式:"
	echo "	 $SCRIPT_NAME --debug"
	echo
	echo "脚本功能:"
	echo "  1. 自动获取内核版本号"
	echo "  2. 查找对应版本的补丁目录"
	echo "  3. 按顺序应用所有补丁文件"
	echo "  4. 提供详细的执行日志"
}

# 显示版本信息
show_version() {
	echo "$SCRIPT_NAME 版本: $SCRIPT_VERSION"
	echo "描述: $SCRIPT_DESCRIPTION"
}

# 获取内核版本号
get_kernel_version() {
	local makefile_path="$1"

	if [ ! -f "$makefile_path" ]; then
		echo "错误: 未找到 Makefile 文件: $makefile_path" >&2
		exit 1
	fi

	# 从 Makefile 中提取版本号 (只解析 VERSION, PATCHLEVEL, SUBLEVEL)
	local version=$(awk -F' = ' '/^VERSION =/{print $2}' "$makefile_path")
	local patchlevel=$(awk -F' = ' '/^PATCHLEVEL =/{print $2}' "$makefile_path")
	local sublevel=$(awk -F' = ' '/^SUBLEVEL =/{print $2}' "$makefile_path")

	# 验证版本号
	if [ -z "$version" ] || [ -z "$patchlevel" ]; then
		echo "错误: 无法从 Makefile 获取内核版本号" >&2
		exit 1
	fi

	# 构建完整版本号
	local full_version="${version}.${patchlevel}"
	if [ -n "$sublevel" ]; then
		full_version="${full_version}.${sublevel}"
	fi

	echo "$full_version"
}

# 查找补丁目录
find_patch_dir() {
	local base_dir="$1"
	local kernel_version="$2"

	PATCH_DIR="$base_dir/$kernel_version/patch"

	if [ -d "$PATCH_DIR" ]; then
		LOGI "$PATCH_DIR"
		return 0
	fi

	echo "错误: 未找到补丁目录" >&2
	return 1
}

# 应用补丁函数
apply_patches() {
	local kernel_dir="$1"
	local patch_dir="$2"

	LOGI "进入内核目录: $kernel_dir"
	cd "$kernel_dir" || {
		echo "错误: 无法进入目录 $kernel_dir" >&2
		exit 1
	}

	LOGI "开始应用补丁..."

	# 检查补丁目录是否存在
	if [ ! -d "$patch_dir" ]; then
		echo "错误: 补丁目录不存在: $patch_dir" >&2
		exit 1
	fi

	# 获取补丁目录的绝对路径
	local abs_patch_dir
	abs_patch_dir=$(cd "$patch_dir" && pwd)
	LOGI "补丁目录绝对路径: $abs_patch_dir"

	LOGI "查找补丁文件..."

	# 获取补丁文件列表
	local patch_files=()
	while IFS= read -r -d $'\0' file; do
		patch_files+=("$file")
	done < <(find "$abs_patch_dir" -type f \( -name "*.patch" -o -name "*.diff" \) -print0 2>/dev/null | sort -z -V)

	# 检查是否找到补丁文件
	if [ ${#patch_files[@]} -eq 0 ]; then
		echo "警告: 未找到任何补丁文件 (*.patch 或 *.diff)" >&2
		return 0
	fi

	local patch_count=${#patch_files[@]}
	LOGI "找到 $patch_count 个补丁文件"


	LOGI "补丁文件列表:"
	for patch_file in "${patch_files[@]}"; do
		LOGI " $(basename "$patch_file")"
	done

	# 应用所有补丁
	local success_count=0
	local fail_count=0
	local current_count=0

	LOGI "开始应用补丁循环..."

	# 使用 for-in 循环处理每个补丁文件
	for patch_file in "${patch_files[@]}"; do
		current_count=$((current_count + 1))

		patch_name=$(basename "$patch_file")
		LOGI "应用补丁 [$current_count/$patch_count]: $patch_name"

		# 确保文件存在
		if [ ! -f "$patch_file" ]; then
			echo " 错误: 补丁文件不存在: $patch_file" >&2
			fail_count=$((fail_count + 1))
			continue
		fi

		# 在 Makefile 同级目录执行 git apply
		if git apply --check "$patch_file" &>/dev/null; then
			if git apply "$patch_file"; then
				LOGI " 成功应用补丁"
				success_count=$((success_count + 1))
			else
				echo " 错误: 应用补丁失败" >&2
				fail_count=$((fail_count + 1))
			fi
		else
			echo " 警告: 补丁检查失败, 跳过应用" >&2
			fail_count=$((fail_count + 1))
		fi
	done

	echo "补丁应用完成"
	echo "成功: $success_count, 失败: $fail_count"

	if [ "$fail_count" -gt 0 ]; then
		echo "警告: 部分补丁应用失败" >&2
		return 1
	fi

	return 0
}

# 主函数
main() {
	# 处理命令行参数
	while [[ $# -gt 0 ]]; do
		case "$1" in
			-h|--help)
				show_help
				exit 0
				;;
			-v|--version)
				show_version
				exit 0
				;;
			-d|--debug)
				DEBUG="1"
				shift
				;;
			*)
				echo "错误: 未知选项: $1" >&2
				show_help
				exit 1
				;;
		esac
	done

	# 获取当前脚本目录
	local script_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

	# 内核Makefile路径 (相对脚本位置)
	local makefile_path="$script_dir/../../Makefile"

	if [ ! -f "$makefile_path" ]; then
		# 尝试其他路径
		makefile_path="$script_dir/../Makefile"
		if [ ! -f "$makefile_path" ]; then
			echo "错误: 无法找到 Makefile 文件" >&2
			exit 1
		fi
	fi

	# 内核源码目录 (Makefile所在目录)
	local kernel_dir=$(dirname "$makefile_path")

	# 获取内核版本
	LOGI "获取内核版本..."

	local kernel_version=$(get_kernel_version "$makefile_path")
	LOGI "检测到内核版本: $kernel_version"

	# 查找补丁目录
	LOGI "查找补丁目录..."

	find_patch_dir "$script_dir" "$kernel_version"
	LOGI "找到补丁目录: $PATCH_DIR"

	# 应用补丁 (在 Makefile 同级目录执行)
	apply_patches "$kernel_dir" "$PATCH_DIR"

	LOGI "所有操作完成"
}

# 执行主函数
main "$@"

