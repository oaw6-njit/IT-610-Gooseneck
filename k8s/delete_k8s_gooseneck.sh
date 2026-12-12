#!/bin/bash

## @file delete_k8s_gooseneck.sh
## @brief Delete one student's Kubernetes pod and services.
## @details Prompts for confirmation before deleting the pod and associated
##          services. It can also remove the student's persistent volume claims.
## @param $1 UCID The identifier used in the student's Kubernetes
##          resource names.
## @warning Deleting persistent volume claims permanently removes their stored
##          data. The user is prompted separately before that deletion occurs.

UCID="$1"

if [ -z "$UCID" ]; then
    echo "Usage: $0 UCID"
    exit 1
fi

read -r -p "Are you sure you want to delete pod student ${UCID}? (y/n): " confirm_pod
if [[ "$confirm_pod" != "y" ]]; then
    echo "Operation cancelled."
    exit 0
fi

echo "Deleting pod for student $UCID (Assuming it exists)  This may take a while..."
echo "Please be patient."

kubectl delete pod student-${UCID} --ignore-not-found
kubectl delete service ssh-${UCID} --ignore-not-found
kubectl delete service vnc-${UCID} --ignore-not-found
kubectl delete service ssh --ignore-not-found
kubectl delete service vnc-admin-${UCID} --ignore-not-found
kubectl delete service vnc-student-${UCID} --ignore-not-found
echo "No pods/services left to delete."

read -r -p "Delete the persistent volume claims for student ${UCID}? This may permanently delete their data. (y/n): " confirm

if [[ "$confirm" == "y" ]]; then
    echo "Deleting volumes for student $UCID (Assuming they exist). This may take a while..."
    echo "Please be patient."
    kubectl delete pvc \
        home-data-${UCID} \
        ssh-config-${UCID} \
        var-lib-data-${UCID} \
        var-log-data-${UCID} \
        var-www-data-${UCID} \
        opt-data-${UCID} \
        --ignore-not-found
    echo "No volumes left to delete."
else
    echo "Keeping persistent volume claims for student ${UCID}."
fi