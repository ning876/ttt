# 使用官方 Python 基础镜像
FROM python:3.9-slim
# 设置工作目录
WORKDIR /invoices_mask

安装系统依赖
RUN mv /etc/apt/sources.list /etc/apt/sources.list_bk && mv ./sources.list /etc/apt/sources.list

RUN apt-get update && \
    apt-get install -y \
    libgl1-mesa-glx \
    libglib2.0-0 \
    libsm6 \
    libxext6 \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*


RUN pip install --upgrade pip --no-cache-dir --progress-bar off
# 安装 Python 依赖
COPY requirements.txt .
RUN pip install --upgrade pip && \
    pip install -r requirements.txt -i https://pypi.tuna.tsinghua.edu.cn/simple

# 复制应用代码
COPY . .
# 暴露端口
EXPOSE 5000






# 复制代码,并启动flask服务
COPY . .
#RUN chmod +x ./entrypoint.sh
EXPOSE 5000
#ENTRYPOINT ["./entrypoint.sh"]
CMD ["https://pypi.tuna.tsinghua.edu.cn/simple"]
CMD ["gunicorn", "-w", "4", "-b", "0.0.0.0:5000", "app:app"]