FROM --platform=linux/amd64 ubuntu:18.04

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Asia/Shanghai

# 基础工具
RUN apt-get update && apt-get install -y \
    ca-certificates \
    curl \
    vim \
    procps \
    xz-utils \
    libcurl4 \
    liblzma5 \
    openssl \
    tzdata \
    && rm -rf /var/lib/apt/lists/*

# Node.js 16.20.2
RUN curl -fsSL \
    https://nodejs.org/dist/v16.20.2/node-v16.20.2-linux-x64.tar.xz \
    -o /tmp/node.tar.xz \
    && tar -xJf /tmp/node.tar.xz -C /usr/local --strip-components=1 \
    && rm /tmp/node.tar.xz

# MongoDB 4.4.32
RUN curl -fsSL \
    https://fastdl.mongodb.org/linux/mongodb-linux-x86_64-ubuntu1804-4.4.32.tgz \
    -o /tmp/mongodb.tgz \
    && tar -xzf /tmp/mongodb.tgz -C /tmp \
    && cp /tmp/mongodb-linux-x86_64-ubuntu1804-4.4.32/bin/* /usr/local/bin/ \
    && rm -rf /tmp/mongodb*

# MongoDB 数据目录
RUN mkdir -p /data/db /var/log/mongodb

# FutuOpenD
COPY docker-env/Futu_OpenD_10.12.7208_Ubuntu18.04/ /root/FutuOpenD/

RUN chmod +x /root/FutuOpenD/Futu_OpenD_10.12.7208_Ubuntu18.04/FutuOpenD

# 创建工程目录
WORKDIR /root/quant

# 将外层工程文件复制到容器
#COPY . /root/quant/

# 单独复制外部构建文件
COPY .vscode /root/quant/.vscode
COPY cpp-module /root/quant/cpp-module 
COPY doc /root/quant/doc
COPY futu-quant /root/quant/futu-quant
COPY koa2-server /root/quant/koa2-server 
COPY package-lock.json /root/quant/
COPY package.json /root/quant/
COPY README.md /root/quant/

# 启动脚本
COPY /docker-env/start.sh /usr/local/bin/start.sh
RUN chmod +x /usr/local/bin/start.sh

COPY /docker-env/futu.sh /usr/local/bin/futu.sh
RUN chmod +x /usr/local/bin/futu.sh

ENV PATH="/usr/local/bin:${PATH}"

EXPOSE 3000 7777

VOLUME ["/data/db"]

WORKDIR /root

CMD ["/usr/local/bin/start.sh"]