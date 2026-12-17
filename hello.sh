if [ -f "script_log.txt" ]; then
 echo "Log file found"
else 
 echo "Log file being made"
 touch script_log.txt
 fi
 echo "Date of script starting $(date -u)" >> script_log.txt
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
echo "User who ran script: $name_answer " >> script_log.txt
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
        echo "Date of script starting again $(date -u)" >> script_log.txt
    else
        repeat_answer=False
        echo "Date of script ended $(date -u)" >> script_log.txt
        echo "Number of times ran : $times_ran" >> script_log.txt
    fi
done
