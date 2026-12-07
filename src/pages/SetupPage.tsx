export default function SetupPage() {
  return (
    <div className="mx-auto max-w-lg p-6">
      <h1 className="mb-2 text-2xl font-black">Fast startklar</h1>
      <p className="text-muted">
        Es fehlt noch die Verbindung zu Supabase. Lege eine Datei <code className="text-white">.env.local</code> im Projektordner an:
      </p>
      <pre className="card mt-4 overflow-x-auto text-sm">{`VITE_SUPABASE_URL=https://<projekt>.supabase.co
VITE_SUPABASE_ANON_KEY=<anon-public-key>`}</pre>
      <p className="mt-4 text-sm text-muted">Die genauen Schritte stehen in der README.</p>
    </div>
  )
}
