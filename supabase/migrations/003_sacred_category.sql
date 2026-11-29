-- Add the "sacred" category (houses of worship and holy sites, every faith welcome).
alter table public.cam_submissions drop constraint if exists cam_submissions_category_check;
alter table public.cam_submissions add constraint cam_submissions_category_check
  check (category in ('city','nature','wildlife','beach','port','mountain','rail','aviation','sky','underwater','sacred'));
