begin;
set local lock_timeout='5s';

create index bot_outbound_sending_lease_idx on public.bot_outbound(lease_until)
 where state='sending';
create index bot_inbox_processing_lease_idx on public.bot_inbox(lease_until)
 where state='processing';
create index bot_outbound_invalid_candidates_idx on public.bot_outbound(created_at)
 where state in ('pending','rejected');

commit;
