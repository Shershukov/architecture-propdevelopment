#!/bin/bash

NAMESPACE=${1:-default}

kubectl apply -f - <<EOF
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: viewer-secret-access
  namespace: "$NAMESPACE"
subjects:
- kind: ServiceAccount
  name: viewer
  namespace: "$NAMESPACE"
roleRef:
  kind: ClusterRole
  name: secret-viewer
  apiGroup: rbac.authorization.k8s.io
EOF

kubectl apply -f - <<EOF
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: administrator-cluster-viewer
subjects:
- kind: ServiceAccount
  name: administrator
  namespace: "$NAMESPACE"
roleRef:
  kind: ClusterRole
  name: cluster-resource-viewer
  apiGroup: rbac.authorization.k8s.io
EOF

kubectl apply -f - <<EOF
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: administrator-cluster-admin
subjects:
- kind: ServiceAccount
  name: administrator
  namespace: "$NAMESPACE"
roleRef:
  kind: ClusterRole
  name: cluster-resource-admin
  apiGroup: rbac.authorization.k8s.io
EOF

# --- Проверка
kubectl auth can-i get secrets --as=system:serviceaccount:$NAMESPACE:viewer
kubectl auth can-i get nodes --as=system:serviceaccount:$NAMESPACE:administrator --all-namespaces
kubectl auth can-i delete nodes --as=system:serviceaccount:$NAMESPACE:administrator --all-namespaces