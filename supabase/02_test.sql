-- Solo su progetto NUOVO e archivio vuoto. Eseguire nel SQL Editor dopo 01.
-- L'intera prova viene annullata con ROLLBACK; non contiene contatti reali.
begin;
do $$
declare x jsonb; a jsonb; b jsonb; caught boolean:=false;
begin
 if exists(select 1 from luce.bookings) then raise exception 'Archivio non vuoto: usare un progetto di collaudo';end if;
 if (select count(*) from luce.seats)<>279 then raise exception 'Capienza errata';end if;
 update luce.settings set mode='TEST' where id=1;
 x:=jsonb_build_object('replica','sab','seats',jsonb_build_array('A-1-1','A-1-3'),'reduced',1,'name','Demo','email','demo@example.invalid','phone','','ref','','pay','TEATRO','confirm',true,'trap','','request',gen_random_uuid());
 a:=public.luce_reserve(x);if (a->>'total')::int<>2700 then raise exception 'Totale errato';end if;
 b:=public.luce_reserve(x);if a->>'id'<>b->>'id' then raise exception 'Duplicazione richiesta';end if;
 begin
   perform public.luce_reserve(x||jsonb_build_object('request',gen_random_uuid()));
 exception when others then
   if sqlerrm like '%non sono più disponibili%' then caught:=true;else raise;end if;
 end;
 if not caught then raise exception 'Conflitto non rilevato';end if;
 b:=public.luce_reserve(x||jsonb_build_object('replica','dom','request',gen_random_uuid()));
 if b->>'id'=a->>'id' then raise exception 'Replica errata';end if;
 if (select count(*) from luce.occupied)<>4 then raise exception 'Occupazioni errate';end if;
 raise notice 'OK: capienza, tariffe, idempotenza, conflitto e due repliche.';
end $$;
rollback;
