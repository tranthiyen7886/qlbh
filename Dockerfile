
# Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
# Click nbfs://nbhost/SystemFileSystem/Templates/Other/Dockerfile to edit this template

FROM alpine:latest
FROM tomcat:10.1 -jdk17

# Xóa các ứng dụng mẫu của Tomcat
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy file WAR của bạn vào Tomcat
COPY dist/myweb.war /usr/local/tomcat/webapps/myweb.war
# Nếu dùng NetBeans Ant:
# COPY dist/YourProject.war /usr/local/tomcat/webapps/ROOT.war
COPY mysql-connector-j-9.4.0.jar /usr/local/tomcat/lib/


EXPOSE 8080
CMD ["catalina.sh", "run"]
