@echo off
mkdir src\main\java
mkdir src\test\java

echo ^<?xml version="1.0" encoding="UTF-8"?^> > pom.xml
echo ^<project xmlns="http://maven.apache.org/POM/4.0.0" >> pom.xml
echo         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" >> pom.xml
echo         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 http://maven.apache.org/xsd/maven-4.0.0.xsd"^> >> pom.xml
echo     ^<modelVersion^>4.0.0^</modelVersion^> >> pom.xml
echo     ^<groupId^>demo^</groupId^> >> pom.xml
echo     ^<artifactId^>ci-demo^</artifactId^> >> pom.xml
echo     ^<version^>1.0-SNAPSHOT^</version^> >> pom.xml
echo     ^<properties^> >> pom.xml
echo         ^<maven.compiler.source^>11^</maven.compiler.source^> >> pom.xml
echo         ^<maven.compiler.target^>11^</maven.compiler.target^> >> pom.xml
echo         ^<project.build.sourceEncoding^>UTF-8^</project.build.sourceEncoding^> >> pom.xml
echo     ^</properties^> >> pom.xml
echo     ^<dependencies^> >> pom.xml
echo         ^<dependency^> >> pom.xml
echo             ^<groupId^>junit^</groupId^> >> pom.xml
echo             ^<artifactId^>junit^</artifactId^> >> pom.xml
echo             ^<version^>4.13.2^</version^> >> pom.xml
echo             ^<scope^>test^</scope^> >> pom.xml
echo         ^</dependency^> >> pom.xml
echo     ^</dependencies^> >> pom.xml
echo ^</project^> >> pom.xml

echo public class Demo { > src\main\java\Demo.java
echo     public int add(int a, int b) { >> src\main\java\Demo.java
echo         return a + b; >> src\main\java\Demo.java
echo     } >> src\main\java\Demo.java
echo } >> src\main\java\Demo.java

echo import org.junit.Test; > src\test\java\DemoTest.java
echo import static org.junit.Assert.assertEquals; >> src\test\java\DemoTest.java
echo public class DemoTest { >> src\test\java\DemoTest.java
echo     @Test >> src\test\java\DemoTest.java
echo     public void testAdd() { >> src\test\java\DemoTest.java
echo         Demo d = new Demo(); >> src\test\java\DemoTest.java
echo         assertEquals(5, d.add(2, 3)); >> src\test\java\DemoTest.java
echo     } >> src\test\java\DemoTest.java
echo } >> src\test\java\DemoTest.java

echo Done.
