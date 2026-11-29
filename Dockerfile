FROM tomcat:9.0-jdk11-openjdk-slim
RUN rm -rf /usr/local/tomcat/webapps/*
COPY BellezaNaturalWeb.war /usr/local/tomcat/webapps/ROOT.war
ENV JAVA_TOOL_OPTIONS="-XX:MaxRAMPercentage=60.0 -XX:+UseSerialGC -Xss256k"
EXPOSE 8080
CMD ["catalina.sh", "run"]
