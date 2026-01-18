#!/bin/bash

Service="nginx"
Date=$(date)


if systemctl is-active --quiet $Service; then 
	echo "$Date :  $Service is running"

else 

	echo " $Date: $Service is Down restarting the service"
	sudo systemctl start $Service

	if systemctl is-active --quiet $Service; then
	echo "$Date: $Service is restarted "

	else 
		echo "$Date failed to restart $Service. Please fix it manually."

	fi


fi
