import { createClient } from 'npm:@supabase/supabase-js@2';
import { deleteOwnAccount } from './deletion.ts';

const headers = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
  'Access-Control-Allow-Methods': 'POST, OPTIONS',
};

function reply(status: number) {
  return Response.json({ deleted: status === 200 }, { status, headers });
}

Deno.serve(async request => {
  if (request.method === 'OPTIONS') return new Response(null, { headers });
  if (request.method !== 'POST') return reply(405);
  if (Deno.env.get('NORIE_ACCOUNT_DELETION') !== 'true') return reply(503);
  const authorization = request.headers.get('Authorization');
  if (!authorization) return reply(401);
  try {
    const url = Deno.env.get('SUPABASE_URL');
    const publicKey = Deno.env.get('SUPABASE_ANON_KEY');
    const serviceKey = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY');
    if (!url || !publicKey || !serviceKey) return reply(503);
    const caller = createClient(url, publicKey, {
      global: { headers: { Authorization: authorization } },
      auth: { persistSession: false },
    });
    const { data: { user }, error } = await caller.auth.getUser();
    if (error || !user) return reply(401);
    const body = await request.json().catch(() => null);
    const admin = createClient(url, serviceKey, {
      auth: { persistSession: false },
    });
    return reply(await deleteOwnAccount(user.id, body, {
      async inspect() {
        const { data, error } = await caller.rpc('norie_deletion_preflight');
        if (error) throw error;
        return data;
      },
      async remove(paths) {
        const { error } = await caller.storage.from('study-sources').remove(paths);
        if (error) throw error;
      },
      async close() {
        const { error } = await admin.auth.admin.deleteUser(user.id);
        if (error) throw error;
      },
    }));
  } catch {
    return reply(500);
  }
});