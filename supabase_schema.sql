-- =====================================================
-- Bolão Friendly — MMA (Streamlit + Supabase)
-- Schema completo + migração incremental (idempotente)
-- Projeto Supabase: wwpifdlnbpsxcxdvntge (Bolão friendly)
-- =====================================================

create table if not exists lutas (
  id            int primary key,
  lutador_1     text not null,
  lutador_2     text not null,
  tipo          text not null check (tipo in ('F1','F2','PRINCIPAL','PRELIM')),
  ordem         int default 0,
  foto_1        text default '',
  foto_2        text default '',
  band_1        text default '',
  band_2        text default '',
  rec_1         text default '',
  rec_2         text default '',
  hist_1        text default '',
  hist_2        text default '',
  nasc_1        text default '',
  nasc_2        text default ''
);

-- Caso a tabela lutas já exista da versão antiga, garante todas as colunas novas:
alter table lutas add column if not exists foto_1 text default '';
alter table lutas add column if not exists foto_2 text default '';
alter table lutas add column if not exists band_1 text default '';
alter table lutas add column if not exists band_2 text default '';
alter table lutas add column if not exists rec_1  text default '';
alter table lutas add column if not exists rec_2  text default '';
alter table lutas add column if not exists hist_1 text default '';
alter table lutas add column if not exists hist_2 text default '';
alter table lutas add column if not exists nasc_1 text default '';
alter table lutas add column if not exists nasc_2 text default '';

create table if not exists palpites (
  id            bigserial primary key,
  nome          text not null,
  luta_id       int not null references lutas(id) on delete cascade,
  palpite       text not null,
  fotn_1        text default '',
  fotn_2        text default '',
  potn_1        text default '',
  potn_2        text default '',
  created_at    timestamptz default now(),
  unique (nome, luta_id)
);

create table if not exists resultados (
  luta_id       int primary key references lutas(id) on delete cascade,
  vencedor_real text default '',
  pontos        int default 1
);

create table if not exists config (
  id            int primary key default 1,
  fotn_1        text default '',
  fotn_2        text default '',
  potn_1        text default '',
  potn_2        text default '',
  f2_especial   boolean default false,
  bloqueado     boolean default false,
  abertura      text default '',
  fechamento    text default '',
  tema          text default 'fightnight',
  espn_evento   text default '',
  espn_auto     boolean default true,
  check (id = 1)
);

-- Caso a tabela config já exista da versão antiga, garante as colunas novas:
alter table config add column if not exists tema        text default 'fightnight';
alter table config add column if not exists espn_evento text default '';
alter table config add column if not exists espn_auto   boolean default true;

insert into config (id) values (1) on conflict (id) do nothing;
