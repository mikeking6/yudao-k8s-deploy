
# ============================
# Backend multi-stage build (Java Spring Boot )
# ============================

# Build stage
FROM maven:3.9.9-eclipse-temurin-21 AS builder
WORKDIR /app
# 将你的后端源码放到 /app（本仓库不包含源码，以下为符）
# COPY backend/pom.xml .
# COPY backend/src ./src
# RUN mvn -B -DskipTests clean package

# Runtime stage（使用更小的 JRE 基础镜像）
FROM eclipse-temurin:21-jre
WORKDIR /app
# COPY --from=builder /app/target/app.jar /app/app.jar
# ：用一个的空 JAR 路径防止构建失败（实际使用请取消上方 COPY）
# 你可以把真实构建产物映射进容器或在 CI/CD 中产出后再 COPY 进来。
# EXPOSE 8080
ENV JAVA_OPTS="-Xms256m -Xmx512m"
CMD ["/bin/sh", "-c", "echo '请将构建产物 app.jar 放入镜像并启动：java -jar app.jar' && tail -f /dev/null"]
