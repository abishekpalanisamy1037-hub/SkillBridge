
# Build stage
FROM maven:3.9.9-eclipse-temurin-21 AS build

WORKDIR /app

COPY pom.xml .
COPY src ./src

RUN mvn clean package -DskipTests

# Runtime stage
FROM tomcat:10.1.63-jdk21-temurin-noble

RUN apt-get update && apt-get install -y --no-install-recommends \
    tesseract-ocr \
    libtesseract-dev \
    libleptonica-dev \
    && rm -rf /var/lib/apt/lists/*

COPY --from=build /app/target/skillbridge.war /usr/local/tomcat/webapps/ROOT.war
EXPOSE 8080

CMD ["sh", "-c", "sed -i 's/port=\"8005\" shutdown=\"SHUTDOWN\"/port=\"-1\" shutdown=\"SHUTDOWN\"/' /usr/local/tomcat/conf/server.xml && sed -i \"s/port=\\\"8080\\\"/port=\\\"${PORT:-8080}\\\"/\" /usr/local/tomcat/conf/server.xml && catalina.sh run"]