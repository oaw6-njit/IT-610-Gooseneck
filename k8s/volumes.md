# Gooseneck Kubernetes Volumes Manifest

This manifest creates persistent volume claims (PVCs) for a student identified
by `${UCID}`. The `create_k8s_gooseneck.sh` script substitutes the UCID and
applies the generated manifest.

## Persistent volume claims

| PVC name | Requested storage | Intended data |
| --- | ---: | --- |
| `home-data-${UCID}` | 1 Gi | Student home directories and personal files. |
| `ssh-config-${UCID}` | 1 Gi | SSH configuration and host-key data. |
| `var-lib-data-${UCID}` | 1 Gi | Data stored under `/var/lib`. |
| `var-log-data-${UCID}` | 1 Gi | Log data stored under `/var/log`. |
| `var-www-data-${UCID}` | 1 Gi | Web content stored under `/var/www`. |
| `opt-data-${UCID}` | 1 Gi | Application and lab data stored under `/opt`. |

Each PVC uses the `ReadWriteOnce` access mode, which allows the volume to be
mounted as read-write by one Kubernetes node at a time. The storage class is
not specified, so the cluster's default storage provisioner supplies the
backing storage.

## Storage lifecycle

Kubernetes keeps PVCs between pod restarts. The
`delete_k8s_gooseneck.sh` script asks separately whether to delete these
claims. Deleting a PVC permanently removes its backing data when the storage
provisioner supports PVC deletion.

## Pod attachment status

[`pods.yml`](pods.yml) does not currently contain `volumes` or `volumeMounts`
entries. Creating these PVCs alone does not attach their storage to the pod.
Matching volume names and mount paths must be added to the pod manifest before
the data directories persist across pod replacements.
