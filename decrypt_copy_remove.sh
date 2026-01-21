alias encrypt_file="~/scripts/enc_dnc_files.sh"
alias copy_file="xclip -sel c <"

encrypt_file $1 TEMP 1 && copy_file TEMP && rm TEMP
