FROM maven:3.9-eclipse-temurin-21

USER ubuntu
WORKDIR /home/ubuntu/app

ENV MAVEN_CONFIG=/home/ubuntu/.m2
# Maven only compiles and then waits on the forked app, so keep its own JVM small
ENV MAVEN_OPTS="-Xmx256m -XX:+UseSerialGC -XX:TieredStopAtLevel=1"

COPY --chown=ubuntu:ubuntu dashboard/src src
COPY --chown=ubuntu:ubuntu k8s/dashboard/pom.xml pom.xml

# The periodic GC hands unused heap back to the OS while the app is idle
CMD ["mvn", "-B", "spring-boot:run", "-Dspring-boot.run.jvmArguments=-XX:G1PeriodicGCInterval=60000 -XX:+HeapDumpOnOutOfMemoryError -XX:HeapDumpPath=/home/ubuntu/app/logs"]
