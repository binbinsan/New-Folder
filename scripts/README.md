# 脚本使用说明

## 📜 脚本列表

### 1. optimize_ubuntu_vm.sh - 虚拟机优化脚本

Ubuntu 22.04 VMware 虚拟机全面优化脚本(14步优化)。

**使用方法:**
```bash
sudo bash optimize_ubuntu_vm.sh
```

**优化后重启:**
```bash
sudo reboot
```

**详细说明:** 查看 [../docs/vmware_optimization_guide.md](../docs/vmware_optimization_guide.md)

---

### 2. mount_shared_folder.sh - 共享文件夹挂载脚本

自动挂载 VMware 共享文件夹到系统,并可选择创建桌面快捷方式。

**使用方法:**
```bash
sudo bash mount_shared_folder.sh
```

**功能:**
- ✅ 自动检测 VMware Tools 和共享文件夹
- ✅ 挂载共享文件夹到 `/mnt/hgfs`
- ✅ 可选:在桌面创建快捷方式
- ✅ 可选:配置开机自动挂载

**前置要求:**
1. 已安装 VMware Tools:
   ```bash
   sudo apt install open-vm-tools open-vm-tools-desktop
   ```

2. 在 VMware 中配置共享文件夹:
   - 虚拟机 → 设置 → 选项 → 共享文件夹
   - 添加共享文件夹(例如:Desktop、Documents等)

**手动挂载命令:**
```bash
# 创建挂载点
sudo mkdir -p /mnt/hgfs

# 挂载
sudo /usr/bin/vmhgfs-fuse .host:/ /mnt/hgfs -o subtype=vmhgfs-fuse,allow_other

# 查看共享文件夹
ls -lh /mnt/hgfs/
```

**手动卸载:**
```bash
sudo umount /mnt/hgfs
```

**配置自动挂载:**

编辑 `/etc/fstab`,添加以下行:
```
.host:/ /mnt/hgfs fuse.vmhgfs-fuse allow_other,defaults 0 0
```

---

## 🔧 常见问题

### Q1: 提示"VMware Tools 未安装"
**解决方法:**
```bash
sudo apt update
sudo apt install open-vm-tools open-vm-tools-desktop
```

### Q2: 提示"未检测到共享文件夹"
**解决方法:**
1. 在 VMware 中配置共享文件夹
2. 确保虚拟机已开启共享文件夹功能
3. 重启虚拟机

### Q3: 挂载后无法访问
**解决方法:**
```bash
# 检查挂载状态
mount | grep hgfs

# 检查权限
ls -ld /mnt/hgfs

# 重新挂载
sudo umount /mnt/hgfs
sudo bash mount_shared_folder.sh
```

### Q4: 桌面快捷方式无法打开
**解决方法:**
```bash
# 检查符号链接
ls -lh ~/桌面/共享文件夹

# 重新创建
ln -s /mnt/hgfs ~/桌面/共享文件夹
```

---

## 💡 使用技巧

### 快速访问共享文件夹
```bash
# 方法1: 使用挂载点
cd /mnt/hgfs

# 方法2: 使用桌面快捷方式
cd ~/桌面/共享文件夹

# 方法3: 创建别名(添加到 ~/.bashrc)
echo "alias shared='cd /mnt/hgfs'" >> ~/.bashrc
source ~/.bashrc
```

### 复制文件到共享文件夹
```bash
# 复制单个文件
cp file.txt /mnt/hgfs/

# 复制整个目录
cp -r folder/ /mnt/hgfs/

# 使用 rsync 同步
rsync -av --progress folder/ /mnt/hgfs/folder/
```

---

## 📝 注意事项

1. **权限问题**: 挂载脚本需要 sudo 权限
2. **自动挂载**: 配置 /etc/fstab 后,开机自动挂载
3. **性能**: 共享文件夹适合小文件传输,大文件建议使用其他方式
4. **兼容性**: 仅适用于 VMware 虚拟机

---

**祝使用愉快!** 🎉

