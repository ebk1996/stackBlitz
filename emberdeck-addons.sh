#!/usr/bin/env bash
# Run after the install completes, from the folder that holds emberdeck-build.
# Every NEW project then starts isolated, with default resource limits.
set -euo pipefail
cd emberdeck-build
export KUBECONFIG="$PWD/cluster/auth/kubeconfig"

./oc adm create-bootstrap-project-template -o json | jq '
  def policy(n; from): {apiVersion:"networking.k8s.io/v1", kind:"NetworkPolicy",
    metadata:{name:n}, spec:{podSelector:{}, ingress:[{from:[from]}], policyTypes:["Ingress"]}};
  def group(g): {namespaceSelector:{matchLabels:{("policy-group.network.openshift.io/" + g): ""}}};
  .objects += [
    policy("allow-same-namespace"; {podSelector:{}}),
    policy("allow-from-ingress"; group("ingress")),
    policy("allow-from-monitoring"; group("monitoring")),
    {apiVersion:"v1", kind:"LimitRange", metadata:{name:"default-limits"},
     spec:{limits:[{type:"Container",
       default:{cpu:"500m", memory:"512Mi"},
       defaultRequest:{cpu:"50m", memory:"128Mi"}}]}}
  ]' | ./oc apply -n openshift-config -f -

./oc patch projects.config.openshift.io/cluster --type=merge \
  -p '{"spec":{"projectRequestTemplate":{"name":"project-request"}}}'

./oc apply -f - <<'EOF'
apiVersion: console.openshift.io/v1
kind: ConsoleNotification
metadata:
  name: emberdeck
spec:
  text: Emberdeck
  location: BannerTop
  color: "#ffffff"
  backgroundColor: "#b23a0e"
EOF
echo "Emberdeck add-ons applied."
