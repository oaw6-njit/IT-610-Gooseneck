#!/bin/bash

## @file delete-k8s-gooseneck.sh
## @brief Forward local VNC ports to a student's Kubernetes environment.
## @details Keeps kubectl port-forward active for the student VNC service and
##          exposes both student and administrator VNC sessions on localhost.
## @param $1 UCID The ucid used in the student VNC service name.
## @warning The port-forward process must remain running while the VNC client
##          is connected. Press Ctrl+C to stop forwarding.

UCID="$1"

if [ -z "$UCID" ]; then
    echo "Usage: $0 UCID"
    exit 1
fi

echo "Use VNC Viewer/MobaXTERM to connect to 127.0.0.1 while port-forwarding runs."
echo "Port 5901 - student access"
echo "Port 5902 - admin access"
echo "Press Ctrl+C to quit."

kubectl port-forward "service/vnc-${UCID}" 5901:5901 5902:5902
