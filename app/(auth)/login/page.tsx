import { isDemoModeEnabled } from "@/lib/demo";
import { LoginForm } from "./login-form";

export const dynamic = "force-dynamic";

export default function LoginPage() {
  // SHOW_DEMO_LOGIN=1 adds a button that only fills in the seeded demo account's
  // credentials; sign-in itself still goes through real Supabase auth.
  return <LoginForm demo={isDemoModeEnabled()} fillDemo={process.env.SHOW_DEMO_LOGIN === "1"} />;
}
