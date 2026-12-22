# 华为擎云 W510 硬件信息（RHEL 8.10 / aarch64）

本文件基于 `lshw-B.02.19.2` 采集结果整理为标准 Markdown 格式（内核：`5.15.217-1.el8.aarch64`）。文中的主机名、序列号（SN）、UUID、WWID、MAC 地址及 IP 地址等敏感信息已做脱敏处理。

## 系统概览

| 项目 | 值 |
| --- | --- |
| 主机名 | `aarch64.******.com` |
| 设备类型 | Desktop Computer (`desktop`) |
| 厂商 | HUAWEI |
| 型号 | HUAWEIPGU-WBY0 (C233) |
| 版本 | D1060 |
| 系统序列号 | `FBM4C2022400****` |
| 架构位宽 | 64 bits |
| 系统 UUID | `20200307-****-0ade-ac65-34b20ade****` |
| 特性 | `smbios-3.2.0`、`dmi-3.2.0`、`smp`、`tagged_addr_disabled` |

### 主板（Motherboard）

| 项目 | 值 |
| --- | --- |
| 型号 | HUAWEIPGU-WBY0-PCB |
| 厂商 | HUAWEI |
| 版本 | D1060 |
| 序列号 | `4C7XXC202E90****` |

### 固件 / BIOS

| 项目 | 值 |
| --- | --- |
| 厂商 | Byosoft |
| 版本 | 1.11 |
| 日期 | 02/07/2020 |
| 容量 | 128KiB |
| 特性 | `pci`、`pnp`、`upgrade`、`cdboot`、`bootselect`、`edd`、`acpi`、`biosbootspecification`、`uefi` |

## 处理器与缓存

### CPU

| 项目 | 值 |
| --- | --- |
| 厂商 | HISILICON |
| 型号 | HUAWEI Kunpeng920 3211K |
| 插槽 / 总线 | `CPU0` (`cpu@0`) |
| 频率 / 外频 | 2600MHz（最大 2600MHz）/ 100MHz |
| 核心 / 线程 | 24 cores（24 enabled）/ 24 threads |
| 特性 | `lm`（64-bit capable） |

### 缓存

| ID | 描述 | 插槽 | 容量 | 特性 | 级别 |
| --- | --- | --- | --- | --- | --- |
| `cache:0` | L1 cache | L1 Instruction Cache | 1536KiB | `synchronous`、`internal`、`write-back`、`instruction` | 1 |
| `cache:1` | L1 cache | L1 Data Cache | 1536KiB | `synchronous`、`internal`、`write-back`、`data` | 1 |
| `cache:2` | L2 cache | L2 Cache | 12MiB | `synchronous`、`internal`、`varies`、`unified` | 2 |
| `cache:3` | L3 cache | L3 Cache | 24MiB | `synchronous`、`internal`、`varies`、`unified` | 3 |

## 内存配置

总容量：**64GiB**（System board / motherboard）。

| ID | 插槽 | 型号 | 厂商 | 容量 | 规格 | 位宽 | 序列号 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `bank:0` | `SODIMM_B` | HMAA4GS6AJR8N-NH | Hynix | 32GiB | DIMM DDR4 Synchronous 3200 MHz (0.3 ns) | 64 bits | `324D****` |
| `bank:1` | `SODIMM_A` | HMAA4GS6AJR8N-NH | Hynix | 32GiB | DIMM DDR4 Synchronous 3200 MHz (0.3 ns) | 64 bits | `324D****` |

## 存储设备与分区

### NVMe 0：Samsung（系统盘）

| 项目 | 值 |
| --- | --- |
| 型号 | SAMSUNG MZVLW256HEHP-00000 |
| 厂商 | Samsung Electronics Co Ltd |
| 总线 / 设备 | `pci@0000:02:00.0` / `/dev/nvme0`（磁盘 `/dev/nvme0n1`、`/dev/ng0n1`） |
| 固件版本 | CXB7401Q |
| 序列号 | `S33VNX0J33****` |
| 驱动 / 状态 | `nvme` / `live` |
| NQN | `nqn.2014.08.org.nvmexpress:144d144dS33VNX0J33**** SAMSUNG MZVLW256HEHP-00000` |
| 容量 | 238GiB (256GB) |
| 分区表 | `gpt-1.00` (`partitioned:gpt`) |
| 磁盘 GUID | `03d916dc-****-478d-90bc-808a9083****` |
| WWID | `eui.002538b371b4****` |
| 扇区大小 | 512 / 512 |
| 资源 | IRQ: `29`；Memory: `e0e00000-e0e03fff` |

| 分区 | 挂载点 | 类型 | 容量 | 文件系统 | 序列号 | 状态 |
| --- | --- | --- | --- | --- | --- | --- |
| `/dev/nvme0n1p1` | `/boot/efi` | Windows FAT volume（EFI System Partition） | 598MiB / 599MiB | `vfat` (FAT32) | `f308-****` | mounted |
| `/dev/nvme0n1p2` | `/boot` | EFI partition | 1023MiB | `xfs` | `f4fc4f37-****-432c-b0cc-b73dce3e****` | mounted |
| `/dev/nvme0n1p3` | — | LVM Physical Volume | 236GiB | `lvm2` | `ScnDgC-****-wGVc-Px0C-9HAH-MQkY-Sz****` | — |

### NVMe 1：KIOXIA（数据盘）

| 项目 | 值 |
| --- | --- |
| 型号 | KBG50ZNV512G KIOXIA |
| 厂商 | KIOXIA Corporation |
| 总线 / 设备 | `pci@0000:03:00.0` / `/dev/nvme1`（磁盘 `/dev/nvme1n1`、`/dev/ng1n1`） |
| 固件版本 | ANXA0103 |
| 序列号 | `32MPH1HC****` |
| 驱动 / 状态 | `nvme` / `live` |
| NQN | `nqn.2019-10.com.kioxia:KBG50ZNV512G KIOXIA:32MPH1HC****` |
| 容量 | 476GiB (512GB) |
| 分区表 | `partitioned:dos` |
| 磁盘签名 | `807d****` |
| WWID | `eui.00000000000000008ce38e04039c****` |
| 扇区大小 | 512 / 512 |
| 资源 | IRQ: `29`；Memory: `e1000000-e1003fff` |

| 分区 | 挂载点 | 类型 | 容量 | 文件系统 | 状态 |
| --- | --- | --- | --- | --- | --- |
| `/dev/nvme1n1p1` | `/vmimages` | Primary partition | 476GiB | `xfs` | mounted |

### 光驱

| 项目 | 值 |
| --- | --- |
| 描述 | DVD writer |
| 型号 | DVD A DU8AESH |
| 厂商 | Slimtype |
| 总线 / 设备 | `scsi@2:0.0.0` / `/dev/cdrom`、`/dev/sr0` |
| 版本 | 6C2M |
| 特性 | `removable`、`audio`、`cd-r`、`cd-rw`、`dvd`、`dvd-r` |
| 状态 | `nodisc`（`ansiversion=5`） |

## 显卡与音频

| 设备 | 厂商 / 型号 | 总线 / 逻辑名 | 驱动 | 关键信息 |
| --- | --- | --- | --- | --- |
| VGA compatible controller | Advanced Micro Devices, Inc. [AMD/ATI] Oland [Radeon HD 8570 / R5 430 OEM / R7 240/340 / Radeon 520 OEM] (rev 87) | `pci@0000:01:00.0` | `radeon` | 64 bits，IRQ: `288`，Memory: `80000000000-8000fffffff` / `e0c00000-e0c3ffff` |
| Audio device (HDMI) | Advanced Micro Devices, Inc. [AMD/ATI] Oland/Hainan/Cape Verde/Pitcairn HDMI Audio [Radeon HD 7000 Series] | `pci@0000:01:00.1` / `card0`、`/dev/snd/controlC0`、`/dev/snd/hwC0D0`、`/dev/snd/pcmC0D3p` | `snd_hda_intel` | IRQ: `321`，Memory: `e0c60000-e0c63fff`；输入设备 `HDA ATI HDMI HDMI/DP,pcm=3`（`/dev/input/event2`） |
| USB Audio device | Generic USB Audio (v0.18) | `usb@1:1` / `card1`、`/dev/snd/controlC1`、`/dev/snd/pcmC1D0c~D2c` | `usbhid` | 480Mbit/s，100mA；输入设备 `input1`（`/dev/input/event1`） |

## 网络接口

| 接口 | 厂商 / 型号 | 总线 | 驱动 / 固件 | MAC（脱敏） | 速率 / 链路 | 备注 |
| --- | --- | --- | --- | --- | --- | --- |
| `enp8s0f0` | Broadcom NetXtreme BCM5718 Gigabit Ethernet PCIe (rev 10) | `pci@0000:08:00.0` | `tg3` / `5718-v1.55` | `8c:df:9d:98:**:**` | 1Gbit/s / `link=no` | IRQ: `29`，双绞线自适应 |
| `enp8s0f1` | Broadcom NetXtreme BCM5718 Gigabit Ethernet PCIe (rev 10) | `pci@0000:08:00.1` | `tg3` / `5718-v1.55` | `8c:df:9d:98:**:**` | 1Gbit/s / `link=no` | IRQ: `99`，双绞线自适应 |
| `enp125s0f0` | Huawei HNS GE/10GE/25GE RDMA Network Controller (rev 21) | `pci@0000:7d:00.0` | `hns3` / `1.8.15.0` | `00:02:79:5a:**:**` | 1Gbit/s full / `link=yes` | IP: `192.168.**.**` |
| *unclaimed* | Huawei Technologies Co., Ltd. Network controller (rev 02) | `pci@0000:04:00.0` | 未绑定 | — | — | Memory: `e0000000-e07fffff` / `e0800000-e0803fff` |

## 存储控制器、加速器与 USB

### 板载控制器与加速器

| 类型 | 型号（Huawei / HiSilicon） | 总线 | 驱动 | 资源 |
| --- | --- | --- | --- | --- |
| SAS 3.0 HBA | HiSilicon SAS 3.0 HBA (rev 21) | `pci@0000:74:02.0` | `hisi_sas_v3_hw` | IRQ: `256`，Memory: `a2000000-a2007fff` |
| SATA controller | HiSilicon AHCI HBA (rev 21)（`scsi2`） | `pci@0000:74:03.0` | `ahci` | IRQ: `254`，Memory: `a2010000-a2010fff` |
| SAS 3.0 HBA | HiSilicon SAS 3.0 HBA (rev 21) | `pci@0000:74:04.0` | `hisi_sas_v3_hw` | IRQ: `289`，Memory: `a2008000-a200ffff` |
| 加密引擎 (*unclaimed*) | HiSilicon SEC Engine (rev 21) | `pci@0000:76:00.0` | 未绑定 | Memory: `141000000-1413fffff` / `141400000-1417effff` |
| RAID 控制器 (*unclaimed*) | HiSilicon RDE Engine (rev 21) | `pci@0000:78:01.0` | 未绑定 | Memory: `208000000-2083fffff` |
| 嵌入式 DMA | HiSilicon Embedded DMA Engine (rev 21) | `pci@0000:7b:00.0` | `hisi_dma` | IRQ: `58`，Memory: `148800000-148803fff` |

### USB 控制器与下挂设备

| 控制器 | 总线 | 驱动 | IRQ | 下挂设备与速率 |
| --- | --- | --- | --- | --- |
| Renesas uPD720202 USB 3.0 (rev 02) | `pci@0000:05:00.0` | `xhci_hcd` | `29` | `usb3`（480Mbit/s）：`4-Port USB 2.1 Hub`、`Goodix Fingerprint Device`（*unclaimed*，12Mbit/s，100mA）<br>`usb4`（5000Mbit/s）：`4-Port USB 3.1 Hub` |
| HiSilicon USB 1.1 (rev 21) | `pci@0000:7a:00.0` | `ohci-pci` | `40` | `usb2`（OHCI，2 slots，12Mbit/s） |
| HiSilicon USB 2.0 2-port (rev 21) | `pci@0000:7a:01.0` | `ehci-pci` | `39` | `usb1`（EHCI，2 slots，480Mbit/s）：`Generic USB Audio` |
| HiSilicon USB 3.0 (rev 21) | `pci@0000:7a:02.0` | `xhci_hcd` | `49` | `usb5`（480Mbit/s）：`4-Port USB 2.1 Hub`<br>`usb6`（5000Mbit/s）：`4-Port USB 3.1 Hub` |

## PCIe 根端口与桥接设备

以下设备均由 `Huawei Technologies Co., Ltd.` 提供，使用 `pcieport` 驱动：

| ID | 产品 | 总线 | 版本 | IRQ |
| --- | --- | --- | --- | --- |
| `pci:0` | HiSilicon PCIe Root Port with Gen4 | `pci@0000:00:00.0` | 21 | 30 |
| `pci:1` | HiSilicon PCIe Root Port with Gen4 | `pci@0000:00:08.0` | 21 | 31 |
| `pci:2` | HiSilicon PCIe Root Port with Gen4 | `pci@0000:00:0a.0` | 21 | 32 |
| `pci:3` | HiSilicon PCIe Root Port with Gen4 | `pci@0000:00:0c.0` | 21 | 33 |
| `pci:4` | HiSilicon PCIe Root Port with Gen4 | `pci@0000:00:0d.0` | 21 | 34 |
| `pci:5` | HiSilicon PCIe Root Port with Gen4 | `pci@0000:00:0e.0` | 21 | 35 |
| `pci:6` | HiSilicon PCIe Root Port with Gen4 | `pci@0000:00:0f.0` | 21 | 36 |
| `pci:7` | HiSilicon PCIe Root Port with Gen4 | `pci@0000:00:12.0` | 21 | 37 |
| `pci:8` | HiSilicon PCI-PCI Bridge | `pci@0000:74:00.0` | 20 | 0 |
| `pci:9` | HiSilicon PCI-PCI Bridge | `pci@0000:74:01.0` | 20 | 0 |
| `pci:10` | HiSilicon PCI-PCI Bridge | `pci@0000:78:00.0` | 20 | 0 |
| `pci:11` | HiSilicon PCI-PCI Bridge | `pci@0000:7c:00.0` | 20 | 0 |

## 其他设备

| ID | 描述 / 型号 | 逻辑名 | 驱动 / 特性 |
| --- | --- | --- | --- |
| `pnp00:00` | PnP device PNP0501 | — | `serial` (`pnp`) |
| `input` | Power Button | `input0` / `/dev/input/event0` | `platform` |
