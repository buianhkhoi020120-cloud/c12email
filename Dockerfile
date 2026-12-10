# Stage 1: Build .war
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

# Stage 2: Tomcat 10.1 cho Render
FROM tomcat:10.1-jdk17
RUN rm -rf /usr/local/tomcat/webapps/*

# Deploy vào ROOT.war để chạy ở https://ten-app.onrender.com/
COPY --from=build /app/target/c12email-1.0-SNAPSHOT.war /usr/local/tomcat/webapps/ROOT.war

# Bắt buộc copy PostgreSQL driver vào lib của Tomcat cho JNDI (context.xml)
COPY --from=build /app/target/c12email-1.0-SNAPSHOT/WEB-INF/lib/postgresql-*.jar /usr/local/tomcat/lib/

EXPOSE 8080

# Tự động đổi port Tomcat theo biến $PORT của Render (fallback 8080 khi chạy local)
CMD ["sh", "-c", "sed -i \"s/port=\\\"8080\\\"/port=\\\"${PORT:-8080}\\\"/\" /usr/local/tomcat/conf/server.xml && catalina.sh run"]