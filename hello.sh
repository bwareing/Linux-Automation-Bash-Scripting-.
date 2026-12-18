log_message(){
 echo "[$(date -u  '+%Y-%m-%d %H:%M:%S')] $1" >> script_log.txt
}
if [ -f "script_log.txt" ]; then
 echo "Log file found"
else 
 echo "Log file being made"
 touch script_log.txt
 fi
 log_message "Script started: " 
 if [ -w "script_log.txt" ]; then
 echo "File can be wrote to"
 else
 echo "unable to write to log automation script."
 exit
 fi
echo "Hello! My first Linux automation script."
repeat_answer=True
times_ran=1
vaild_name_answer="False"
while [ $repeat_answer = True ];do
echo "times ran including this time : $times_ran "
while [ "$vaild_name_answer" = "False" ]; do
read name_answer
if [ -z "$name_answer" ]; then
 echo "name can't be blank"
 vaild_name_answer="False"
else
 vaild_name_answer="True"
 fi
 done
echo "Can you please tell me your name"
read name_answer
log_message "User who ran script: $name_answer "
echo "Thank you for telling me your name $name_answer"
echo "Are you learning linux? (Y/N)"
vaild_answer=False

while [ $vaild_answer = False ]; do
read linux_answer
if [ $linux_answer = "Y" ] || [ $linux_answer = "y" ]; then
        echo "that is great $name_answer"
        vaild_answer=True
elif [ $linux_answer = "N" ] || [ $linux_answer = "n" ]; then
        echo "You might want to start"
        vaild_answer=True
else
        echo "Not vaild answer, Try again"
fi
done
echo "Do you want to run script again? (Y/N)"

  read repeat_answer

    if [ "$repeat_answer" = "Y" ] || [ "$repeat_answer" = "y" ]; then
        repeat_answer=True
        ((times_ran++))
        log_message "Date of script starting again "
    else
        repeat_answer=False
        log_message "Date of script ended "
        log_message "Number of times ran : $times_ran"
    fi
done
