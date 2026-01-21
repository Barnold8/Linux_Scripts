
DEFAULT_TIME=5


if [ "$#" -eq 0 ]
then
	sleep_timer=$DEFAULT_TIME
else 
	sleep_timer=$1
fi



while : 
do 	
	sleep $sleep_timer
	clear
	sensors

done
