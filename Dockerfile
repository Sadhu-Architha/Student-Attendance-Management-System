
# Use Apache Tomcat 10.1 with Java 25
FROM tomcat:10.1.63-jdk25-temurin-noble

# Set the working directory inside the container
WORKDIR /usr/local/tomcat

# Copy the application WAR file into Tomcat
COPY build/StudentAttendanceSystem.war /usr/local/tomcat/webapps/StudentAttendanceSystem.war

# Document the port used by Tomcat
EXPOSE 8080

# Start Tomcat in the foreground
CMD ["catalina.sh", "run"]
