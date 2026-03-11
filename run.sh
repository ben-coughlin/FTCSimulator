#!/usr/bin/env bash
cd "$(dirname "$0")"
mvn -q package -DskipTests 2>&1 && \
  java -jar target/ftc-simulator-1.0-jar-with-dependencies.jar
