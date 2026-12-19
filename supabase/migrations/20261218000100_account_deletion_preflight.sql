create or replace function public.norie_deletion_preflight()
returns jsonb language plpgsql stable security definer set search_path = '' as $$
declare
  learner uuid := auth.uid();
begin
  if learner is null then raise exception 'Sign in required'; end if;
  if exists (select from norie_publication_private.scope_grants where user_id = learner)
     or exists (select from norie_publication_private.revisions where author_id = learner)
     or exists (select from norie_publication_private.approvals where reviewer_id = learner)
     or exists (select from norie_publication_private.registry_events where publisher_id = learner) then
    return jsonb_build_object('blocked', true);
  end if;
  return jsonb_build_object('blocked', false, 'paths', array(
    select name from storage.objects
    where bucket_id = 'study-sources' and split_part(name, '/', 1) = learner::text
    order by name limit 100
  ));
end;
$$;
revoke all on function public.norie_deletion_preflight() from public, anon;
grant execute on function public.norie_deletion_preflight() to authenticated;