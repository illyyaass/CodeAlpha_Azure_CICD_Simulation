FROM nginx:alpine

# تنظيف المجلد الافتراضي لـ Nginx لضمان عدم حدوث أي تعارض
RUN rm -rf /usr/share/nginx/html/*

# نسخ الـ Dashboard الاحترافية إلى المسار الصحيح للسيرفر
COPY public/ /usr/share/nginx/html/

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]