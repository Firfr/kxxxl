FROM docker.code.firfe.work/lipanski/docker-static-website:2.6.0

# 静态文件路径 /home/static
COPY . /home/static/

ENTRYPOINT ["/busybox-httpd", "-f", "-v"]
CMD [ "-p", "5167" ]

# 暴露端口
EXPOSE 5167

LABEL 原项目地址=""
LABEL 镜像制作者="https://space.bilibili.com/17547201"
LABEL GitHub主页="https://github.com/Firfr/kxxxl"
LABEL Gitee主页="https://gitee.com/firfe/kxxxl"

# docker buildx build --platform linux/amd64 --tag firfe/kxxxl:2025.11.30 --load .
# docker buildx build --platform linux/arm64 --tag firfe/kxxxl:2025.11.30-arm64 --load .
