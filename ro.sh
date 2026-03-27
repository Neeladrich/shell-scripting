read -t 5 -p "Enter your password within 5 seconds: " password
echo

if [ -z "$password" ]; then
    echo "No password entered within 5 seconds"
else
    echo "Password entered: $password"
fi
$@

