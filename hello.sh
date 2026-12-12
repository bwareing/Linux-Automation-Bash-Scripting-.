echo "Hello! My first Linux automation script."
echo "Can you please tell me your name"
read name_answer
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
