-- Wedding card details, admin access, guest replies, and media storage.

create table public.admins (
  user_id uuid primary key references auth.users (id) on delete cascade,
  created_at timestamptz not null default now()
);
alter table public.admins enable row level security;
-- No policies: only the service role (and is_admin below) can read it.

create or replace function public.is_admin()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (select 1 from public.admins where user_id = (select auth.uid()));
$$;
revoke all on function public.is_admin() from public;
grant execute on function public.is_admin() to anon, authenticated;

-- Single-row table holding the card's WEDDING settings as JSON.
create table public.wedding (
  id smallint primary key default 1 check (id = 1),
  details jsonb not null default '{}'::jsonb check (jsonb_typeof(details) = 'object'),
  updated_at timestamptz not null default now()
);
alter table public.wedding enable row level security;

create policy "Anyone can read the wedding details"
  on public.wedding for select to anon, authenticated using (true);
create policy "Admins can add the wedding details"
  on public.wedding for insert to authenticated with check ((select public.is_admin()));
create policy "Admins can update the wedding details"
  on public.wedding for update to authenticated
  using ((select public.is_admin())) with check ((select public.is_admin()));

create or replace function public.touch_updated_at()
returns trigger language plpgsql set search_path = '' as $$
begin new.updated_at = now(); return new; end;
$$;
create trigger wedding_touch before update on public.wedding
  for each row execute function public.touch_updated_at();

-- Guest RSVPs: guests can submit, only admins can read or delete.
create table public.rsvps (
  id bigint generated always as identity primary key,
  name text not null check (char_length(btrim(name)) between 1 and 80),
  attending boolean not null,
  created_at timestamptz not null default now()
);
alter table public.rsvps enable row level security;

create policy "Guests can send an RSVP"
  on public.rsvps for insert to anon, authenticated with check (true);
create policy "Admins can read RSVPs"
  on public.rsvps for select to authenticated using ((select public.is_admin()));
create policy "Admins can delete RSVPs"
  on public.rsvps for delete to authenticated using ((select public.is_admin()));

-- Guestbook wishes: guests can submit and read; only admins can delete.
create table public.wishes (
  id bigint generated always as identity primary key,
  name text not null check (char_length(btrim(name)) between 1 and 80),
  message text not null check (char_length(btrim(message)) between 1 and 1000),
  created_at timestamptz not null default now()
);
alter table public.wishes enable row level security;

create policy "Guests can leave a wish"
  on public.wishes for insert to anon, authenticated with check (true);
create policy "Anyone can read wishes"
  on public.wishes for select to anon, authenticated using (true);
create policy "Admins can delete wishes"
  on public.wishes for delete to authenticated using ((select public.is_admin()));

-- Only expose what each role needs.
revoke all on public.admins from anon, authenticated;
revoke all on public.wedding, public.rsvps, public.wishes from anon, authenticated;
grant select on public.wedding to anon, authenticated;
grant insert, update on public.wedding to authenticated;
grant insert (name, attending) on public.rsvps to anon, authenticated;
grant select, delete on public.rsvps to authenticated;
grant insert (name, message) on public.wishes to anon, authenticated;
grant select on public.wishes to anon, authenticated;
grant delete on public.wishes to authenticated;

-- Public photo and music storage; only admins can change it.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'wedding-media', 'wedding-media', true, 26214400,
  array['image/jpeg', 'image/png', 'image/webp', 'image/gif', 'image/avif',
        'audio/mpeg', 'audio/mp4', 'audio/aac', 'audio/ogg', 'audio/wav', 'audio/webm', 'audio/x-m4a']
)
on conflict (id) do nothing;

create policy "Admins can upload wedding media"
  on storage.objects for insert to authenticated
  with check (bucket_id = 'wedding-media' and (select public.is_admin()));
create policy "Admins can update wedding media"
  on storage.objects for update to authenticated
  using (bucket_id = 'wedding-media' and (select public.is_admin()))
  with check (bucket_id = 'wedding-media' and (select public.is_admin()));
create policy "Admins can delete wedding media"
  on storage.objects for delete to authenticated
  using (bucket_id = 'wedding-media' and (select public.is_admin()));
create policy "Admins can list wedding media"
  on storage.objects for select to authenticated
  using (bucket_id = 'wedding-media' and (select public.is_admin()));

-- Start from the card's sample details.
insert into public.wedding (id, details) values (1, $json${
  "preview": true,
  "names": ["Name One", "Name Two"],
  "timeZone": "Asia/Kolkata",
  "inviteLine": "Together with our families,\nwe invite you to our wedding",
  "ceremony": {"starts": "2027-10-23T16:30:00+05:30", "venue": "[Ceremony venue]", "address": "[Street address, city]", "map": ""},
  "reception": {"starts": "2027-10-23T18:30:00+05:30", "ends": "2027-10-23T22:00:00+05:30", "venue": "[Reception venue]", "address": "[Street address, city]", "map": ""},
  "dressCode": "[Dress code]",
  "dressColors": [{"color": "#4b3a5e", "name": "Plum"}, {"color": "#9a7fb4", "name": "Lilac"}, {"color": "#efe6f3", "name": "Lavender mist"}],
  "schedule": [["16:30", "Wedding ceremony", "rings"], ["18:30", "Reception begins", "glasses"], ["19:30", "Dinner and toasts", "cake"], ["21:00", "First dance", "music"]],
  "envelopePhotos": {
    "back": {"src": "photos/envelope-sample-back.jpg", "alt": "An orange-and-white cat by a window"},
    "front": {"src": "photos/envelope-sample-front.jpg", "alt": "A gray kitten looking up"}
  },
  "photos": [],
  "rsvpUrl": "",
  "guestbookUrl": "",
  "replyEmail": "",
  "music": "",
  "giftNote": "Having you there is the gift we’re most looking forward to.",
  "closingNote": "Your presence would be the greatest gift we could receive!"
}$json$::jsonb)
on conflict (id) do nothing;
