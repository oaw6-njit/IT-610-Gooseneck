ID="$1"

if [ -z "$ID" ]; then
    echo "Usage: $0 STUDENT_ID"
    exit 1
fi

echo "Use VNC Viewer/MobaXTERM to connect to 127.0.0.1 while port-forwarding runs."
echo "Port 5901 - student access"
echo "Port 5902 - admin access"

kubectl port-forward "service/vnc-${ID}" 5901:5901 5902:5902
