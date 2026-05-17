import { Activity, ShieldCheck, Target } from "lucide-react";

import { useAuthStore } from "./stores/authStore";

function App() {
  const role = useAuthStore((state) => state.role);

  return (
    <main className="min-h-screen bg-soft-gray text-ink">
      <section className="mx-auto flex min-h-screen w-full max-w-6xl flex-col justify-center px-6 py-10">
        <div className="mb-8 flex items-center gap-3">
          <div className="grid h-11 w-11 place-items-center rounded-lg bg-ink text-white">
            <Target size={24} aria-hidden="true" />
          </div>
          <div>
            <h1 className="text-3xl font-semibold tracking-normal">AtomQuest</h1>
            <p className="text-sm text-slate-600">Goal setting and tracking portal</p>
          </div>
        </div>

        <div className="grid gap-4 md:grid-cols-3">
          <div className="rounded-lg border border-slate-200 bg-white p-5 shadow-sm">
            <Target className="mb-4 text-success" size={24} aria-hidden="true" />
            <h2 className="mb-2 text-lg font-semibold">Employee Goals</h2>
            <p className="text-sm leading-6 text-slate-600">
              Draft, validate, and submit weighted goals for manager review.
            </p>
          </div>
          <div className="rounded-lg border border-slate-200 bg-white p-5 shadow-sm">
            <ShieldCheck className="mb-4 text-warning" size={24} aria-hidden="true" />
            <h2 className="mb-2 text-lg font-semibold">Manager Approval</h2>
            <p className="text-sm leading-6 text-slate-600">
              Approve, reject, and lock approved goals for quarterly tracking.
            </p>
          </div>
          <div className="rounded-lg border border-slate-200 bg-white p-5 shadow-sm">
            <Activity className="mb-4 text-danger" size={24} aria-hidden="true" />
            <h2 className="mb-2 text-lg font-semibold">Admin Visibility</h2>
            <p className="text-sm leading-6 text-slate-600">
              Track completion, audit changes, and export reports.
            </p>
          </div>
        </div>

        <p className="mt-8 text-sm text-slate-600">Current bootstrap role: {role ?? "not signed in"}</p>
      </section>
    </main>
  );
}

export default App;
