FROM maven:3.9-eclipse-temurin-11 AS BUILD_IMAGE
WORKDIR /vprofile-project
# Download dependencies first, so this layer stays cached until pom.xml changes
COPY pom.xml .
RUN mvn -B dependency:go-offline
COPY src ./src
# Tests and code analysis run in the CI "testing" job before the image is built
RUN mvn -B package -DskipTests

FROM tomcat:9-jre11
LABEL "Project"="Vprofile"
LABEL "Author"="Aswin Kommineni"
RUN rm -rf /usr/local/tomcat/webapps/*
COPY --from=BUILD_IMAGE /vprofile-project/target/vprofile-v2.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080
CMD ["catalina.sh", "run"]
