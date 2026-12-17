
# Stage 1: Build WAR
FROM maven:3.9-eclipse-temurin-17 AS build

WORKDIR /app
COPY pom.xml .
COPY src ./src

RUN mvn clean package -DskipTests


# Stage 2: Tomcat
FROM tomcat:10.1-jdk17

RUN rm -rf /usr/local/tomcat/webapps/*

# Deploy application
COPY --from=build /app/target/c12email-1.0-SNAPSHOT.war \
    /usr/local/tomcat/webapps/ROOT.war

# PostgreSQL driver for JNDI
COPY --from=build /app/target/c12email-1.0-SNAPSHOT/WEB-INF/lib/postgresql-*.jar \
    /usr/local/tomcat/lib/

# Render port
EXPOSE 10000

CMD ["sh", "-c", "sed -i 's/port=\"8005\" shutdown=/port=\"-1\" shutdown=/' /usr/local/tomcat/conf/server.xml && sed -i \"s/port=\\\"8080\\\"/port=\\\"${PORT:-8080}\\\"/\" /usr/local/tomcat/conf/server.xml && catalina.sh run"]
