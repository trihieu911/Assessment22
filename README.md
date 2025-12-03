## The Infra.diagram.png is a native AWS - microservice system. which is based on nodejs/typescript/reactjs/mongoAtlas in my previous company.

### You can trace the PINK route as is 101's request route.
### This Terraform just provision all basis resources. It would not implement all complexity config like NLB enpoint/associate VPCLink/setup APIGW.

## This Design levelrage all AWS managed services and some third party. Order to balance both the Cost and the Performace and the Securites. Includes
 
### F5 BGP/WAF : WAF engine rule | traffic filter,lift,shift at border

### Fargate profile and IAM best practise in private network traffic vs APIGW endpoint vs re-routing outgoing traffic to 3rd.

### Secure all Access with SSO/VPN  

### Implement zero-truth interm of CI/CD (GitlabCI/trivy/fortyfight scan/vaultbackend/ArgoCD)

### The System's HA/fault-tolent/Redundancy enable at AWS managed service level. The Uptime is more than 99.99% interm of Infrastructure.