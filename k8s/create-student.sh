#!/bin/bash

set -e

ID="$1"

if [ -z "$ID" ]; then
    echo "Usage: $0 STUDENT_ID"
    exit 1
fi

TMPDIR=$(mktemp -d)

export ID

envsubst < "$(pwd)/volumes.yml" > "$TMPDIR/volumes.yml"
envsubst < "$(pwd)/pods.yml" > "$TMPDIR/pods.yml"
envsubst < "$(pwd)/services.yml" > "$TMPDIR/services.yml"

echo "$TMPDIR"
ls -la "$TMPDIR"

kubectl apply -f "$TMPDIR/volumes.yml"
kubectl apply -f "$TMPDIR/pods.yml"
kubectl apply -f "$TMPDIR/services.yml"

echo "Student environment created:"
echo "  student-$ID"