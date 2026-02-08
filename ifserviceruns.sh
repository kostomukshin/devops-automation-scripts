#!/bin/bash

read -p "Enter service to check it's activity: " service

if  ps aux | grep -v grep | grep -q "$service";  then #-v grep is done in order to get rid of mistake durng grep search otherwise while it is searching for service it sees the service and shows that service is running. Even "windows" service for example
	echo "$service is running!"
else
	echo "$service is not active at the moment!"
fi
