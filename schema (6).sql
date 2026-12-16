-- Run once in Supabase > SQL Editor
create table settings(id int primary key default 1 check(id=1), data jsonb not null default '{}');
create table invitations(slug text primary key, name text not null, msg_en text, msg_hi text, photo text, created_at timestamptz default now());
create table rsvps(id bigserial primary key, slug text, name text not null check(char_length(name)<100),
  status text check(status in('yes','no','maybe')), guests int default 1 check(guests between 0 and 20), created_at timestamptz default now());
alter table settings enable row level security;
alter table invitations enable row level security;
alter table rsvps enable row level security;
create policy "public read settings" on settings for select using(true);
create policy "admin settings" on settings for all to authenticated using(true) with check(true);
create policy "admin invitations" on invitations for all to authenticated using(true) with check(true);
create policy "guest rsvp insert" on rsvps for insert to anon, authenticated with check(true);
create policy "admin rsvp read" on rsvps for select to authenticated using(true);
create policy "admin rsvp delete" on rsvps for delete to authenticated using(true);
-- guests can fetch ONLY the one invitation whose link they know (list stays private)
create function get_invitation(p_slug text) returns setof invitations language sql security definer set search_path=public as $$ select * from invitations where slug=p_slug $$;
grant execute on function get_invitation(text) to anon, authenticated;
insert into storage.buckets(id,name,public) values('photos','photos',true) on conflict do nothing;
create policy "photos public read" on storage.objects for select using(bucket_id='photos');
create policy "photos admin upload" on storage.objects for insert to authenticated with check(bucket_id='photos');
create policy "photos admin delete" on storage.objects for delete to authenticated using(bucket_id='photos');
