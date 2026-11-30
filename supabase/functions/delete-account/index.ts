import "jsr:@supabase/functions-js/edge-runtime.d.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

// Permanently deletes the calling user's account and cloud data.
// Required by Google Play's account deletion policy.
//
// Order: storage objects first (no FK cascade), then auth.users. Every
// learner table references auth.users with ON DELETE CASCADE, so profile,
// progress, study sets, AI usage, economy and league rows go with it.
// Curriculum staff (author/reviewer/publisher) rows intentionally do not
// cascade; those accounts get a 409 and must be removed by an admin.

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
};

const studySourceBucket = "study-sources";

function reply(body: unknown, status = 200) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, "Content-Type": "application/json" },
  });
}

async function removeStorageFolder(
  admin: ReturnType<typeof createClient>,
  bucket: string,
  prefix: string,
): Promise<void> {
  // Walk the user's folder (nested one level deep at most in practice).
  const pending = [prefix];
  while (pending.length > 0) {
    const folder = pending.pop()!;
    for (;;) {
      const { data, error } = await admin.storage.from(bucket).list(folder, { limit: 100 });
      if (error) throw error;
      if (!data || data.length === 0) break;
      const files = data.filter((item) => item.id !== null).map((item) => `${folder}/${item.name}`);
      for (const sub of data.filter((item) => item.id === null)) pending.push(`${folder}/${sub.name}`);
      if (files.length === 0) break;
      const { error: removeError } = await admin.storage.from(bucket).remove(files);
      if (removeError) throw removeError;
      if (data.length < 100) break;
    }
  }
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: corsHeaders });
  if (req.method !== "POST") return reply({ error: "method_not_allowed" }, 405);

  const url = Deno.env.get("SUPABASE_URL");
  const anonKey = Deno.env.get("SUPABASE_ANON_KEY");
  const serviceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
  if (!url || !anonKey || !serviceKey) return reply({ error: "not_configured" }, 500);

  const authHeader = req.headers.get("Authorization") ?? "";
  if (!authHeader.startsWith("Bearer ")) return reply({ error: "not_signed_in" }, 401);

  const userClient = createClient(url, anonKey, {
    global: { headers: { Authorization: authHeader } },
    auth: { persistSession: false },
  });
  const { data: userData, error: userError } = await userClient.auth.getUser();
  const user = userData?.user;
  if (userError || !user) return reply({ error: "not_signed_in" }, 401);

  let body: { confirm?: unknown } = {};
  try {
    body = await req.json();
  } catch (_) {
    // fall through to the confirmation check
  }
  if (body.confirm !== "DELETE") return reply({ error: "confirmation_required" }, 400);

  const admin = createClient(url, serviceKey, { auth: { persistSession: false } });

  try {
    await removeStorageFolder(admin, studySourceBucket, user.id);
  } catch (error) {
    console.error("delete-account storage cleanup failed", error);
    return reply({ error: "storage_cleanup_failed" }, 500);
  }

  const { error: deleteError } = await admin.auth.admin.deleteUser(user.id);
  if (deleteError) {
    const message = `${deleteError.message ?? ""}`;
    if (/foreign key|violates/i.test(message)) {
      return reply({ error: "staff_account_requires_admin" }, 409);
    }
    console.error("delete-account auth delete failed", deleteError);
    return reply({ error: "delete_failed" }, 500);
  }

  return reply({ deleted: true });
});
