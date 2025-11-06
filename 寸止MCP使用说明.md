# 寸止 MCP 使用说明

## 📋 概述

**寸止** 是一个智能代码审查工具,作为 MCP (Model Context Protocol) 服务器运行,主要功能包括:

- 🛑 **智能拦截**: 防止 AI 对话提前终止
- 🧠 **记忆管理**: 按项目存储开发规范和偏好
- 🎨 **优雅交互**: Markdown 支持、多种输入方式
- ⚡ **即装即用**: 跨平台支持

## ✅ 安装状态

### 已完成的配置

1. ✅ **工具已解压**
   - 位置: `/home/binbin/桌面/New Folder/plugins/cunzhi-cli-v0.3.8-linux-x86_64 (1)`
   - 可执行文件:
     - `寸止` - MCP 服务器
     - `等一下` - 设置界面

2. ✅ **PATH 已配置**
   - 已添加到 `~/.bashrc`
   - 重启终端后生效

3. ✅ **MCP 配置已创建**
   - 配置文件: `.augment/mcp_config.json`

4. ✅ **快速启动脚本已创建**
   - 脚本: `启动寸止设置.sh`

## 🚀 使用方法

### 方法一: 使用快速启动脚本 (推荐)

```bash
cd "/home/binbin/桌面/New Folder"
bash 启动寸止设置.sh
```

### 方法二: 直接运行

```bash
# 启动设置界面
等一下

# 或者指定完整路径
"/home/binbin/桌面/New Folder/plugins/cunzhi-cli-v0.3.8-linux-x86_64 (1)/等一下"
```

### 方法三: 启动 MCP 服务器

```bash
# 启动 MCP 服务器
寸止

# 或者指定完整路径
"/home/binbin/桌面/New Folder/plugins/cunzhi-cli-v0.3.8-linux-x86_64 (1)/寸止"
```

## ⚙️ 配置步骤

### 1. 打开设置界面

运行 `等一下` 命令打开设置界面。

### 2. 配置功能

在设置界面中,您可以:
- 管理项目记忆
- 配置智能拦截选项
- 设置弹窗行为
- 生成提示词

### 3. 复制提示词

在"参考提示词"标签页:
1. 查看自动生成的提示词
2. 点击复制按钮
3. 将提示词添加到您的 AI 助手配置中

### 4. 集成到 Augment

寸止 MCP 已配置在 `.augment/mcp_config.json` 中,Augment 会自动加载。

## 📝 MCP 配置说明

配置文件位置: `.augment/mcp_config.json`

```json
{
  "mcpServers": {
    "寸止": {
      "command": "/home/binbin/桌面/New Folder/plugins/cunzhi-cli-v0.3.8-linux-x86_64 (1)/寸止"
    }
  }
}
```

## 🔧 故障排除

### 问题 1: 命令找不到

**症状**: 运行 `寸止` 或 `等一下` 提示命令不存在

**解决方法**:
```bash
# 重新加载 bashrc
source ~/.bashrc

# 或者使用完整路径
"/home/binbin/桌面/New Folder/plugins/cunzhi-cli-v0.3.8-linux-x86_64 (1)/等一下"
```

### 问题 2: MCP 服务器无法启动

**症状**: MCP 服务器启动失败

**解决方法**:
```bash
# 检查可执行权限
ls -l "/home/binbin/桌面/New Folder/plugins/cunzhi-cli-v0.3.8-linux-x86_64 (1)/寸止"

# 如果没有执行权限,添加权限
chmod +x "/home/binbin/桌面/New Folder/plugins/cunzhi-cli-v0.3.8-linux-x86_64 (1)/寸止"
chmod +x "/home/binbin/桌面/New Folder/plugins/cunzhi-cli-v0.3.8-linux-x86_64 (1)/等一下"
```

### 问题 3: 设置界面无法打开

**症状**: 运行 `等一下` 后没有反应

**解决方法**:
```bash
# 检查是否有图形界面
echo $DISPLAY

# 如果没有输出,说明没有图形界面,需要在图形环境中运行
# 或者使用 SSH X11 转发
```

## 📚 更多信息

- **GitHub 仓库**: https://github.com/imhuso/cunzhi
- **版本**: v0.3.8
- **平台**: Linux x86_64

## 💡 使用提示

1. **首次使用**: 建议先运行 `等一下` 打开设置界面,了解各项功能
2. **项目记忆**: 为每个项目配置独立的开发规范和偏好
3. **提示词定制**: 根据项目需求定制提示词,提升 AI 交互效果
4. **定期更新**: 关注 GitHub 仓库,获取最新版本和功能

## 🎯 下一步

1. 运行 `bash 启动寸止设置.sh` 打开设置界面
2. 配置项目记忆和偏好
3. 复制生成的提示词
4. 在 Augment 中使用寸止 MCP 功能

---

**注意**: 如果遇到任何问题,请参考故障排除部分或访问 GitHub 仓库获取帮助。

