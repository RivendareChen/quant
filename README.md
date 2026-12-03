##  安装说明

### 最新的提交中已经添加了docker启动环境. 请优先使用docker容器方式启动项目.

### 1. 以Docker容器启动工程

&nbsp;1.1 将本项目下载到本地

* 直接在本项目github页面上下载zip压缩文件并解压, 或使用`git clone`命令克隆本仓库.

&nbsp;1.2 下载FutuOpenD

* 在<a href="https://www.futunn.com/download/fetch-lasted-link?name=opend-ubuntu" target="_blank">官方页面</a>下载FutuOpenD. 

* 检查下载的文件是否为`Futu_OpenD_10.12.7208_Ubuntu18.04.tar.gz`   如果不是, 会对后续Dockerfile脚本运行产生影响, 请自行修改后续Dockerfile文件.

* 解压该文件, 并把解压后的文件夹`Futu_OpenD_10.12.7208_Ubuntu18.04`放入工程目录`/docker-env/`中.

&nbsp;1.3 安装docker

* 在<a href="https://www.docker.com/get-started/" target="_blank">官方页面</a>下载Docker, 并安装启动.

* 具体安装过程视不同的操作系统而定, 请自行搜索.

&nbsp;1.4 构建本项目所需环境的docker镜像

* 使用终端进入本项目的根文件夹(本文档所在的层级).

* 执行下述shell命令

```bash
docker build -t quant-futu:latest -f docker-env/Dockerfile .
```

* `quant-futu:latest`参数为你想给镜像起的名字, 可以自定.

&nbsp;1.5 启动本项目所需环境的docker容器

* 在终端里执行下述shell命令

```bash
docker run -it \
  --name ubuntu-futu-test2 \
  --platform linux/amd64 \
  -p 3000:3000 \
  -p 7777:7777 \
  -v futu-mongo-data:/data/db \
  quant-futu:latest
```
* `ubuntu-futu-test2` 为容器名, 可自定义. `quant-futu:latest` 需要与前面创建的镜像名一致.

&nbsp;1.6 启动工程

* 确认容器id并以bash接口进入容器.

* 执行`futu.sh`命令, 根据提示输入Futu账号、密码、短信验证码等. 确认FutuOpenD登陆成功后, 请不要退出交互窗口或关闭终端窗口.

* 新开一个终端窗口并进入容器, 进入`/root/quant`文件夹, 执行`npm install`命令. 等待本工程所需node包安装完毕.

* 执行 `node ./koa2-server/main.js` 看到如下返回即为成功启动项目:

* <img src='./doc/images/img-server.png' width=35%/>

* 在外部操作系统的浏览器中输入 `http://localhost:3000/` 即可看到本项目实际效果.


&nbsp;1.7模式选择

* 服务器程序包含**测试模式**和**工程模式**, 默认使用工程模式.

* 可以在本仓库中`/koa2-server/main.js`文件的末尾,根据注释修改服务器程序的启动模式.

* 测试模式是为了搭配前端开发环境，需启动<a href="https://github.com/RivendareChen/quant-frontend" target="_blank">前端工程</a>。



### 2. 在本地操作系统上进行部署

&nbsp;2.1 安装说明

* 不再赘述相关依赖的安装方式, 仅提供各依赖的版本(以macos15.7为例):

* mongodb:4.4.32
* nodejs:16.20.2
* FutuOpenD:Futu_OpenD_10.12.7208_Mac




## 3. 运行效果
<img src='./doc/images/img-main.png' width=100%/>


