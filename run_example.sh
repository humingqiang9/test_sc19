#!/bin/bash
export PATH=$PATH:/workspace/gradle-8.5/bin
export GRADLE_OPTS="-Xmx256m -XX:MaxMetaspaceSize=128m"
gradle run --no-daemon
