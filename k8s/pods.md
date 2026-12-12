# Gooseneck Kubernetes Pod Manifest

This manifest creates the Gooseneck pod for a student identified by
`${UCID}`. The `create_k8s_gooseneck.sh` script substitutes the UCID and
applies the generated manifest.

## Resources

| Setting | Value | Description |
| --- | --- | --- |
| API | `v1` | Kubernetes core API version. |
| Kind | `Pod` | Creates a single pod containing the student environment. |
| Pod name | `student-${UCID}` | Unique pod name for the student UCID. |
| Label | `app: student-${UCID}` | Associates the pod with matching services. |
| Container name | `student-${UCID}` | Name assigned to the container inside the pod. |
| Image | `student_img:latest` | Gooseneck student container image. |

## Container ports

| Port name | Container port | Purpose |
| --- | ---: | --- |
| `ssh` | 22 | SSH access to the student environment. |
| `vnc-student` | 5901 | Student desktop VNC session. |
| `vnc-admin` | 5902 | Administrator desktop VNC session. |

The pod uses `imagePullPolicy: IfNotPresent`, so Kubernetes uses a local copy
of `student_img:latest` when one is available and otherwise attempts to pull
it according to the configured cluster image registry settings.

## Storage status

The manifest does not currently add `volumes` or `volumeMounts` entries. The
PVCs created by [`volumes.yml`](volumes.yml) are therefore not mounted by this
pod yet. Update this manifest with matching volume and mount names before
relying on persistent storage inside Kubernetes.
