
# Stage 1: Build the Java web application
FROM tomcat:10.1.63-jdk25-temurin-noble AS build

WORKDIR /app

# Copy application source and web files
COPY src/ ./src/
COPY web/ ./web/

# Copy MySQL JDBC driver
COPY lib/mysql-connector-j.jar /tmp/mysql-connector-j.jar

# Compile Java files and prepare the web application
RUN mkdir -p web/WEB-INF/classes web/WEB-INF/lib && \
    find src -name "*.java" -print0 | \
    xargs -0 javac \
    -cp "/usr/local/tomcat/lib/servlet-api.jar:/tmp/mysql-connector-j.jar" \
    -d web/WEB-INF/classes && \
    cp /tmp/mysql-connector-j.jar web/WEB-INF/lib/

# Stage 2: Run the application
FROM tomcat:10.1.63-jdk25-temurin-noble

# Render's default web service port
ENV PORT=10000

# Configure Tomcat to listen on port 10000
RUN sed -i 's/port="8080"/port="10000"/' /usr/local/tomcat/conf/server.xml

# Deploy the application
COPY --from=build /app/web/ /usr/local/tomcat/webapps/StudentAttendanceSystem/

EXPOSE 10000

CMD ["catalina.sh", "run"]
