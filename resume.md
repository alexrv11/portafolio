# Alex Ventura Quiroz — Résumé

**Location:** Buenos Aires, Argentina
**Email:** alex@ventulab.com
**Phone:** (+54) 911 3403 4426
**GitHub:** github.com/alexrv11
**Website:** alex.ventulab.com
**Languages:** Spanish (Native), English (Advanced — C1)

---

## Summary

Senior Software Engineer with 14+ years of experience, including 8 years working with Go, specializing in backend engineering, distributed systems, and cloud-native architectures across fintech, e-commerce, and online gaming.

Extensive hands-on experience with Go, TypeScript, Node.js, AWS, Kubernetes, PostgreSQL, Redis, and Kafka, building high-volume transaction processing systems, event-driven microservices, payment integrations, and real-time platforms.

Experienced in technical leadership, platform modernization, infrastructure optimization, and end-to-end product development. Combines engineering expertise with a strong understanding of business objectives, financial systems, and operational efficiency.

Currently expanding hands-on experience in LLM integrations, AI-driven applications, and agentic architectures.

---

## Technical Skills

### Go (8 years)
Gin, Gorilla Mux, gRPC/Protobuf, GraphQL, REST, WebSockets, concurrency patterns, pprof.

### Payments & Fintech
Stripe, Fireblocks, Ethereum/ethers.js, KYC/AML flows, webhook-driven settlement, idempotent transaction processing, reconciliation.

### Event Streaming & Distributed Systems
Kafka, RabbitMQ, EventBridge, SQS, DynamoDB Streams, CDC, event-driven microservices.

### Relational & Analytical Data
PostgreSQL (schema design, indexing strategy, query optimisation, EXPLAIN analysis), Oracle, MySQL. Also DynamoDB, Redis, MongoDB, OpenSearch/ElasticSearch, BigQuery, Redshift.

### Containers & Orchestration
Kubernetes (EKS, GKE), CronJobs, Docker, Docker Compose, Helm.

### Cloud & Infrastructure as Code
AWS: EKS, EC2, Lambda, SQS, API Gateway, S3, CloudFront, Cognito, EventBridge, CloudWatch, Textract, VPC, Route 53.
GCP: GKE, Cloud Run, Firebase.
IaC: Terraform, AWS Serverless Stack (SST), CloudFormation.

### Observability
DataDog, New Relic, Prometheus, Kibana, Opsgenie, distributed tracing, SLOs.

### CI/CD
GitHub Actions, GitLab CI, Jenkins, TravisCI, Codecov, Maven, Gradle.

### Additional Languages & Frameworks
Java (Spring Boot), TypeScript, Node.js, React, Solidity, ASP.NET MVC, AngularJS, Angular 2.

### AI & Automation
OpenAI, Claude Code, Ollama, AWS Textract, Tesseract OCR.

---

## Work Experience

### Open to Work — Studying & Building
**Independent** | Jul 2026 – Present

Available and actively looking for my next role. Using this time to sharpen skills, earn certifications, and build side projects.

- Built an AI chat assistant for my portfolio ([alex.ventulab.com](https://alex.ventulab.com)). Go REST API wrapping Ollama, deployed on a Kubernetes cluster (k3s). Includes rate limiting per IP, bot blocking, Prometheus metrics, OpenTelemetry tracing.
- Claude Foundations — completed: Platform 101, Claude Code 101, Claude Code in Action, Intro to MCP, Intro to Cowork.
- Claude Certified Architect – Foundations (Anthropic) — in progress.
- Google Cloud Professional Agentic Architect — in progress.
- AWS Solutions Architect – Associate — in progress.

---

### Blaze — Online Gaming Platform
**Senior Backend Engineer** | Dec 2024 – Jun 2026
*Go, TypeScript, Kubernetes, Terraform, AWS*

Backend services for payments, KYC, and real-time game state on EKS.

- Started with an ethers.js MVP for Ethereum payments, then migrated to Fireblocks when we needed multi-currency support and proper key management. Big shift — moved custody of customer funds onto an auditable platform.
- Financial processing ran as Kubernetes CronJobs. Made them idempotent so a retry or duplicate run couldn't double-process a transaction.
- Moved manually provisioned AWS resources into Terraform. Before that, nobody was sure what was running where.
- Set up a monorepo and CI/CD with GitHub Actions — Docker builds, containerised tests, deploy to EKS. Every backend team now ships the same way.
- Migrated a legacy JS codebase to TypeScript with Drizzle ORM. Also integrated third-party game providers and scaled the payment and notification pipelines.
- Set up DataDog and New Relic with SLOs and alerting across payment and game services.
- Right-sized Kubernetes resource requests/limits and tuned autoscaling — cut cloud costs ~30%.

---

### Kambda — Contractor for GoodLeap
**Senior Backend Engineer** | Nov 2021 – Nov 2024
*Go, Kafka, PostgreSQL, EventBridge, AWS, Serverless*

US residential solar and home-improvement loan platform. Led the migration from a monolith to domain-driven microservices — payments, event processing, and document automation.

- Stripe payment integration with webhooks and real-time WebSocket delivery. Had to handle out-of-order and duplicate webhooks properly so payment state stayed correct under retry.
- Event-driven pipelines with Kafka and EventBridge to decouple services. Replaced synchronous calls with event flows that could be replayed after failures.
- CDC pipeline: DynamoDB writes streamed into OpenSearch so full-text search didn't hit the operational store.
- Contract data pipeline for loan origination — Textract for table/field extraction, normalisation into structured records, then validation against state- and city-level lending regulations. Replaced a manual compliance review.
- Schema design and query tuning for origination and payment data. Indexing, EXPLAIN analysis, partitioning high-growth tables to keep latency flat.
- Docker + Kubernetes deployments with GitLab CI for builds, tests, and rollouts.
- SLOs in DataDog for payment services. Used SST (TypeScript) for lower-traffic serverless workloads.

---

### Deviget — Contractor for HookArt (NFT Marketplace)
**Senior Backend Developer** | Oct 2020 – Oct 2021
*Go, GraphQL, RabbitMQ, Kubernetes, Redis*

Core Go backend, real-time features, and Kubernetes infrastructure for a digital art NFT marketplace.

- GraphQL API in Go with subscriptions for real-time updates. Integrated Agora for video calls in virtual art exhibitions.
- Image processing pipeline — generated multiple resolution variants on upload asynchronously via RabbitMQ, so upload responses stayed fast.
- Ran the EKS infrastructure: deployments, service discovery, resource limits, rolling releases. Dockerised the full stack so devs could run everything locally with Compose.
- Solidity smart contracts on Ethereum for a decentralised auction system. WalletConnect + OAuth 2.0 + 2FA for Web3 auth.
- Google OAuth for both the React client and Go server. Also built passwordless magic-link auth with Redis session state.
- CI/CD pipelines and notification system with Google Cloud Messaging.

---

### Mercado Libre / Mercado Pago
**Software Developer** | Aug 2018 – Sep 2020
*Go, Java, Node.js, React*

Merchant settlement and reporting. Payment transaction count more than doubled year over year while I was there, and off-platform volume overtook marketplace volume.

- Transaction data pipelines in Go and Java — extracted from BigQuery, Oracle, and Redshift, transformed, and streamed to S3. Millions of transactions for merchants and third-party integrators.
- Built a Go reverse proxy to handle traffic spikes against the reporting layer. Defined and tracked SLAs for report delivery.
- Report generation pipeline with automated delivery via email, SFTP, and webhooks — used by external merchants and partners.
- API services for analytical insights from the data platform. Also built a Java SDK for internal platform connectivity that other teams adopted.
- Everything ran as Docker containers on MeLi's internal Kubernetes platform.

---

### Globant — Contractor for JP Morgan Chase (Athena Trading Platform)
**Backend Software Developer** | Aug 2017 – Dec 2017
*.NET, AngularJS*

Athena trading platform at JP Morgan Chase.

- New payment workflow for the Athena platform.
- Extended SOA web services as internal REST APIs.
- Automated document validation for account creation.
- Dockerised local dev dependencies so the team had consistent environments.
- Increased test coverage and fixed bugs, working directly with product.

---

### Jalasoft
**Core Engineer** | Jul 2014 – Jul 2017
*Java, .NET, Angular 2*

- Led a migration transitioning legacy C++ desktop accounting software to a modern Spring Boot and Angular 2 architecture, contributing to both backend APIs and frontend.
- Developed an open-source Gradle plugin for Salesforce to streamline local development and CI workflows.

---

### IdeaSoft
**.NET Developer** | Sep 2012 – Apr 2014
*ASP.NET MVC, SQL Server*

- Built financial reporting web applications with ASP.NET MVC 3, Razor, and DevExpress, backed by SQL Server and Entity Framework.
- Built a testing framework for automated report comparison — effectively data-quality regression testing on financial figures.

---

### UMSS, University of San Simón — Cochabamba, Bolivia
**Java Programming Teaching Assistant** | Sep 2009 – Apr 2013

- Mentored students in data structures, dynamic programming, and recursion.
- Participated in ICPC (International Collegiate Programming Contest) programming contests.

---

## Education

### Master in Finance
**Universidad de San Andrés (UDESA)** — Buenos Aires, Argentina
Topics: asset management, equities and bonds, market analysis, capital structure, risk management, corporate finance.

### Degree in Systems Engineering
**Universidad Mayor de San Simón (UMSS)** — Cochabamba, Bolivia | 2007 – 2012
- ICPC programming contests — **1st place, 2012 South American Regional**.
- Teaching assistant in Java, data structures, and dynamic programming.

### AWS Certified Solutions Architect
**Linux Academy** — Online
Topics: Well-Architected Framework, VPC, Route 53, EC2, ECS, Lambda, API Gateway, S3.

---

## Projects

### AI Chat Assistant — [alex.ventulab.com](https://alex.ventulab.com)
Built an AI chat assistant for my portfolio site. Go REST API wrapping Ollama (Llama 3.1), deployed on a Kubernetes cluster (k3s) with Kustomize overlays for local and production environments, exposed via Cloudflare Tunnel. Includes rate limiting per IP, bot blocking, Prometheus metrics, OpenTelemetry tracing, and structured logging.

---

## Highlights

- **~30% cloud cost reduction** at Blaze — resource right-sizing and autoscaling tuning.
- **14+ years** in software engineering, **8 years** writing Go in production.
- **ICPC 1st place** — 2012 South American Regional.
- Standardised deployment for all backend teams at Blaze (monorepo + GitHub Actions + EKS).
- Automated loan contract compliance review at GoodLeap (Textract + rule engine across US jurisdictions).
- Mercado Pago — payment volume more than doubled YoY while I was on the settlement team.

---

## Contact & Availability

- **Email:** alex@ventulab.com
- **Phone:** (+54) 911 3403 4426
- **LinkedIn:** linkedin.com/in/alexventuraq
- **GitHub:** github.com/alexrv11
- **Website / Portfolio:** alex.ventulab.com
- **Location:** Buenos Aires, Argentina
- **Open to:** Remote — full-time, contract, or consulting.
