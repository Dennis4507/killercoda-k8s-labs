## Step 6 of 12 — Give the application a stable internal name

> **Where:** Build. Nginx Pods exist, but their individual Pod IP addresses can change.

~~~bash
cat > /root/web-service.yaml <<'EOF'
apiVersion: v1
kind: Service
metadata:
  name: web-service
  namespace: network-lab
spec:
  type: ClusterIP
  selector:
    app: web-app
  ports:
    - name: http
      port: 80
      targetPort: 80
EOF
kubectl apply -f /root/web-service.yaml
kubectl get service web-service -n network-lab -o wide
~~~

**Read it:**
- **kind: Service:** A stable network destination for a group of Pods.
- **type: ClusterIP:** A virtual IP usable inside the cluster; not a public Internet address.
- **selector: app: web-app:** Choose Pods wearing the matching app label.
- **port: 80:** The port *clients* connect to on the Service.
- **targetPort: 80:** The port *Nginx* actually listens on inside each selected Pod.

**Important:** The Service object is not itself a standalone reverse proxy container. Kubernetes makes the address usable via Node networking rules. **kube-proxy** normally arranges those rules, though some CNIs provide an alternative.

**Expected evidence:** A Service named web-service with a CLUSTER-IP.

**Memory sentence:** Service port is the front desk; targetPort is the employee's extension.

Click Check.
