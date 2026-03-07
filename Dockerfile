FROM tomcat10.1-jdk17

RUN rm -rf usrlocaltomcatwebapps

COPY targetChemicalAnalyzer.war usrlocaltomcatwebappsROOT.war

EXPOSE 8080

CMD [catalina.sh, run]