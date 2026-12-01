# LinuxKernelBuilder 平台调度

从锁定的生产者取得用户空间，将同一份归档送往 Docker、WSL 和自定义内核 QEMU 验收。catalog.json 收录平台的 22 个代码仓库。

## 运行与输入

在 Actions 运行 Platform delivery。PR 默认使用 openKylin v1.2.0 minimal amd64，检查打包和启动链。手动运行可指定已成功的 linux-lfs-builder Actions run ID；调度器核对仓库、工作流、生产提交和结论，下载本次 lfs-amd64 工件并校验 SHA-256。也可在 acceptance.json 中锁定 LFS run，供开发分支验收。

每个消费端检出固定提交。Linux 作业实际导入 Docker、构建 ext4 并用已签名的 XXTX 内核启动指定用户空间。Windows 作业将同一 tar 导入 WSL2 并执行 /bin/sh。系统版本、内核签名检查与 guest 串口记录收入 evidence。构建失败时可用 GitHub 的 Re-run failed jobs，从仍有效的上游工件恢复。

手动选择 Build LFS 或 Build openKylin 可调用生产仓库的 reusable workflow。PR 可先独立测试生产者，再登记新的不可变提交和 run。常规 CI 使用标准 GitHub 托管运行器，无第三方云控制面。

## 分发

推送 platform-v* 标签时，工作流要求成功的 LFS 生产运行和完整 Windows 验收，并生成 GitHub 构建来源证明和 draft Release。正式发布前需核对再分发文件对应的上游许可证、对应源码与构建说明。工件有保留期限，历史运行成功和当前仍可下载是两个独立状态。

boot-and-docker 工件提供压缩 ext4、配套内核与 initrd 和 docker save 归档，可用 zstd 恢复。Windows 导入成功后，平台使用 GitHub OIDC 为测试过的五个文件签署来源证明，并逐个运行 gh attestation verify。标签草稿发行仅收录用户空间及配套 94 份源文件、书籍和构建指令。

Build upstream userspace 支持 lfs、openkylin 和 kernel。前两者通过同一次运行内的工件自动进入分发、WSL 和签名作业。kernel 复用既有原生编译、源码验签和启动检查。Component checks 可独立选择 16 个实验或构建组件并调用对应固定版本的工作流。

LFS 分发作业还会在刚生成的 LFS 容器中断网编译并运行 BLFS libuv 1.51.0。源码预取后按同一条 SHA-256 锁定，测试输出收入 delivery-evidence。
