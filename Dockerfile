FROM openjdk:27-ea-trixie AS build
COPY HelloWorld.java .
RUN javac HelloWorld.java

FROM openjdk:27-ea AS run
COPY --from=build HelloWorld.class .
CMD java HelloWorld