#!/bin/bash
#1.Check if the script is being executed with sudo privileges
if [[ "${UID}" -ne 0 ]]
then
	echo "Insufficient privileges to execute the script! ROOT privileges needed."
	exit 1
fi

#2.if the user doesnt provide atleast one argument display the help menu
if [[ ! "$1"  ]] 	#can also be checked using [[ "$[#]" -lt 1 ]]
then
	echo "please provide atleast one argument(username), comments as a second parameter is optional."
	echo "Correct usage: ${0} USERNAME COMMENTS"	#${0} represents script name
	exit 1
fi

#3.the first parameter is the username
USR_NAME="${1}"

#4.the rest of the parameter are the comments
shift
COMMENT="${@}"		#${@} gets the remainig comments

#5.generate a strong password
PASS=$(date +%s%N)		#generates a number with the current time in nanoseconds so it is hard to guess

#6.generate the user with the password
useradd -c "${COMMENT}" -m $USR_NAME		#-c for comments -m to create home directory for the newuser

#7.check if the useradd command succeeded.
if [[ $? -ne 0 ]]		#previous command status
then
	echo "Command unsuccessfull, User could not be created."
	exit 1
fi

#8.set the password
echo $PASS | passwd --stdin $USR_NAME

#9.check to see if the password command succeeded
if [[ $? -ne 0 ]]
then
	echo "Password could not be set"
	exit 1
fi

#10.force password change on first login
passwd -e $USR_NAME		# -e is used to expire the password set so next time the user logs in, they set a new password.

#11.display the username,password,and the host where the user is created.
echo "--------------USER ACCOUNT DETAILS------------------"
echo "USERNAME : $USR_NAME"
echo "PASSWORD : $PASS"
echo "HOST : $(hostname)"
