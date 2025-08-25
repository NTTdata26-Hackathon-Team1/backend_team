create sequence "public"."moves_id_seq";


  create table "public"."moves" (
    "id" bigint not null default nextval('moves_id_seq'::regclass),
    "game_id" uuid not null,
    "player" text not null,
    "word" text not null,
    "created_at" timestamp with time zone default now()
      );


alter table "public"."moves" enable row level security;

alter sequence "public"."moves_id_seq" owned by "public"."moves"."id";

CREATE UNIQUE INDEX moves_pkey ON public.moves USING btree (id);

alter table "public"."moves" add constraint "moves_pkey" PRIMARY KEY using index "moves_pkey";

grant delete on table "public"."moves" to "anon";

grant insert on table "public"."moves" to "anon";

grant references on table "public"."moves" to "anon";

grant select on table "public"."moves" to "anon";

grant trigger on table "public"."moves" to "anon";

grant truncate on table "public"."moves" to "anon";

grant update on table "public"."moves" to "anon";

grant delete on table "public"."moves" to "authenticated";

grant insert on table "public"."moves" to "authenticated";

grant references on table "public"."moves" to "authenticated";

grant select on table "public"."moves" to "authenticated";

grant trigger on table "public"."moves" to "authenticated";

grant truncate on table "public"."moves" to "authenticated";

grant update on table "public"."moves" to "authenticated";

grant delete on table "public"."moves" to "service_role";

grant insert on table "public"."moves" to "service_role";

grant references on table "public"."moves" to "service_role";

grant select on table "public"."moves" to "service_role";

grant trigger on table "public"."moves" to "service_role";

grant truncate on table "public"."moves" to "service_role";

grant update on table "public"."moves" to "service_role";


  create policy "local_anyone_can_insert_moves"
  on "public"."moves"
  as permissive
  for insert
  to anon
with check (true);



  create policy "local_anyone_can_read_moves"
  on "public"."moves"
  as permissive
  for select
  to anon
using (true);



