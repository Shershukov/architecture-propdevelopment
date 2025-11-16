#!/bin/bash

NAMESPACE=${1:-default}

minikube kubectl -- create serviceaccount viewer -n "$NAMESPACE"

minikube kubectl -- create serviceaccount administrator -n "$NAMESPACE"

kubectl get serviceaccounts