const tracks = [
  { slug: "saas-foundations", title: "SaaS Foundations", level: "Beginner" },
  { slug: "agent-builders", title: "Build Your First AI Agent", level: "Intermediate" },
  { slug: "secure-apis", title: "Secure APIs and Multi-tenancy", level: "Intermediate" },
];

export default function Academy() {
  return (
    <main>
      <h1>Academy</h1>
      <ul>
        {tracks.map((t) => (
          <li key={t.slug}>
            {t.title} ({t.level})
          </li>
        ))}
      </ul>
    </main>
  );
}
