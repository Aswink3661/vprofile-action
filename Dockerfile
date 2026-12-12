# Build the WAR first:  mvn package -DskipTests
# (the CI workflow does this before building the image)
FROM tomcat:9-jre11
LABEL "Project"="Vprofile"
LABEL "Author"="Aswin Kommineni"
RUN rm -rf /usr/local/tomcat/webapps/*
COPY target/vprofile-v2.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080
CMD ["catalina.sh", "run"]
