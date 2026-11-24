import { useState } from "react";

const worksData = [
  {
    company: "Blaze",
    role: "Senior Backend Engineer",
    tech: "Go · TypeScript · Kubernetes · Terraform · AWS EKS",
    location: "Remote – Brazil",
    period: "Dec 2024 – Jun 2026",
    url: "https://blaze.com",
    highlights: [
      "Architected monorepo structure and CI/CD pipelines with GitHub Actions and Terraform, standardising deployment across all backend teams on EKS.",
      "Built cryptocurrency payment infrastructure — migrated from ethers.js MVP to Fireblocks for multi-currency support with enterprise-grade key management.",
      "Right-sized AWS/Kubernetes resources and tuned autoscaling, cutting cloud costs by 30% with no loss of headroom.",
      "Established observability standards with DataDog and New Relic — defined SLOs and alert thresholds across payment and game services.",
      "Led Node.js → TypeScript migration with Drizzle ORM; integrated third-party game providers and scaled payment pipelines.",
      "Architected real-time WebSocket infrastructure using Go and Redis Cluster for distributed connection management and low-latency event delivery.",
      "Implemented KYC compliance flows and configurable retry strategies with CloudWatch log retention for background job reliability.",
    ],
    tags: ["Go", "TypeScript", "Kubernetes", "Terraform", "AWS EKS", "Fireblocks", "DataDog"],
  },
  {
    company: "Kambda – Contractor for GoodLeap",
    role: "Senior Backend Engineer",
    tech: "Go · Kafka · PostgreSQL · EventBridge · AWS Serverless",
    location: "Remote – United States",
    period: "Nov 2021 – Nov 2024",
    url: "https://goodleap.com",
    highlights: [
      "Led migration from monolith to Domain-Driven microservices — owned payments, event processing, and document automation domains.",
      "Built Stripe payment integrations with idempotent webhook processing and real-time WebSocket delivery to web clients.",
      "Implemented event-driven pipelines with Kafka and EventBridge; built a CDC pipeline streaming DynamoDB writes into OpenSearch.",
      "Automated contract compliance with AWS Textract — extraction, normalisation, and rule-based validation against US state-level lending regulations.",
      "Optimised PostgreSQL schemas for loan origination data; used AWS SST with TypeScript for cost-efficient serverless services.",
      "Defined and monitored SLOs for payment and notification services in DataDog, ensuring reliability targets across the platform.",
    ],
    tags: ["Go", "Kafka", "PostgreSQL", "EventBridge", "AWS Textract", "DynamoDB", "Stripe"],
  },
  {
    company: "Deviget – Contractor for HookArt",
    role: "Senior Backend Developer",
    tech: "Go · GraphQL · RabbitMQ · Kubernetes · Redis",
    location: "Remote – United States",
    period: "Oct 2020 – Oct 2021",
    url: "https://hookart.io",
    highlights: [
      "Built core GraphQL API in Go with real-time subscriptions and Agora video integration for virtual art exhibitions.",
      "Managed Kubernetes (EKS) infrastructure — deployments, service discovery, resource limits, and rolling releases.",
      "Deployed Solidity smart contracts on Ethereum for a decentralised auction system; integrated WalletConnect with 2FA for Web3 auth.",
      "Built event-driven image processing pipeline in Go, decoupling transcoding latency from the upload request path.",
      "Implemented passwordless authentication via Auth0 magic links with session state managed in Redis.",
    ],
    tags: ["Go", "GraphQL", "RabbitMQ", "Redis", "Kubernetes", "Solidity", "Web3"],
  },
  {
    company: "Mercado Libre / Mercado Pago",
    role: "Software Developer",
    tech: "Go · Java · Kafka · BigQuery · Redshift",
    location: "Buenos Aires, Argentina",
    period: "Aug 2018 – Sep 2020",
    url: "https://mercadolibre.com",
    highlights: [
      "Built transaction data pipelines in Go and Java for merchant settlement — extracted from BigQuery, Oracle, and Redshift, streamed to S3 handling millions of payment transactions.",
      "Implemented a Go reverse proxy to absorb high-traffic reporting access patterns; defined and tracked SLAs for report delivery.",
      "Designed end-to-end report delivery pipeline with automated distribution via email, SFTP, and webhooks for external merchants.",
      "Integrated PayPal into Mercado Pago's checkout flow and extended reconciliation reporting to support cross-platform transactions.",
      "Developed a Java SDK for internal platform connectivity, adopted by other engineering teams.",
    ],
    tags: ["Go", "Java", "Kafka", "BigQuery", "Redshift", "S3", "Kubernetes"],
  },
  {
    company: "Globant – JP Morgan Chase",
    role: "Backend Software Developer",
    tech: ".NET · AngularJS · SOA",
    location: "Buenos Aires, Argentina",
    period: "Aug 2017 – Dec 2017",
    highlights: [
      "Developed a complete payment workflow for the Athena trading platform in a regulated financial environment.",
      "Extended SOA web services as internal REST APIs; automated document validation for account creation flows.",
      "Improved code quality through test coverage increases and bug fixes, working directly with product management.",
    ],
    tags: [".NET", "AngularJS", "REST", "SOA", "Athena"],
  },
];

function WorkCard({
  company,
  role,
  tech,
  location,
  period,
  url,
  highlights,
  tags,
  isLast,
}: (typeof worksData)[0] & { isLast: boolean }) {
  const [expanded, setExpanded] = useState(false);

  return (
    <div className="relative flex gap-6 group">
      {/* Timeline line */}
      <div className="flex flex-col items-center">
        <div
          className="w-3 h-3 rounded-full mt-1.5 flex-shrink-0 ring-2 ring-offset-2"
          style={{
            background: "var(--color-brand)",
            "--tw-ring-color": "var(--color-brand)",
            "--tw-ring-offset-color": "var(--color-bg)",
          } as React.CSSProperties}
        />
        {!isLast && (
          <div className="w-0.5 flex-1 mt-1" style={{ background: "var(--color-border)" }} />
        )}
      </div>

      {/* Card */}
      <div className="mb-10 flex-1 pb-2">
        <div
          className="rounded-xl p-6 border transition-shadow duration-200"
          style={{
            background: "var(--color-surface)",
            borderColor: "var(--color-border)",
            boxShadow: "var(--shadow-sm)",
          }}
          onMouseEnter={(e) => {
            (e.currentTarget as HTMLElement).style.borderColor = "var(--color-brand)";
            (e.currentTarget as HTMLElement).style.boxShadow = "var(--shadow-md)";
          }}
          onMouseLeave={(e) => {
            (e.currentTarget as HTMLElement).style.borderColor = "var(--color-border)";
            (e.currentTarget as HTMLElement).style.boxShadow = "var(--shadow-sm)";
          }}
        >
          <div className="flex flex-col sm:flex-row sm:items-start sm:justify-between gap-1 mb-1">
            <div>
              {url ? (
                <a
                  href={url}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="text-xl font-bold transition-colors"
                  style={{ color: "var(--color-text)", fontFamily: "var(--font-display)" }}
                  onMouseEnter={(e) => { (e.currentTarget as HTMLElement).style.color = "var(--color-brand-text)"; }}
                  onMouseLeave={(e) => { (e.currentTarget as HTMLElement).style.color = "var(--color-text)"; }}
                >
                  {company}
                </a>
              ) : (
                <h3
                  className="text-xl font-bold"
                  style={{ color: "var(--color-text)", fontFamily: "var(--font-display)" }}
                >
                  {company}
                </h3>
              )}
              <p className="font-semibold text-sm mt-0.5" style={{ color: "var(--color-brand-text)" }}>
                {role}
              </p>
            </div>
            <div className="text-right text-sm flex-shrink-0" style={{ color: "var(--color-text-muted)" }}>
              <p className="font-medium">{period}</p>
              <p>{location}</p>
            </div>
          </div>

          <p
            className="text-xs italic mb-4"
            style={{ color: "var(--color-text-muted)", fontFamily: "var(--font-mono)" }}
          >
            {tech}
          </p>

          <ul className="space-y-1.5 text-sm" style={{ color: "var(--color-text)" }}>
            {(expanded ? highlights : highlights.slice(0, 3)).map((h, i) => (
              <li key={i} className="flex items-start gap-2">
                <span className="mt-1 flex-shrink-0" style={{ color: "var(--color-brand)" }}>▸</span>
                <span>{h}</span>
              </li>
            ))}
          </ul>

          {highlights.length > 3 && (
            <button
              onClick={() => setExpanded(!expanded)}
              className="mt-3 text-xs font-medium transition-colors"
              style={{ color: "var(--color-brand-text)" }}
              onMouseEnter={(e) => { (e.currentTarget as HTMLElement).style.color = "var(--color-brand)"; }}
              onMouseLeave={(e) => { (e.currentTarget as HTMLElement).style.color = "var(--color-brand-text)"; }}
            >
              {expanded ? "Show less ↑" : `Show ${highlights.length - 3} more ↓`}
            </button>
          )}

          <div className="flex flex-wrap gap-2 mt-4">
            {tags.map((tag) => (
              <span
                key={tag}
                className="text-xs px-2.5 py-1 rounded-full font-medium uppercase tracking-[0.12em]"
                style={{
                  background: "var(--color-brand-soft)",
                  color: "var(--color-brand-text)",
                  fontFamily: "var(--font-mono)",
                }}
              >
                {tag}
              </span>
            ))}
          </div>
        </div>
      </div>
    </div>
  );
}

export default function Works() {
  return (
    <section className="mx-auto max-w-3xl px-6 py-12">
      <p
        className="text-xs font-bold tracking-widest uppercase mb-2"
        style={{ color: "var(--color-brand-text)", fontFamily: "var(--font-mono)" }}
      >
        // Work Experience
      </p>
      <h2
        className="text-3xl font-bold mb-2"
        style={{ fontFamily: "var(--font-display)", color: "var(--color-text)" }}
      >
        Work Experience
      </h2>
      <p className="mb-10 text-sm" style={{ color: "var(--color-text-muted)" }}>
        14+ years building production systems across fintech, gaming, and e-commerce.
      </p>
      <div>
        {worksData.map((work, idx) => (
          <WorkCard
            key={idx}
            {...work}
            isLast={idx === worksData.length - 1}
          />
        ))}
      </div>
    </section>
  );
}
