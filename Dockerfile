# Use the JBoss Web Server 5.7 image as the base  
FROM registry.redhat.io/jboss-webserver-5/jws57-openjdk8-openshift-rhel8:latest  

# Switch to root user to run updates  
USER root  

# Update all packages and clean the cache  
RUN yum update -y && yum clean all  

# Switch back to the default user (for security)  
USER 185  # Default user for JBoss images