# Ubuntu 22.04 VMware 虚拟机优化工具

一个专为 Ubuntu 22.04 VMware 虚拟机设计的自动化优化脚本,基于 2025 年最新最佳实践。

## 📦 项目结构

```
.
├── README.md                    # 项目说明
├── scripts/                     # 脚本目录
│   ├── optimize_ubuntu_vm.sh   # 虚拟机优化脚本
│   ├── mount_shared_folder.sh  # 共享文件夹挂载脚本
│   └── README.md               # 脚本使用说明
├── docs/                        # 文档目录
│   ├── vmware_optimization_guide.md  # 优化指南
│   └── 更新说明.md              # 更新日志
├── packages/                    # 软件包目录(不提交到Git)
│   ├── sogoupinyin_*.deb       # 搜狗拼音
│   ├── code_*.deb              # VS Code
│   ├── Clash.Verge_*.deb       # Clash Verge
│   └── ATM_*.deb               # ATM
└── plugins/                     # 插件目录(不提交到Git)
    └── augment.vscode-augment-*.vsix
```

## 🚀 快速开始

### 1. 运行虚拟机优化脚本
```bash
cd scripts/
sudo bash optimize_ubuntu_vm.sh
```

### 2. 挂载共享文件夹(可选)
```bash
cd scripts/
sudo bash mount_shared_folder.sh
```

### 3. 重启系统
```bash
sudo reboot
```

## ✨ 主要优化功能

### 系统性能优化
- ✅ Swappiness 优化(减少 swap 使用)
- ✅ 系统参数调优(I/O、缓存等)
- ✅ 禁用不必要的服务
- ✅ 优化启动项和 GRUB
- ✅ 内核模块优化

### VMware 专项优化
- ✅ 安装 open-vm-tools(官方工具)
- ✅ 改善虚拟机与宿主机集成
- ✅ 优化剪贴板和文件共享

### 内存和存储优化
- ✅ ZRAM 内存压缩(提升 20-30% 可用内存)
- ✅ SSD 优化(fstrim 定时任务)
- ✅ Preload 预加载

### 输入法优化
- ✅ 智能检测 fcitx
- ✅ 自动卸载冲突的 IBus
- ✅ 适配搜狗拼音

### 软件管理
- ✅ 清理系统垃圾
- ✅ 优化 Snap 包管理
- ✅ 安装必备工具(htop、iotop 等)

### 共享文件夹
- ✅ 自动挂载 VMware 共享文件夹
- ✅ 桌面快捷方式创建
- ✅ 开机自动挂载配置

## 📊 优化步骤(14步)

1. 优化 Swappiness 设置
2. 禁用不必要的服务
3. 清理系统
4. 优化系统参数
5. 优化启动项
6. 优化 GRUB 启动
7. 优化内核模块
8. 卸载不必要的软件
9. 优化输入法配置
10. 安装必备软件
11. 安装 Google Chrome
12. 安装 Preload
13. 启用 SSD 优化
14. 优化 Snap 包管理

## 🎯 预期性能提升

- ⚡ 启动速度提升 20-30%
- 💾 可用内存增加 20-30%
- 🖱️ 响应速度明显改善
- 📁 文件操作更流畅
- ⌨️ 输入法切换无冲突
- 🔄 虚拟机集成功能完善

## 🔍 验证优化效果

```bash
# 检查系统参数
sysctl vm.swappiness
sysctl vm.dirty_writeback_centisecs

# 检查 ZRAM 状态
cat /proc/swaps

# 检查 VMware 工具
dpkg -l | grep open-vm-tools

# 检查 fstrim 定时任务
systemctl status fstrim.timer

# 检查 fcitx 状态
dpkg -l | grep fcitx
```

## 💡 使用建议

### VMware 虚拟机推荐配置
- 内存: 6-8GB
- CPU: 4核
- 显存: 2GB
- 启用 3D 加速
- 使用 VMXNET3 网络适配器

### 搜狗拼音安装
确保已安装 fcitx 框架:
```bash
sudo apt install fcitx fcitx-pinyin fcitx-googlepinyin
sudo dpkg -i sogoupinyin_4.2.1.145_amd64.deb
sudo apt-get install -f
```

## ⚠️ 注意事项

- 脚本需要 root 权限运行
- 优化后需要重启系统才能完全生效
- ZRAM 需要重启后生效
- 如果使用 fcitx,脚本会自动卸载 IBus

## 📝 更新日志

查看 [更新说明.md](更新说明.md) 了解最新更新内容。

## 📄 许可证

本项目仅供个人学习和使用。

## 🤝 贡献

欢迎提出问题和改进建议!

---

**优化愉快!** 🎉

