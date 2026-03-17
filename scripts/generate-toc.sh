#!/bin/bash
# 生成项目目录

set -e

echo "# 《GitHub-AI协作最佳实践指南》目录" > TOC.md
echo "" >> TOC.md
echo "## 项目信息" >> TOC.md
echo "- **版本**: 1.0.0" >> TOC.md
echo "- **创建时间**: 2026年3月17日" >> TOC.md
echo "- **许可证**: MIT" >> TOC.md
echo "- **状态**: 公开维护中" >> TOC.md
echo "" >> TOC.md

echo "## 核心章节" >> TOC.md

# 第一章
if [ -f "chapters/01-密钥安全与隐私保护.md" ]; then
    echo "### 第一章：密钥安全与隐私保护指南" >> TOC.md
    echo "- 密钥处理规范" >> TOC.md
    echo "- 个人信息匿名化" >> TOC.md
    echo "- 安全工具与脚本" >> TOC.md
    echo "- 安全检查清单" >> TOC.md
    echo "" >> TOC.md
    echo "**主要内容**:" >> TOC.md
    grep "^## " chapters/01-密钥安全与隐私保护.md | sed 's/## /- /' >> TOC.md
    echo "" >> TOC.md
fi

# 第二章
if [ -f "chapters/02-避坑指南-常见问题与解决方案.md" ]; then
    echo "### 第二章：避坑指南 - 常见问题与解决方案" >> TOC.md
    echo "- 基于真实失败经验总结" >> TOC.md
    echo "- 常见问题与解决方案" >> TOC.md
    echo "- 核心教训与建议" >> TOC.md

    echo "" >> TOC.md
    echo "**主要问题**:" >> TOC.md
    grep "^### " chapters/02-避坑指南-常见问题与解决方案.md | sed 's/### /- /' >> TOC.md
    echo "" >> TOC.md
fi

# 第三章
if [ -f "chapters/03-应对GitHub-Push-Protection指南.md" ]; then
    echo "### 第三章：应对GitHub Push Protection指南" >> TOC.md
    echo "- 问题现象与根本原因" >> TOC.md
    echo "- 解决方案对比" >> TOC.md
    echo "- 实用脚本与工具" >> TOC.md

    echo "" >> TOC.md
    echo "**解决方案**:" >> TOC.md
    echo "- 方案1: 网页授权 (最简单)" >> TOC.md
    echo "- 方案2: 清理历史提交 (较复杂)" >> TOC.md
    echo "- 方案3: 创建全新仓库 (最可靠)" >> TOC.md
    echo "- 方案4: 使用安全示例模式 (预防性)" >> TOC.md
    echo "" >> TOC.md
fi

echo "## 实用资源" >> TOC.md
echo "" >> TOC.md

# 模板文件
if [ -d "templates" ]; then
    echo "### 模板文件" >> TOC.md
    find templates -name "*.sh" -o -name "*.yml" -o -name "*.yaml" | \
        sed 's|^templates/|- templates/|' | sort >> TOC.md
    echo "" >> TOC.md
fi

# 脚本文件
if [ -d "scripts" ]; then
    echo "### 自动化脚本" >> TOC.md
    find scripts -name "*.sh" | \
        sed 's|^scripts/|- scripts/|' | sort >> TOC.md
    echo "" >> TOC.md
fi

echo "## 使用方式" >> TOC.md
echo "" >> TOC.md
echo "1. **阅读核心章节**：按顺序学习最佳实践" >> TOC.md
echo "2. **应用模板**：根据需要使用模板文件" >> TOC.md
echo "3. **运行检查**：使用安全检查脚本验证代码" >> TOC.md
echo "4. **持续改进**：根据经验不断完善实践" >> TOC.md
echo "" >> TOC.md

echo "## 贡献指南" >> TOC.md
echo "" >> TOC.md
echo "欢迎提交改进建议、问题反馈和新的实践经验。" >> TOC.md
echo "" >> TOC.md

echo "## 更新历史" >> TOC.md
echo "" >> TOC.md
echo "- 2026-03-17: 初始发布 v1.0.0" >> TOC.md
if [ -f "chapters/03-应对GitHub-Push-Protection指南.md" ]; then
    echo "- 2026-03-17: 新增第三章 - 应对Push Protection指南" >> TOC.md
fi

echo "" >> TOC.md
echo "---" >> TOC.md
echo "**最后更新**: $(date '+%Y-%m-%d %H:%M')" >> TOC.md
echo "**维护状态**: 活跃更新中" >> TOC.md
