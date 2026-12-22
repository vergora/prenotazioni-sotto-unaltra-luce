-- Eseguire UNA SOLA VOLTA su un nuovo progetto Supabase. Non contiene dati reali.
begin;
create schema luce;
revoke all on schema luce from public, anon, authenticated;
create table luce.settings(
 id integer primary key check(id=1), mode text not null default 'CLOSED' check(mode in('CLOSED','TEST','OPEN')),
 production_ready boolean not null default false, organizer text not null default '', privacy text not null default '', terms text not null default '', membership text not null default '',
 bank_enabled boolean not null default false, bank_beneficiary text not null default '', bank_iban text not null default ''
);
insert into luce.settings(id) values(1);
create table luce.staff(id uuid primary key references auth.users(id) on delete cascade, name text not null check(length(name) between 2 and 80), role text not null check(role in('ADMIN','MEMBER')), active boolean not null default true);
create table luce.seats(id text primary key);
insert into luce.seats(id) values
  ('A-1-15'), ('A-1-13'), ('A-1-11'), ('A-1-9'), ('A-1-7'), ('A-1-5'), ('A-1-3'), ('A-1-1'),
  ('A-2-13'), ('A-2-11'), ('A-2-9'), ('A-2-7'), ('A-2-5'), ('A-2-3'), ('A-2-1'), ('A-3-15'),
  ('A-3-13'), ('A-3-11'), ('A-3-9'), ('A-3-7'), ('A-3-5'), ('A-3-3'), ('A-3-1'), ('A-4-13'),
  ('A-4-11'), ('A-4-9'), ('A-4-7'), ('A-4-5'), ('A-4-3'), ('A-4-1'), ('A-5-15'), ('A-5-13'),
  ('A-5-11'), ('A-5-9'), ('A-5-7'), ('A-5-5'), ('A-5-3'), ('A-5-1'), ('A-6-13'), ('A-6-11'),
  ('A-6-9'), ('A-6-7'), ('A-6-5'), ('A-6-3'), ('A-6-1'), ('A-7-15'), ('A-7-13'), ('A-7-11'),
  ('A-7-9'), ('A-7-7'), ('A-7-5'), ('A-7-3'), ('A-7-1'), ('A-8-13'), ('A-8-11'), ('A-8-9'),
  ('A-8-7'), ('A-8-5'), ('A-8-3'), ('A-8-1'), ('A-9-15'), ('A-9-13'), ('A-9-11'), ('A-9-9'),
  ('A-9-7'), ('A-9-5'), ('A-9-3'), ('A-9-1'), ('B-1-2'), ('B-1-4'), ('B-1-6'), ('B-1-8'),
  ('B-1-10'), ('B-1-12'), ('B-1-14'), ('B-1-16'), ('B-2-2'), ('B-2-4'), ('B-2-6'), ('B-2-8'),
  ('B-2-10'), ('B-2-12'), ('B-2-14'), ('B-3-2'), ('B-3-4'), ('B-3-6'), ('B-3-8'), ('B-3-10'),
  ('B-3-12'), ('B-3-14'), ('B-3-16'), ('B-4-2'), ('B-4-4'), ('B-4-6'), ('B-4-8'), ('B-4-10'),
  ('B-4-12'), ('B-4-14'), ('B-5-2'), ('B-5-4'), ('B-5-6'), ('B-5-8'), ('B-5-10'), ('B-5-12'),
  ('B-5-14'), ('B-5-16'), ('B-6-2'), ('B-6-4'), ('B-6-6'), ('B-6-8'), ('B-6-10'), ('B-6-12'),
  ('B-6-14'), ('B-7-2'), ('B-7-4'), ('B-7-6'), ('B-7-8'), ('B-7-10'), ('B-7-12'), ('B-7-14'),
  ('B-7-16'), ('B-8-2'), ('B-8-4'), ('B-8-6'), ('B-8-8'), ('B-8-10'), ('B-8-12'), ('B-8-14'),
  ('B-9-2'), ('B-9-4'), ('B-9-6'), ('B-9-8'), ('B-9-10'), ('B-9-12'), ('B-9-14'), ('B-9-16'),
  ('C-10-15'), ('C-10-13'), ('C-10-11'), ('C-10-9'), ('C-10-7'), ('C-10-5'), ('C-10-3'), ('C-10-1'),
  ('C-11-13'), ('C-11-11'), ('C-11-9'), ('C-11-7'), ('C-11-5'), ('C-11-3'), ('C-11-1'), ('C-12-15'),
  ('C-12-13'), ('C-12-11'), ('C-12-9'), ('C-12-7'), ('C-12-5'), ('C-12-3'), ('C-12-1'), ('C-13-13'),
  ('C-13-11'), ('C-13-9'), ('C-13-7'), ('C-13-5'), ('C-13-3'), ('C-13-1'), ('C-14-15'), ('C-14-13'),
  ('C-14-11'), ('C-14-9'), ('C-14-7'), ('C-14-5'), ('C-14-3'), ('C-14-1'), ('C-15-13'), ('C-15-11'),
  ('C-15-9'), ('C-15-7'), ('C-15-5'), ('C-15-3'), ('C-15-1'), ('C-16-15'), ('C-16-13'), ('C-16-11'),
  ('C-16-9'), ('C-16-7'), ('C-16-5'), ('C-16-3'), ('C-16-1'), ('C-17-13'), ('C-17-11'), ('C-17-9'),
  ('C-17-7'), ('C-17-5'), ('C-17-3'), ('C-17-1'), ('C-18-15'), ('C-18-13'), ('C-18-11'), ('C-18-9'),
  ('C-18-7'), ('C-18-5'), ('C-18-3'), ('C-18-1'), ('D-10-2'), ('D-10-4'), ('D-10-6'), ('D-10-8'),
  ('D-10-10'), ('D-10-12'), ('D-10-14'), ('D-10-16'), ('D-11-2'), ('D-11-4'), ('D-11-6'), ('D-11-8'),
  ('D-11-10'), ('D-11-12'), ('D-11-14'), ('D-12-2'), ('D-12-4'), ('D-12-6'), ('D-12-8'), ('D-12-10'),
  ('D-12-12'), ('D-12-14'), ('D-12-16'), ('D-13-2'), ('D-13-4'), ('D-13-6'), ('D-13-8'), ('D-13-10'),
  ('D-13-12'), ('D-13-14'), ('D-14-2'), ('D-14-4'), ('D-14-6'), ('D-14-8'), ('D-14-10'), ('D-14-12'),
  ('D-14-14'), ('D-14-16'), ('D-15-2'), ('D-15-4'), ('D-15-6'), ('D-15-8'), ('D-15-10'), ('D-15-12'),
  ('D-15-14'), ('D-16-2'), ('D-16-4'), ('D-16-6'), ('D-16-8'), ('D-16-10'), ('D-16-12'), ('D-16-14'),
  ('D-16-16'), ('D-17-2'), ('D-17-4'), ('D-17-6'), ('D-17-8'), ('D-17-10'), ('D-17-12'), ('D-17-14'),
  ('D-18-2'), ('D-18-4'), ('D-18-6'), ('D-18-8'), ('D-18-10'), ('D-18-12'), ('D-18-14'), ('D-18-16'),
  ('D-19-2'), ('D-19-4'), ('D-19-6'), ('D-19-8'), ('D-19-10'), ('D-19-12'), ('D-19-14');
create table luce.bookings(
 id text primary key default ('LUCE-'||upper(gen_random_uuid()::text)), created timestamptz not null default now(), replica text not null check(replica in('sab','dom')),
 posti text not null, interi int not null check(interi>=0), ridotti int not null check(ridotti>=0), totale_cents int generated always as (interi*1500+ridotti*1200) stored,
 nome text not null, email text not null, telefono text not null default '', referente uuid references luce.staff(id) on delete set null,
 modalita text not null check(modalita in ('TEATRO','BONIFICO')), stato text not null default 'ATTIVA' check(stato in('ATTIVA','ANNULLATA')),
 incassato_cents int not null default 0 check(incassato_cents>=0 and incassato_cents<=totale_cents), metodo text not null default '' check(metodo in('','CARTA','CONTANTI','BONIFICO')),
 ritirato boolean not null default false, email_stato text not null check(email_stato in('TEST','DA_INVIARE','IN_INVIO','INVIATA','DA_VERIFICARE')),
 request uuid not null unique, updated timestamptz not null default clock_timestamp(), operatore uuid, nota text not null default '', is_test boolean not null,
 check(interi+ridotti between 1 and 8), check(not ritirato or incassato_cents=totale_cents)
);
create table luce.occupied(replica text not null check(replica in('sab','dom')), seat text not null references luce.seats(id), booking_id text not null references luce.bookings(id) on delete cascade, primary key(replica,seat));
create table luce.movements(id bigint generated always as identity primary key, at timestamptz not null default now(), operator uuid not null, booking text not null, before_state jsonb not null, after_state jsonb not null);
alter table luce.settings enable row level security;
alter table luce.staff enable row level security;
alter table luce.seats enable row level security;
alter table luce.bookings enable row level security;
alter table luce.occupied enable row level security;
alter table luce.movements enable row level security;
revoke all on all tables in schema luce from public, anon, authenticated;
revoke all on all sequences in schema luce from public, anon, authenticated;
-- Nessuna policy di accesso diretto: si passa esclusivamente per RPC autorizzate.
create function luce.ready(s luce.settings) returns boolean language sql stable set search_path='' as $$
 select length(trim(s.organizer))>0 and s.privacy ~ '^https://[^[:space:]]+$' and s.terms ~ '^https://[^[:space:]]+$' and s.membership ~ '^https://[^[:space:]]+$'
$$;
create function luce.bank(s luce.settings) returns jsonb language plpgsql stable set search_path='' as $$
declare v text:=upper(regexp_replace(s.bank_iban,'[[:space:]]','','g')); c text; n text:=''; remainder int:=0; ok boolean:=false;
begin
 if v ~ '^IT[0-9]{2}[A-Z][0-9]{10}[A-Z0-9]{12}$' then
   foreach c in array regexp_split_to_array(substr(v,5)||substr(v,1,4),'') loop
     n:=n||case when c~'^[A-Z]$' then (ascii(c)-55)::text else c end;
   end loop;
   foreach c in array regexp_split_to_array(n,'') loop remainder:=(remainder*10+c::int)%97; end loop;
   ok:=remainder=1;
 end if;
 ok:=ok and s.bank_enabled and length(trim(s.bank_beneficiary))>0;
 return jsonb_build_object('enabled',ok,'beneficiary',case when ok then s.bank_beneficiary else '' end,'iban',case when ok then v else '' end);
end $$;
create function luce.refs() returns jsonb language sql stable set search_path='' as $$
 select coalesce(jsonb_agg(jsonb_build_object('id',id,'label',name) order by name),'[]'::jsonb) from luce.staff where active and role='MEMBER'
$$;
create function luce.current_staff() returns luce.staff language plpgsql stable set search_path='' as $$
declare u luce.staff;begin select * into u from luce.staff where id=auth.uid() and active;if not found then raise exception 'Accesso non autorizzato';end if;return u;end $$;
create function luce.effective_mode(s luce.settings) returns text language sql stable set search_path='' as $$
 select case when s.mode='OPEN' and (not s.production_ready or not luce.ready(s) or exists(select 1 from luce.bookings where is_test)) then 'CLOSED' when s.mode='TEST' and exists(select 1 from luce.bookings where not is_test) then 'CLOSED' else s.mode end
$$;
create function public.luce_public_data(p_replica text) returns jsonb language plpgsql security definer set search_path='' as $$
declare s luce.settings; mode text;begin
 if p_replica not in('sab','dom') then raise exception 'Replica non valida';end if;
 select * into s from luce.settings where id=1;mode:=luce.effective_mode(s);
 return jsonb_build_object('mode',mode,'occupied',(select coalesce(jsonb_agg(seat),'[]'::jsonb) from luce.occupied where replica=p_replica),'refs',luce.refs(),'config',jsonb_build_object('organizer',s.organizer,'privacy',s.privacy,'terms',s.terms,'membership',s.membership),'bank',luce.bank(s));
end $$;
create function public.luce_reserve(p_data jsonb) returns jsonb language plpgsql security definer set search_path='' as $$
declare s luce.settings; u luce.staff; v_mode text; v_rep text:=p_data->>'replica'; v_name text:=trim(coalesce(p_data->>'name','')); v_email text:=lower(trim(coalesce(p_data->>'email',''))); v_phone text:=trim(coalesce(p_data->>'phone','')); v_pay text:=p_data->>'pay'; v_ref uuid; v_req uuid; v_seats text[]; n int; reduced int; b luce.bookings; bank jsonb;
begin
 -- Blocco transazionale comune a prenotazioni e modifiche. Unicità posti anche nel DB.
 select * into s from luce.settings where id=1 for update;
 v_mode:=luce.effective_mode(s);if v_mode not in('TEST','OPEN') then raise exception 'Prenotazioni non ancora aperte';end if;
 if auth.uid() is not null then u:=luce.current_staff();end if;
 if not coalesce(p_data->'confirm'='true'::jsonb,false) or coalesce(p_data->>'trap','')<>'' or v_rep is null or v_rep not in('sab','dom') or jsonb_typeof(p_data->'seats') is distinct from 'array' or jsonb_typeof(p_data->'reduced') is distinct from 'number' then raise exception 'Richiesta non valida';end if;
 if jsonb_array_length(p_data->'seats') not between 1 and 8 then raise exception 'Scegli da 1 a 8 posti';end if;
 select array_agg(value order by value) into v_seats from jsonb_array_elements_text(p_data->'seats');n:=cardinality(v_seats);
 if (select count(distinct x) from unnest(v_seats) as x)<>n or (select count(*) from luce.seats where id=any(v_seats))<>n then raise exception 'Posti non validi';end if;
 if (p_data->>'reduced') !~ '^[0-9]+$' then raise exception 'Tariffe non valide';end if;reduced:=(p_data->>'reduced')::int;
 if reduced not between 0 and n then raise exception 'Tariffe non valide';end if;
 if length(v_name) not between 3 and 100 or length(v_email)>150 or v_email !~ '^[a-z0-9][a-z0-9._%+-]*@[a-z0-9][a-z0-9.-]*\.[a-z]{2,63}$' or length(v_phone)>35 or v_phone !~ '^[0-9+(). /-]*$' then raise exception 'Controlla i dati di contatto';end if;
 if v_mode='TEST' and (v_name<>'Demo' or v_email<>'demo@example.invalid' or v_phone<>'') then raise exception 'In TEST usare solo i dati fittizi Demo';end if;
 if v_pay is null or v_pay not in('TEATRO','BONIFICO') then raise exception 'Modalità non valida';end if;
 bank:=luce.bank(s);if v_pay='BONIFICO' and not (bank->>'enabled')::boolean then raise exception 'Bonifico non disponibile';end if;
 if u.role='MEMBER' then v_ref:=u.id;else v_ref:=nullif(p_data->>'ref','')::uuid;end if;
 if v_ref is not null and not exists(select 1 from luce.staff where id=v_ref and active and role='MEMBER') then raise exception 'Referente non disponibile';end if;
 v_req:=(p_data->>'request')::uuid;if v_req is null then raise exception 'Richiesta non valida';end if;
 select * into b from luce.bookings where request=v_req;
 if found then
  if b.replica<>v_rep or b.email<>v_email or b.posti<>array_to_string(v_seats,',') or b.ridotti<>reduced or b.referente is distinct from v_ref or b.modalita<>v_pay or b.stato<>'ATTIVA' then raise exception 'Richiesta non valida';end if;
 else
  if u.id is null and ((select count(*) from luce.bookings where created>now()-interval '1 hour')>=50 or (select count(*) from luce.bookings where email=v_email and created>now()-interval '1 hour')>=3) then raise exception 'Limite temporaneo raggiunto. Contatta la compagnia';end if;
  if exists(select 1 from luce.occupied where replica=v_rep and seat=any(v_seats)) then raise exception 'Uno o più posti non sono più disponibili';end if;
  insert into luce.bookings(replica,posti,interi,ridotti,nome,email,telefono,referente,modalita,email_stato,request,operatore,is_test)
  values(v_rep,array_to_string(v_seats,','),n-reduced,reduced,v_name,v_email,v_phone,v_ref,v_pay,case when v_mode='TEST' then 'TEST' else 'DA_INVIARE' end,v_req,u.id,v_mode='TEST') returning * into b;
  insert into luce.occupied(replica,seat,booking_id) select v_rep,x,b.id from unnest(v_seats) as x;
 end if;
 return jsonb_build_object('id',b.id,'total',b.totale_cents,'mail',b.email_stato,'bank',case when v_pay='BONIFICO' then bank else null end);
end $$;
create function public.luce_staff_data() returns jsonb language plpgsql security definer set search_path='' as $$
declare u luce.staff; s luce.settings;begin
 u:=luce.current_staff();select * into s from luce.settings where id=1;
 return jsonb_build_object('user',jsonb_build_object('id',u.id,'name',u.name,'role',u.role),'refs',luce.refs(),'mode',luce.effective_mode(s),'bankEnabled',(luce.bank(s)->>'enabled')::boolean,'rows',
 (select coalesce(jsonb_agg(to_jsonb(b)-'request'-'is_test' order by b.created),'[]'::jsonb) from luce.bookings b where u.role='ADMIN' or b.referente=u.id));
end $$;
create function public.luce_staff_update(p_change jsonb) returns boolean language plpgsql security definer set search_path='' as $$
declare u luce.staff; b luce.bookings; amount int; method text:=coalesce(p_change->>'method',''); picked boolean; cancel boolean; new_ref uuid; note text:=trim(coalesce(p_change->>'note','')); before_state jsonb;
begin
 perform id from luce.settings where id=1 for update;u:=luce.current_staff();
 select * into b from luce.bookings where id=p_change->>'id' for update;
 if not found or (u.role<>'ADMIN' and b.referente is distinct from u.id) then raise exception 'Accesso non autorizzato';end if;
 if b.updated is distinct from (p_change->>'expected')::timestamptz then raise exception 'Prenotazione aggiornata da altri: ricarica';end if;
 if b.stato<>'ATTIVA' or coalesce(p_change->>'amount','') !~ '^[0-9]+$' or jsonb_typeof(p_change->'picked') is distinct from 'boolean' or jsonb_typeof(p_change->'cancel') is distinct from 'boolean' then raise exception 'Operazione non valida';end if;
 amount:=(p_change->>'amount')::int;picked:=(p_change->>'picked')::boolean;cancel:=(p_change->>'cancel')::boolean;
 if amount not between 0 and b.totale_cents or amount>0 and method not in('CONTANTI','CARTA','BONIFICO') or picked and amount<>b.totale_cents or length(note)>400 then raise exception 'Controlla incasso, metodo e ritiro';end if;
 if u.role<>'ADMIN' and (cancel or picked is distinct from b.ritirato) then raise exception 'Operazione riservata all’amministratore';end if;
 if cancel and (amount<>0 or b.incassato_cents<>0 or b.ritirato) then raise exception 'Prima documentare eventuale rimborso; non annullare biglietti ritirati';end if;
 new_ref:=case when u.role='ADMIN' then nullif(p_change->>'ref','')::uuid else b.referente end;
 if new_ref is not null and new_ref is distinct from b.referente and not exists(select 1 from luce.staff where id=new_ref and active and role='MEMBER') then raise exception 'Referente non valido';end if;
 before_state:=jsonb_build_object('stato',b.stato,'incasso',b.incassato_cents,'metodo',b.metodo,'ritiro',b.ritirato,'referente',b.referente);
 update luce.bookings set incassato_cents=amount,metodo=case when amount=0 then '' else method end,ritirato=picked,stato=case when cancel then 'ANNULLATA' else 'ATTIVA' end,referente=new_ref,nota=note,operatore=u.id,updated=clock_timestamp() where id=b.id;
 if cancel then delete from luce.occupied where booking_id=b.id;end if;
 insert into luce.movements(operator,booking,before_state,after_state) values(u.id,b.id,before_state,jsonb_build_object('stato',case when cancel then 'ANNULLATA' else 'ATTIVA' end,'incasso',amount,'metodo',method,'ritiro',picked,'referente',new_ref));
 return true;
end $$;
revoke execute on all functions in schema luce from public, anon, authenticated;
revoke execute on function public.luce_public_data(text),public.luce_reserve(jsonb),public.luce_staff_data(),public.luce_staff_update(jsonb) from public, anon, authenticated;
grant execute on function public.luce_public_data(text),public.luce_reserve(jsonb) to anon,authenticated;
grant execute on function public.luce_staff_data(),public.luce_staff_update(jsonb) to authenticated;
commit;
-- Verifica: deve restituire 279.
select count(*) as posti from luce.seats;
