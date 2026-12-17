/// <reference path="./.sst/platform/config.d.ts" />

export default $config({
  app(input) {
    return {
      name: "portafolio-ventulab",
      removal: input?.stage === "production" ? "retain" : "remove",
      protect: ["production"].includes(input?.stage),
      home: "aws",
    };
  },
  async run() {
    const resendApiKey = new sst.Secret("RESEND_API_KEY");
    const resendFrom  = new sst.Secret("RESEND_FROM_EMAIL");
    const contactTo   = new sst.Secret("CONTACT_EMAIL");

    const agentApiUrl = $app.stage === "production"
      ? "https://alex-agent.arcadc.com"
      : "";

    new sst.aws.React("portafolio-ventulab", {
      domain: {
        name: "alex.ventulab.com",
        redirects: ["www.alex.ventulab.com"],
      },
      environment: {
        VITE_AGENT_API_URL: agentApiUrl,
      },
      link: [resendApiKey, resendFrom, contactTo],
    });
  },
});
