#import "silver-dev-cv.typ": *

#show: cv.with(
  font-type: "PT Serif",
  continue-header: "false",
  name: "Alex Ventura Quiroz",
  address: "Buenos Aires, Argentina  ·  alex.ventura.quiroz@gmail.com  ·  (+54) 911-3403-4426",
  lastupdated: "false",
  pagecount: "false",
  date: "2026",
  contacts: (
    (text: "alex.ventulab.com",            link: "https://alex.ventulab.com"),
    (text: "linkedin.com/in/alexventuraq", link: "https://linkedin.com/in/alexventuraq"),
    (text: "github.com/alexrv11",          link: "https://github.com/alexrv11"),
  ),
)

// Spacing
#set list(spacing: 0.6em, body-indent: 1em)
#set par(leading: 0.65em)
#set text(size: 10pt)

// ─── SUMMARY ────────────────────────────────────────────────────────────────

#section("Summary")
#descript([
  Senior Software Engineer with 14+ years of experience, including 8 years working with Go, specializing in backend engineering, distributed systems, and cloud-native architectures across fintech, e-commerce, and online gaming.

  Extensive hands-on experience with Go, TypeScript, Node.js, AWS, Kubernetes, PostgreSQL, Redis, and Kafka, building high-volume transaction processing systems, event-driven microservices, payment integrations, and real-time platforms.

  Experienced in technical leadership, platform modernization, infrastructure optimization, and end-to-end product development. Combines engineering expertise with a strong understanding of business objectives, financial systems, and operational efficiency.

  Currently expanding hands-on experience in LLM integrations, AI-driven applications, and agentic architectures.
])
#sectionsep

// ─── SKILLS ─────────────────────────────────────────────────────────────────

#section("Skills")
#table(
  columns: (auto, 1fr),
  inset: (x: 6pt, y: 4pt),
  stroke: none,
  align: (left, left),
  text(10pt, weight: "bold")[Languages],        text(10pt)[Go (Golang), TypeScript, JavaScript, Java],
  text(10pt, weight: "bold")[Backend],           text(10pt)[Node.js, Express.js, GraphQL, gRPC, Spring Boot, Gin Gonic, Gorilla Mux, WebSockets],
  text(10pt, weight: "bold")[Cloud & Infra],     text(10pt)[AWS (EKS, EC2, Lambda, SQS, API Gateway, S3, CloudFront, Cognito, EventBridge), GCP (Cloud Run, GKE), Terraform, Kubernetes, Docker],
  text(10pt, weight: "bold")[CI/CD],             text(10pt)[GitHub Actions, GitLab CI, Jenkins, TravisCI, Codecov, Maven, Gradle],
  text(10pt, weight: "bold")[Observability],     text(10pt)[DataDog, New Relic, Prometheus, Kibana, Opsgenie, distributed tracing, SLOs],
  text(10pt, weight: "bold")[Data & Messaging],  text(10pt)[PostgreSQL, DynamoDB, MySQL, Redis, MongoDB, ElasticSearch, Oracle, Kafka, RabbitMQ, EventBridge],
  text(10pt, weight: "bold")[AI & Automation],   text(10pt)[OpenAI, Claude, Ollama, AWS Textract, Tesseract OCR],
)
#sectionsep

// ─── EXPERIENCE ─────────────────────────────────────────────────────────────

#section("Experience")

#job(
  position: "Open to Work — Studying & Building",
  company: "Independent",
  location: "Remote",
  date: "Jul 2026 – Present",
  description: [
    - Available and actively looking for my next role. Using this time to sharpen skills, earn certifications, and build side projects.
    - Built an AI chat assistant for my portfolio #link("https://alex.ventulab.com")[alex.ventulab.com]. Go REST API wrapping Ollama, deployed on a Kubernetes cluster (k3s). Includes rate limiting per IP, bot blocking, Prometheus metrics, OpenTelemetry tracing.
    - Claude Foundations — completed: Platform 101, Claude Code 101, Claude Code in Action, Intro to MCP, Intro to Cowork.
    - Claude Certified Architect – Foundations (Anthropic) — in progress.
    - Google Cloud Professional Agentic Architect — in progress.
    - AWS Solutions Architect – Associate — in progress.
  ],
)

#job(
  position: "Senior Product Software Engineer",
  company: "Blaze — Online Gaming Platform",
  location: "Remote",
  date: "Dec 2024 – Jun 2026",
  stack: "Go, TypeScript, Node.js, Reactjs, Nextjs, AWS EKS, Terraform, GitHub Actions, Kafka, PostgreSQL, Redis, DataDog, Docker, Drizzle ORM",
  description: [
    - Set up a monorepo and CI/CD with GitHub Actions + Terraform — Docker builds, containerised tests, deploy to EKS. Every backend team now ships the same way.
    - Started with an ethers.js MVP for Ethereum payments, then migrated to Fireblocks when we needed multi-currency support and proper key management.
    - Set up DataDog with SLOs and alerting across payment and game services.
    - Built real-time WebSocket features in React (chats, notifications, dashboards) and integrated REST APIs with React Query + server-side pagination.
    - Migrated legacy JS codebase to TypeScript and improve the code validation workflow.
    - Integrated third-party game providers, built payment pipelines in Go, and added KYC workflows.
    - Right-sized Kubernetes resource requests/limits and tuned autoscaling — cut cloud costs ~30%.
    - Built a WebSocket infrastructure in Go + Redis Cluster for distributed connection management and low-latency event delivery across server instances.
    - Added configurable retry strategies and failure handling to background jobs. Set up CloudWatch log retention to cut storage costs.
    - Leveraged AI coding tools Claude Code to accelerate feature delivery, generate boilerplate, write tests, and conduct code reviews across the Go and TypeScript codebase.
  ],
)

#job(
  position: "Senior Software Engineer/Technical Lead",
  company: "Kambda — Contractor for GoodLeap",
  location: "Remote",
  date: "Nov 2021 – Nov 2024",
  stack: "Node.js, NestJS, ReactJS, TypeScript, GraphQL, AWS (Lambda, DynamoDB, SQS, Textract, SST), Kafka, EventBridge, PostgreSQL, OpenSearch, Stripe",
  description: [
    - Technical lead — owned initiatives end to end: delivery, unblocking the team, and coordinating cross-company efforts.
    - Led the migration from a monolithic Node.js/GraphQL platform to domain-driven microservices — payments, event processing, document automation. Moved lower-traffic services to serverless (SST + TypeScript).
    - Stripe payment integration with webhooks (NestJS) and real-time WebSocket delivery. Handled out-of-order and duplicate webhooks so payment state stayed correct.
    - Kafka/EventBridge pipelines for service decoupling. CDC pipeline: DynamoDB writes streamed into OpenSearch for full-text search.
    - Built an internal back-office app in React for managing provider configs and auditing change history on loan offers.
    - AI-driven contract compliance pipeline with AWS Textract — extracted, normalised, and validated loan data against US state lending regulations. Replaced a manual review process, significantly reducing turnaround time.
    - PostgreSQL schema design and query tuning for origination and payment data. Indexing, EXPLAIN analysis, partitioning high-growth tables.
  ],
)

#job(
  position: "Senior Fullstack Developer",
  company: "Deviget — Contractor for HookArt (Virtual Gallery)",
  location: "Remote",
  date: "Oct 2020 – Oct 2021",
  stack: "Go, GraphQL, Solidity, ReactJS, ExpressJS, AWS EKS, RabbitMQ, Redis, Auth0, Dgraph, ElasticSearch, Docker",
  description: [
    - GraphQL API in Go with real-time subscriptions. Integrated Agora for video calls in virtual art exhibitions.
    - Ran the EKS infrastructure: deployments, service discovery, rolling releases. Dockerised the full stack for local dev.
    - Solidity smart contracts on Ethereum for a decentralised auction system. WalletConnect + 2FA for Web3 auth.
    - Migrated React SPA to SSR with ExpressJS/Razzle. RabbitMQ for async messaging, Redis for sessions.
    - Passwordless auth with Auth0 (magic links).
    - Data hydration services syncing relational records (artists, collectors, artwork) into Dgraph and OpenSearch for graph queries and search.
  ],
)

#job(
  position: "Software Developer",
  company: "Mercado Libre / Mercado Pago",
  location: "Buenos Aires, Argentina",
  date: "Aug 2018 – Sep 2020",
  stack: "Go, Java, Gin Gonic, Spring Boot, BigQuery, Oracle, Redshift, S3, Datadog, PayPal API",
  description: [
    - Transaction data pipelines in Go and Java — extracted from BigQuery, Oracle, and Redshift, transformed, streamed to S3. Millions of transactions for merchants and integrators.
    - Built a Go reverse proxy to handle traffic spikes on the reporting layer. Defined and tracked SLAs for report delivery.
    - Report generation pipeline with delivery via email, SFTP, and webhooks. Also built a Java SDK for internal platform connectivity that other teams adopted.
    - Migrated apps from Apache Grails to Go REST APIs with Gin.
    - PayPal integration — added PayPal as a checkout option in Mercado Pago and vice versa. Extended the reconciliation system to cover PayPal transactions.
    - Subscription service in Java for streaming platforms (HBO, Paramount+, Disney+).
    - Observability with DataDog: custom metrics, distributed tracing, SLIs/SLOs across merchant-facing services.
  ],
)

#sectionsep

// ─── EDUCATION ───────────────────────────────────────────────────────────────

#section("Education")

#education(
  institution: "Universidad de San Andrés (UDESA)",
  major: "Master in Finance",
  date: "Buenos Aires, Argentina",
  location: "",
  description: "",
)

#education(
  institution: "Universidad Mayor de San Simón (UMSS)",
  major: "Degree in Systems Engineering — ICPC 1st place, 2012 South American Regional",
  date: "Bolivia · 2007–2012",
  location: "",
  description: "",
)

#education(
  institution: "Anthropic",
  major: "Claude Certified — Claude Solutions Architect (in progress)",
  date: "2026",
  location: "",
  description: "",
)

#education(
  institution: "Amazon Web Services",
  major: "AWS Solutions Architect (in progress)",
  date: "2026",
  location: "",
  description: "",
)

#education(
  institution: "Google Cloud",
  major: "Professional Agentic Architect Certification (in progress)",
  date: "2026",
  location: "",
  description: "",
)

#sectionsep

