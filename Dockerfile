# 1-р шат: Build (Апп-ыг барьж байгуулах)
FROM node:18-alpine AS build
WORKDIR /app
RUN echo "<h1>Hello from Custom Image!</h1><p>Biye daalt 1 - Task 4 amjilttai.</p>" > index.html

# 2-р шат: Production (Зөвхөн хэрэгцээт файлыг авч үлдэх)
FROM nginx:alpine
# Өмнөх шатнаас зөвхөн бэлэн болсон файлыг хуулж авна
COPY --from=build /app/index.html /usr/share/nginx/html/index.html

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
