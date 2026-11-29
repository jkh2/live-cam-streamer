-- Anyone can submit any public, embeddable live stream; reviewers decide fit.
-- owner_attested is kept (default false) for a future "verified owner" badge.
alter table public.cam_submissions drop constraint if exists cam_submissions_owner_attested_check;
alter table public.cam_submissions alter column owner_attested drop not null;
alter table public.cam_submissions alter column owner_attested set default false;
