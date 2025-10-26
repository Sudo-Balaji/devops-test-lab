######## VERSION 2.0 TO KEEP CONATINER ALIVE #########

# Use openjdk as base image
FROM openjdk:17-jdk-slim

# Set working directory inside the container 
WORKDIR /app

# Copy java source file to conatiner 
COPY java-k8s-test/Main.java .

# Compile the java file
RUN javac Main.java

#Run app and then keep the conatiner alive for demo 
CMD ["sh","-c","java Main && sleep infinity"] 
