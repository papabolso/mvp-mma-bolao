# MMA · Bolão Friendly 🥊

Bolão de MMA/UFC em **Streamlit + Supabase**, com seleção instantânea por cards de lutadores, 7 temas visuais, importação automática da ESPN (card, fotos, bandeiras, cartel, idade e últimas lutas), apuração ao vivo e geração de imagem do ranking para compartilhamento no WhatsApp.

## Stack
- **Frontend/App:** Streamlit (`streamlit>=1.65`, arquivo único `app.py`)
- **Banco de Dados:** Supabase (Postgres — projeto `wwpifdlnbpsxcxdvntge` / *Bolão friendly*)

## Setup / Atualização do Banco

### 1. Supabase
No **SQL Editor** do projeto no [Supabase](https://supabase.com), rode o conteúdo de `supabase_schema.sql` (ele cria as tabelas caso não existam ou apenas adiciona as colunas novas `foto_*`, `band_*`, `rec_*`, `hist_*`, `nasc_*`, `tema`, `espn_evento` e `espn_auto` sem apagar dados).

### 2. Secrets do Streamlit (`.streamlit/secrets.toml`)
```toml
[supabase]
url = "https://SEU-PROJETO.supabase.co"
key = "SUA-CHAVE-SUPABASE"

[admin]
password = "mvpmma2026"
```

### 3. Executar localmente
```bash
pip install -r requirements.txt
streamlit run app.py
```

## Regras de Pontuação
| Item | Pts |
|---|---|
| Luta Principal (`F1`) | 2 |
| Co-Main (`F2`) | 1 (ou 2 com `f2_especial`) |
| Demais lutas (`PRINCIPAL` / `PRELIM`) | 1 (ou peso customizado por luta) |
| Luta da Noite (`FOTN`) — par exato | +2 |
| Performance da Noite (`POTN`) | +1 |

**Desempate:** `Pontos` → `Acertos` → `Luta 1` → `Luta 2` → ... → `Nome` (ordem alfabética).
