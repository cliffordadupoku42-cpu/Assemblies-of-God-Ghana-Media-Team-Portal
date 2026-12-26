create or replace function public.can_manage_church(target_church text,target_region text)
returns boolean
language sql
stable
security definer
set search_path=public
as $$
select exists (
    select 1
    from public.profiles p
    where p.id = auth.uid()
    and (
        p.role = 'national_admin'
        or (
            p.role = 'executive'
            and (
                (p.church_scope is not null and p.church_scope = target_church)
                or
                (p.region_scope is not null and p.region_scope = target_region)
            )
        )
    )
);
$$;