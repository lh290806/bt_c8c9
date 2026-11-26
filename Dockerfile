# Stage 1: Build WAR using Maven + JDK 25
FROM maven:3.9-eclipse-temurin-25 AS build
WORKDIR /app

COPY pom.xml .
RUN mvn -B dependency:go-offline || true

COPY src ./src
COPY web ./web
RUN mvn -B clean package -DskipTests

# Stage 2: Serve ROOT.war on Apache Tomcat 10.1 + JDK 25
FROM tomcat:10.1-jdk25

# Remove default Tomcat webapps if present
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy built WAR as ROOT.war so the app is served at /
COPY --from=build /app/target/ROOT.war /usr/local/tomcat/webapps/ROOT.war

# Tune JVM memory for Render free tier (512 MB RAM)
ENV CATALINA_OPTS="-Xms64m -Xmx256m"

EXPOSE 8080

# Bind Tomcat HTTP connector to Render's $PORT (fallback 8080 for local runs)
CMD ["sh", "-c", "sed -i -E \"s|<Connector port=\\\"[0-9]+\\\" protocol=\\\"HTTP/1\\.1\\\"|<Connector port=\\\"${PORT:-8080}\\\" protocol=\\\"HTTP/1.1\\\"|\" /usr/local/tomcat/conf/server.xml && exec catalina.sh run"]
