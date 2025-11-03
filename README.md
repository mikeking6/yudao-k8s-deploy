# 芋道开源项目容器化与 Kubernetes 部署

本项目基于开源系统的实际部署与运维实践，完整展示了从 Docker 容器化、镜像管理、Kubernetes 部署到监控告警的全过程。  
目标是掌握容器技术、集群部署及生产环境运维的核心流程。

## 实践目标
- 使用 Docker 对前后端服务进行容器化，并优化镜像体积；
- 搭建 Harbor 私有镜像仓库，完成镜像推送与版本管理；
- 在 Kubernetes 中编写 Deployment、Service、PVC 等清单，实现服务自动化部署；
- 配置 MySQL 数据持久化，提高数据安全性；
- 使用 Zabbix 实现节点监控与邮件告警，完善系统运维能力。

## 技术栈
Docker · Harbor · Kubernetes · MySQL · Redis · Zabbix · Linux (Ubuntu) · Shell

## 项目结构
```
yudao-k8s-deploy/
├── README.md
├── docker/
│   ├── backend.Dockerfile
│   ├── frontend.Dockerfile
│   └── docker-compose.yml
├── k8s/
│   ├── deployment.yaml
│   ├── service.yaml
│   ├── pvc.yaml
│   └── mysql-secret.yaml
├── monitor/
│   ├── zabbix-agent.conf
│   └── alert-mail.sh
├── notes/
│   ├── setup-guide.md
│   └── issues-fix.md
└── screenshots/
```

## 部署流程
1. **构建镜像**  
   后端基于 Java 应用构建，前端通过 Node 构建产物并由 Nginx 提供静态服务。  
   使用多阶段构建减少镜像体积并加快构建速度。

2. **推送镜像至 Harbor**  
   登录 Harbor 仓库，推送后端与前端镜像。  
   设定项目访问权限与镜像版本标签，便于团队管理与回滚。

3. **部署到 Kubernetes 集群**  
   创建命名空间并应用 Secret、PVC、Deployment、Service 等配置文件。  
   部署完成后检查 Pod 与 Service 状态，确认应用可用。

4. **配置监控与告警**  
   启用 Zabbix Agent 并添加主机与触发器。  
   配置邮件告警，实现异常自动通知与可视化监控。

## 项目说明
本项目主要用于学习与技术研究，所有配置文件可根据实际部署环境进行调整。  
可作为容器化与 Kubernetes 运维的基础练习参考。
