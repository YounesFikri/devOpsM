FROM python:3.12-alpine
WORKDIR .
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
EXPOSE 5000
CMD ["python", "hello.py"]


FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html

