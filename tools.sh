#!/bin/bash
echo "Installing java 21 please wait ..."
sleep 3
sudo apt update -y
sudo apt install openjdk-21-jdk -y
echo "Setting env variables for java"
export JAVA_HOME=/usr/lib/jvm/java-21-openjdk-amd64
export PATH=$JAVA_HOME/bin:$PATH

echo "Maven installation please wait ..."
sleep 3
wget https://dlcdn.apache.org/maven/maven-3/3.9.12/binaries/apache-maven-3.9.12-bin.tar.gz
tar -xzf apache-maven-3.9.12-bin.tar.gz
sudo mv apache-maven-3.9.12 /opt/
export M2_HOME=/opt/apache-maven-3.9.12
export MAVEN_HOME=/opt/apache-maven-3.9.12
export PATH=$MAVEN_HOME/bin:$PATH



echo "Go installation, please wait ..."
sleep 2
wget https://go.dev/dl/go1.21.0.linux-amd64.tar.gz

echo "Remove old go version and extract"
sleep 2
sudo rm -rf /usr/local/go && sudo tar -C /usr/local -xzf go1.21.0.linux-amd64.tar.gz
export PATH=$PATH:/usr/local/go/bin

echo "Installing python3, please wait ...."
sleep 3
sudo apt install python3 python3-pip python3-venv -y

echo "Verification of go java maven and python"
sleep 3
java --version
mvn --version
python3 --version
go version


