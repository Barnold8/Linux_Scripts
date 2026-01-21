passed=true

echo "$1 $2 $3"

if [ $# -eq 0 ]
  then
    echo "No arguments supplied"
    passed=false
fi

if [ -z "$1" ]
then
	echo "No encrypted file specified"
	passed=false
	encrypted="$1"
fi

if [ "$1" = "-h" ]; then
	echo "USAGE <encrypted_file> <unencrypted_file> <MODE>"
	echo "MODE 0: encryption"
	echo "MODE 1: decryption"
	exit 0 
fi	

if [ -z "$2" ]
then
	echo "No unencrypted file specified"
	passed=false
	unencrypted="$2"
fi

if [ -z "$3" ]; then
	echo "No mode specified for encryption/decryption"
fi

if [ "$passed" = false ];
then
	echo "Error while running script"
	echo "USAGE <encrypted_file> <unencrypted_file> <MODE>"
	echo "Run with -h for help"
	exit 1
fi

if [ "$3" -eq 0 ]; then
	echo "ENCRYPTING $1 and writing contents to $2"
	gpg --output "$2" --symmetric --cipher-algo AES256 "$1" 

fi

if [ "$3" -eq 1 ];then
	echo "UNENCRYPTING $1 and writing contents to $2"
	gpg --output "$2" --decrypt "$1" 
fi	


