# ---------- Stage 1: Build the WAR using Maven ----------

FROM maven:3.9.6-eclipse-temurin-17 AS build



# Set working directory

WORKDIR /app



# Copy project files (pom.xml + source code)

COPY pom.xml .

COPY src ./src



# Build the WAR file (skip tests to speed up)

RUN mvn clean package -DskipTests





# ---------- Stage 2: Deploy the WAR to Tomcat ----------

FROM tomcat:9.0-jdk17-temurin



# Optional: clean default Tomcat ROOT app

RUN rm -rf /usr/local/tomcat/webapps/*



# Copy built WAR from previous stage

COPY --from=build /app/target/*.war /usr/local/tomcat/webapps/ROOT.war



# Expose port

EXPOSE 8080



# Start Tomcat

CMD ["catalina.sh", "run"]


