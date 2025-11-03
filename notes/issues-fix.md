
# 问题与解决记录（）

## 1) 镜像过大
- 采用多阶段构建，减少构建依赖进入运行镜像；
- 选择更小的基础镜像（alpine / slim）。

## 2) K8s 拉取私有镜像失败（ImagePullBackOff）
- 创建 imagePullSecret：`kubectl create secret docker-registry ...`；
- 在 Pod 模板中引用 `imagePullSecrets`；
- 确认 Harbor 仓库权限、网络连通。

## 3) MySQL 初始化失败
- 检查 PVC 读写权限与存储类；
- 确认字符集与时区；
- 查看容器日志定位报错信息。

## 4) Zabbix 无法发送邮件
- 在服务器安装并配置 mailx/sendmail；
- 或替换为企业邮箱/API 发送方式；
- 确认触发器、动作、媒介类型配置无误。
