FROM tomcat:9.0-jdk11-temurin-jammy
RUN rm -rf /usr/local/tomcat/webapps/*
COPY BellezaNaturalWeb.war /usr/local/tomcat/webapps/ROOT.war
ENV CATALINA_OPTS="-Xms128m -Xmx256m -XX:+UseSerialGC -Djava.awt.headless=true"
EXPOSE 8080
CMD ["catalina.sh", "run"]
