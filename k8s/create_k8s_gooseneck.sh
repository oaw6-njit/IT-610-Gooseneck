#!/bin/bash

## @file create_k8s_gooseneck.sh
## @brief Create the Kubernetes resources for one student environment.
## @details Generates temporary manifests by replacing the \c UCID variable in
##          volumes.yml, pods.yml, and services.yml, then applies those manifests
##          with kubectl.
## @param $1 UCID The identifier used in Kubernetes resource names.

set -e

UCID="$1"

if [ -z "$UCID" ]; then
    echo "Usage: $0 UCID"
    exit 1
fi

echo "Creating pod and volumes for student $UCID (if they do not already exist). This may take a while..."
echo "Please be patient."

TMPDIR=$(mktemp -d)

export UCID

envsubst < "$(pwd)/volumes.yml" > "$TMPDIR/volumes.yml"
envsubst < "$(pwd)/pods.yml" > "$TMPDIR/pods.yml"
envsubst < "$(pwd)/services.yml" > "$TMPDIR/services.yml"

#echo "$TMPDIR"
#ls -la "$TMPDIR"

kubectl apply -f "$TMPDIR/volumes.yml"
kubectl apply -f "$TMPDIR/pods.yml"
kubectl apply -f "$TMPDIR/services.yml"

echo "Student environment created:"
echo "  student-$UCID"
