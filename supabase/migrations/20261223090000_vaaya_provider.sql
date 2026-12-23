-- Opt-in only: shared educational use requires separate provider permission.
insert into public.ai_provider_registry
  (provider_key, display_name, enabled, priority, provider_class, capabilities)
values
  ('vaaya', 'Vaaya', false, 50, 'cloud',
   '{"text":true,"files":false,"images":false,"structured_output":false,"free_tier":true}'::jsonb)
on conflict (provider_key) do nothing;
