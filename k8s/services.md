# Gooseneck Kubernetes Services Manifest

This manifest defines two Kubernetes services for a student identified by
`${UCID}`. The `create_k8s_gooseneck.sh` script substitutes the UCID and
applies the generated manifest.

## SSH service

The `ssh-${UCID}` service exposes SSH from the student pod.

| Setting | Value |
| --- | --- |
| Service name | `ssh-${UCID}` |
| Selector | `app: student-${UCID}` |
| Service port | 22 |
| Container target port | 22 |

The `ssh` service selects the pod with the matching `app` label and forwards
TCP traffic to port 22 inside the container.

## VNC service

The `vnc-${UCID}` service exposes both VNC sessions from the student pod.

| Setting | Value |
| --- | --- |
| Service name | `vnc-${UCID}` |
| Selector | `app: student-${UCID}` |
| Student VNC port | 5901 |
| Administrator VNC port | 5902 |

The service maps port 5901 to the `vnc-student` container port and port 5902
to the `vnc-admin` container port. Services are cluster-internal by default,
so `host_k8s_gooseneck.sh` uses `kubectl port-forward` to access ports 5901
and 5902 on the local machine.

## Service lifecycle

The `delete_k8s_gooseneck.sh` script removes the SSH and VNC services along
with the student pod. It also includes checks for older or alternate service
names that may exist from an earlier configuration.
