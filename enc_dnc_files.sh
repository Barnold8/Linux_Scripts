passed=true

if [ $# -eq 0 ]
  then
    echo "No arguments supplied"
    passed=false
fi

if [ -z "$1" ]
then
	echo "No encrypted file specified"
	passed=false
	encrypted=$1
fi

if [ -z "$2" ]
then
	echo "No unencrypted file specified"
	passed=false
	unencrypted=$2
fi

if [-z "$3"] then
	echo "No mode specified for encryption/decryption"
fi

if [ "$passed" = false ];then

	echo "Error while running script"
	exit 1
fi

if [ "$3" -eq 0 ]; then

	gpg --output "$encrypted" --symmetric --cipher-algo AES256 "$unencrypted" 

fi

if [ "$3" -eq 1];then

	gpg --output "$unencrypted" -decrypt "$encrypted" 
fi	


