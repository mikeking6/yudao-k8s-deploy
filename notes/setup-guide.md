
# 环境搭建与部署记录（）

## 1. 环境准备
- OS：Ubuntu 22.04
- Docker：24+
- Kubernetes：1.29+（或 K3s / Kind 用于本地实验）
- Harbor：2.x（可选）
- Zabbix Server（可选）

## 2. 构建镜像
- 后端基于 Java Spring Boot：多阶段构建，JRE 运行镜像；
- 前端基于 Node：构建产物放入 Nginx；

## 3. 推送 Harbor
- 创建项目 `yudao`；
- 登录 `docker login harbor..com`；
- push 镜像并标记版本。

## 4. K8s 部署
- 创建命名空间：`kubectl create ns yudao`；
- 创建 Secret、PVC：`kubectl apply -f k8s/`；
- 应用 Deployment 与 Service。

## 5. 监控与告警
- 安装 Zabbix Agent；
- 在 Zabbix Server 上添加主机、配置触发器与动作；
- 告警脚本见 `monitor/alert-mail.sh`。
