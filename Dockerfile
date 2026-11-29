FROM tomcat:9.0-jdk11-openjdk-slim
RUN rm -rf /usr/local/tomcat/webapps/*
COPY BellezaNaturalWeb.war /usr/local/tomcat/webapps/ROOT.war
ENV PORT=8080
RUN sed -i "s/port=\"8080\"/port=\"${PORT}\"/g" /usr/local/tomcat/conf/server.xml
ENV JAVA_OPTS="-Xmx300m -Xms256m"
CMD ["/usr/local/tomcat/bin/catalina.sh", "run"]
