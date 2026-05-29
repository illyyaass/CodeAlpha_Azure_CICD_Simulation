FROM nginx:alpine

# حذف الصفحة الافتراضية لـ Nginx لتفادي أي تعارض
RUN rm -rf /usr/share/nginx/html/*

# نسخ ملف index.html الخاص بك إلى المسار الصحيح
COPY index.html /usr/share/nginx/html/index.html