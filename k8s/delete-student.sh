#!/bin/bash

ID="$1"

if [ -z "$ID" ]; then
    echo "Usage: $0 STUDENT_ID"
    exit 1
fi

read -r -p "Are you sure you want to delete pod student ${ID}? (y/n): " confirm_pod
if [[ "$confirm_pod" != "y" ]]; then
    echo "Operation cancelled."
    exit 0
fi

echo "Deleting pod for student $ID (Assuming it exists)  This may take a while..."
echo "Please be patient."

kubectl delete pod student-${ID} --ignore-not-found
kubectl delete service ssh-${ID} --ignore-not-found
kubectl delete service vnc-${ID} --ignore-not-found
kubectl delete service ssh --ignore-not-found
kubectl delete service vnc-admin-${ID} --ignore-not-found
kubectl delete service vnc-student-${ID} --ignore-not-found

read -r -p "Delete the persistent volume claims for student ${ID}? This may permanently delete their data. (y/n): " confirm

if [[ "$confirm" == "y" ]]; then
    echo "Deleting volumes for student $ID (Assuming they exist). This may take a while..."
    echo "Please be patient."
    kubectl delete pvc \
        home-data-${ID} \
        ssh-config-${ID} \
        var-lib-data-${ID} \
        var-log-data-${ID} \
        var-www-data-${ID} \
        opt-data-${ID} \
        --ignore-not-found
    echo "No volumes left to delete."
else
    echo "Keeping persistent volume claims for student ${ID}."
fi

echo "No pods/services left to clean."
