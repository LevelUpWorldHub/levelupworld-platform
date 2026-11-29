import type { ReactNode } from "react";

export const metadata = {
  title: "LevelUpWorld Academy",
  description: "Learn, build and fund your projects.",
};

export default function RootLayout({ children }: { children: ReactNode }) {
  return (
    <html lang="en">
      <body style={{ fontFamily: "system-ui, sans-serif", margin: 0, padding: "4vh 6vw" }}>
        <nav style={{ display: "flex", gap: 20, marginBottom: 32 }}>
          <a href="/">Home</a>
          <a href="/academy">Academy</a>
          <a href="/grants">Grants</a>
        </nav>
        {children}
      </body>
    </html>
  );
}
