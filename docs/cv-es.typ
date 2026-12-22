#import "silver-dev-cv.typ": *

#show: cv.with(
  font-type: "PT Serif",
  continue-header: "false",
  name: "Alex Ventura Quiroz",
  address: "Cochabamba, Bolivia  ·  alex.ventura.quiroz@gmail.com  ·  (+591) 67455012",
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

// ─── RESUMEN ─────────────────────────────────────────────────────────────────

#section("Resumen")
#descript([
  Ingeniero de Software Senior con más de 14 años de experiencia, incluyendo 8 años trabajando con Go, especializado en ingeniería backend, sistemas distribuidos y arquitecturas cloud-native en fintech, e-commerce y gaming online.

  Amplia experiencia práctica con Go, TypeScript, Node.js, AWS, Kubernetes, PostgreSQL, Redis y Kafka, construyendo sistemas de procesamiento de transacciones de alto volumen, microservicios event-driven, integraciones de pagos y plataformas en tiempo real.

  Experiencia en liderazgo técnico, modernización de plataformas, optimización de infraestructura y desarrollo de productos end-to-end. Combina expertise en ingeniería con sólida comprensión de objetivos de negocio, sistemas financieros y eficiencia operativa.

  Actualmente ampliando experiencia práctica en integraciones con LLMs, aplicaciones impulsadas por IA y arquitecturas de agentes.
])
#sectionsep

// ─── HABILIDADES ─────────────────────────────────────────────────────────────

#section("Habilidades")
#table(
  columns: (auto, 1fr),
  inset: (x: 6pt, y: 4pt),
  stroke: none,
  align: (left, left),
  text(10pt, weight: "bold")[Lenguajes],           text(10pt)[Go (Golang), TypeScript, JavaScript, Java],
  text(10pt, weight: "bold")[Backend],              text(10pt)[Node.js, Express.js, GraphQL, gRPC, Spring Boot, Gin Gonic, Gorilla Mux, WebSockets],
  text(10pt, weight: "bold")[Nube e Infra],         text(10pt)[AWS (EKS, EC2, Lambda, SQS, API Gateway, S3, CloudFront, Cognito, EventBridge), GCP (Cloud Run, GKE), Terraform, Kubernetes, Docker],
  text(10pt, weight: "bold")[CI/CD],                text(10pt)[GitHub Actions, GitLab CI, Arquitectura monorepo, Jenkins, TravisCI, Codecov, Maven, Gradle],
  text(10pt, weight: "bold")[Observabilidad],       text(10pt)[DataDog, New Relic, Prometheus, Kibana, Opsgenie, rastreo distribuido, SLOs],
  text(10pt, weight: "bold")[Datos y Mensajería],   text(10pt)[PostgreSQL, DynamoDB, MySQL, Redis, MongoDB, ElasticSearch, Oracle, Kafka, RabbitMQ, EventBridge],
  text(10pt, weight: "bold")[IA y Automatización],  text(10pt)[OpenAI, Claude, Ollama, AWS Textract, Tesseract OCR],
)
#sectionsep

// ─── EXPERIENCIA ─────────────────────────────────────────────────────────────

#section("Experiencia")

#job(
  position: "Disponible — Estudiando y Construyendo",
  company: "Independiente",
  location: "Remoto",
  date: "Jul 2026 – Presente",
  description: [
    - Disponible y buscando activamente mi próximo rol. Usando este tiempo para perfeccionar habilidades, obtener certificaciones y construir proyectos personales.
    - Construí un asistente de chat con IA para mi portafolio #link("https://alex.ventulab.com")[alex.ventulab.com]. API REST en Go envolviendo Ollama, desplegada en un clúster Kubernetes (k3s). Incluye rate limiting por IP, bloqueo de bots, métricas Prometheus y trazabilidad OpenTelemetry.
    - Claude Foundations — completado: Platform 101, Claude Code 101, Claude Code in Action, Intro to MCP, Intro to Cowork.
    - Claude Certified Architect – Foundations (Anthropic) — en progreso.
    - Google Cloud Professional Agentic Architect — en progreso.
    - AWS Solutions Architect – Associate — en progreso.
  ],
)

#job(
  position: "Ingeniero de Software Senior de Producto",
  company: "Blaze — Plataforma de Gaming Online",
  location: "Remoto",
  date: "Dic 2024 – Jun 2026",
  stack: "Go, TypeScript, Node.js, Reactjs, Nextjs, AWS EKS, Terraform, GitHub Actions, Kafka, PostgreSQL, Redis, DataDog, Docker, Drizzle ORM",
  description: [
    - Configuré monorepo y CI/CD con GitHub Actions + Terraform — builds Docker, tests containerizados, deploy a EKS. Todos los equipos backend ahora despliegan de la misma forma.
    - Comencé con un MVP en ethers.js para pagos con Ethereum, luego migré a Fireblocks cuando necesitamos soporte multi-moneda y gestión de claves adecuada.
    - Configuré DataDog con SLOs y alertas en servicios de pagos y juegos.
    - Construí funcionalidades en tiempo real con WebSocket en React (chats, notificaciones, dashboards) e integré APIs REST con React Query + paginación server-side.
    - Migré codebase legacy JS a TypeScript y mejoré el flujo de validación de código.
    - Integré proveedores de juegos de terceros, construí pipelines de pagos en Go y agregué flujos de KYC.
    - Optimicé requests/limits de recursos en Kubernetes y ajusté autoescalado — reduciendo costos de nube ~30%.
    - Construí infraestructura WebSocket en Go + Redis Cluster para gestión distribuida de conexiones y entrega de eventos de baja latencia entre instancias de servidor.
    - Agregué estrategias de reintentos configurables y manejo de fallos a trabajos en segundo plano. Configuré retención de logs en CloudWatch para reducir costos de almacenamiento.
    - Aproveché herramientas de codificación con IA (Claude Code) para acelerar la entrega de funcionalidades, generar boilerplate, escribir tests y realizar code reviews en el codebase de Go y TypeScript.
  ],
)

#job(
  position: "Ingeniero de Software Senior y Líder Técnico",
  company: "Kambda — Contratista para GoodLeap",
  location: "Remoto",
  date: "Nov 2021 – Nov 2024",
  stack: "Node.js, NestJS, ReactJS, TypeScript, GraphQL, AWS (Lambda, DynamoDB, SQS, Textract, SST), Kafka, EventBridge, PostgreSQL, OpenSearch, Stripe",
  description: [
    - Como líder técnico, fui responsable de iniciativas de principio a fin: entrega, eliminación de bloqueos y coordinación con el equipo, incluyendo iniciativas transversales entre empresas.
    - Lideré la modernización de una plataforma monolítica de préstamos Node.js/GraphQL hacia una arquitectura de microservicios basada en DDD, siendo responsable de dominios críticos como pagos, procesamiento de eventos y automatización de documentos, adoptando soluciones serverless para configuraciones de clientes, opciones de préstamos y ofertas personalizadas.
    - Desarrollé integraciones con Stripe y un servicio de notificaciones basado en webhooks con NestJS, con entrega en tiempo real vía WebSocket.
    - Implementé pipelines de Kafka/EventBridge y un pipeline CDC de DynamoDB→OpenSearch.
    - Desarrollé una aplicación interna de back-office en ReactJS que permitió a los equipos de operaciones gestionar configuraciones de proveedores y auditar el historial de cambios de ofertas de préstamos, mejorando la trazabilidad.
    - Lideré de extremo a extremo el diseño e implementación de un pipeline automatizado de cumplimiento contractual con AWS Textract, extrayendo, normalizando y validando datos de contratos de préstamos contra regulaciones crediticias estatales de EE.UU.
    - Optimicé esquemas de PostgreSQL para datos de originación de préstamos y procesamiento de pagos, mejorando la organización de datos y la eficiencia de consultas. Utilicé AWS SST con TypeScript para diseñar y desplegar servicios serverless eficientes en costos.
  ],
)

#job(
  position: "Desarrollador Backend Senior",
  company: "Deviget — Contratista para HookArt (Galería Virtual)",
  location: "Remoto",
  date: "Oct 2020 – Oct 2021",
  stack: "Go, GraphQL, Solidity, ReactJS, ExpressJS, AWS EKS, RabbitMQ, Redis, Auth0, Dgraph, OpenSearch, Docker",
  description: [
    - Construí la API principal en GraphQL con Go, con suscripciones en tiempo real y streaming de video con Agora para exposiciones de arte virtuales.
    - Gestioné la infraestructura EKS; contenerizé todo el stack para desarrollo local.
    - Desplegué contratos inteligentes en Solidity para subastas descentralizadas; integré WalletConnect + 2FA para autenticación Web3.
    - Migré una SPA React a SSR con ExpressJS/Razzle; usé RabbitMQ y Redis para mensajería asíncrona y sesiones.
    - Implementé autenticación sin contraseña usando Auth0, permitiendo inicio de sesión seguro y fluido sin credenciales tradicionales.
    - Desarrollé servicios de seed e hidratación de datos para sincronizar registros de base de datos relacional de artistas, coleccionistas, seguidores y obras de arte con Dgraph y OpenSearch, posibilitando relaciones basadas en grafos y búsqueda eficiente.
  ],
)

#job(
  position: "Desarrollador de Software",
  company: "Mercado Libre / Mercado Pago",
  location: "Buenos Aires, Argentina",
  date: "Ago 2018 – Sep 2020",
  stack: "Go, Java, Gin Gonic, Spring Boot, BigQuery, Oracle, Redshift, S3, Datadog, PayPal API",
  description: [
    - Construí pipelines de datos en Go/Java para liquidación de comercios: extracción desde BigQuery/Oracle/Redshift, streaming a S3 — millones de transacciones.
    - Implementé un proxy inverso en Go para manejar alta carga de reportes; definí y monitoreé SLAs para la entrega de reportes.
    - Diseñé un pipeline de entrega de reportes (email, SFTP, webhooks); desarrollé un SDK en Java adoptado por otros equipos.
    - Migré aplicaciones del framework Apache Grails a APIs RESTful construidas con Golang y el framework web Gin-Gonic.
    - Integré PayPal en el flujo de checkout de pagos de Mercado Pago y habilité Mercado Pago como opción de pago dentro del proceso de checkout de PayPal. Extendí el sistema de reportes de conciliación de pagos para soportar transacciones de PayPal, asegurando un seguimiento preciso de transacciones y conciliación financiera en ambas plataformas de pago.
    - Desarrollé un servicio de gestión de suscripciones usando Java y APIs RESTful, permitiendo a los usuarios suscribirse a plataformas de streaming como HBO, Paramount+ y Disney+.
    - Diseñé e implementé estrategias de observabilidad usando Datadog, estableciendo métricas personalizadas, trazabilidad distribuida e indicadores de nivel de servicio (SLIs) para definir y monitorear SLAs y SLOs, asegurando confiabilidad y rendimiento en servicios orientados a comercios.
  ],
)


#job(
  position: "Desarrollador Backend de Software",
  company: "Banco Galicia",
  location: "Buenos Aires, Argentina",
  date: "Feb 2018 – Ago 2018",
  stack: "C#, ASP.NET, REST APIs, SOA Web Services, Java, Nodejs",
  description: [
    - Construí suites de pruebas unitarias e integración con MSTest, alcanzando 85% de cobertura de código en módulos bancarios críticos y reduciendo defectos de regresión antes de cada lanzamiento.
    - Expuse servicios SOA (SOAP/WCF) existentes como APIs RESTful internas, apoyando la transición del banco hacia una arquitectura de microservicios y permitiendo a otros equipos reutilizar funcionalidades centrales de trading.
  ],
)

#job(
  position: "Desarrollador Backend de Software",
  company: "Globant — Contratista para JP Morgan Chase (Athena)",
  location: "Buenos Aires, Argentina",
  date: "Ago 2017 – Dic 2017",
  stack: "C#, ASP.NET MVC, REST APIs, SOA Web Services",
  description: [
    - Migré una aplicación de escritorio de trading a una aplicación web ASP.NET MVC con C\# en la plataforma de trading Athena.
    - Extendí servicios web SOA como APIs REST internas; automaticé la validación de documentos para flujos de creación de cuentas.
    - Mejoré la calidad del código mediante mayor cobertura de pruebas y corrección de errores.
  ],
)

#job(
  position: "Ingeniero Core",
  company: "Jalasoft",
  location: "Cochabamba, Bolivia",
  date: "Jul 2014 – Jul 2017",
  stack: ".NET, Spring Boot, Angular, Gradle, Salesforce, C++",
  description: [
    - Lideré la migración de un sistema contable de escritorio en C++ (legacy) a una arquitectura web moderna usando .NET, Spring Boot y Angular, modernizando los flujos de trabajo del negocio y mejorando la mantenibilidad y escalabilidad.
    - Desarrollé un plugin open-source de Gradle para Salesforce para optimizar el desarrollo local y los flujos de CI.
  ],
)

#job(
  position: "Desarrollador .NET",
  company: "IdeaSoft",
  location: "Cochabamba, Bolivia",
  date: "Sep 2012 – Abr 2014",
  stack: "ASP.NET MVC 3, Razor, DevExpress, SQL Server, Entity Framework",
  description: [
    - Construí aplicaciones web de reportes financieros con ASP.NET MVC 3, Razor y DevExpress respaldadas por SQL Server y Entity Framework.
    - Desarrollé un framework de pruebas para comparación automatizada de reportes — pruebas de regresión de calidad de datos en cifras financieras.
  ],
)

#sectionsep

// ─── EDUCACIÓN ───────────────────────────────────────────────────────────────

#section("Educación")

#education(
  institution: "Universidad de San Andrés (UDESA)",
  major: "Maestría en Finanzas",
  date: "Buenos Aires, Argentina",
  location: "",
  description: "",
)

#education(
  institution: "Universidad Mayor de San Simón (UMSS)",
  major: "Licenciatura en Ingeniería de Sistemas — ICPC 1er lugar, Regional Sudamericana 2012",
  date: "Bolivia · 2007–2012",
  location: "",
  description: "",
)

#education(
  institution: "Anthropic",
  major: "Claude Certified — Claude Solutions Architect (en progreso)",
  date: "2026",
  location: "",
  description: "",
)

#education(
  institution: "Amazon Web Services",
  major: "AWS Solutions Architect (en progreso)",
  date: "2026",
  location: "",
  description: "",
)

#education(
  institution: "Google Cloud",
  major: "Professional Agentic Architect Certification (en progreso)",
  date: "2026",
  location: "",
  description: "",
)

#sectionsep
