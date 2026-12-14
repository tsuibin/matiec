# MatiEC 源码与 Loongnix/loongarch64 编译器

MatiEC 是 IEC 61131-3 到 C 的编译器（GPLv2+），是 Beremiz 工具链的核心组件。
本仓库存放适配 **Loongnix Server 23.3 / loongarch64** 的源码与本机编译的二进制。

- 上游项目：[beremiz/matiec](https://github.com/beremiz/matiec)（基于 tag v1.6.2）

## 文件

- `matiec-1.6.2.tar.gz` — 上游源码（tag v1.6.2，未改动）
- `matiec-1.6.2-loongarch64-bin.tar.gz` — loongarch64 编译产物：`iec2c`、`iec2iec` 及标准函数库
- `SHA256SUMS` — 校验和
- `scripts/build-matiec.sh` — 复现构建脚本

## 校验与使用

```bash
sha256sum -c SHA256SUMS
tar xzf matiec-1.6.2-loongarch64-bin.tar.gz
./bin/iec2c -v
# 编译 IEC 61131-3 程序
./bin/iec2c -I ./share/matiec/lib -T /tmp/gen myprogram.st
# 生成 POUS.c / POUS.h，再由 Beremiz 编成本地机器码
```

`iec2c` 验收：用示例 `.st` 编译成功生成 POUS.c/POUS.h。

## 从源码构建（Loongnix loongarch64）

见 `scripts/build-matiec.sh`。要点：

- 用 CMake 构建（autotools 路径因系统 Perl 缺 `File::Copy` 不可用）
- bison 需 `BISON_PKGDATADIR=<sysroot>/usr/share/bison` 与 `M4=<sysroot>/usr/bin/m4`
- 非 root：用 `dnf download` + `rpm2cpio` 搭 userspace 工具链，详见 `tsuibin/beremiz` 的构建报告

编译器为原生 LoongArch ELF。
