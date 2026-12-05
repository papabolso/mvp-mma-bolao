# Bolão Friendly — MMA (`mvp-mma-bolao`)

Adaptação do app `bolao-mma-uvr` para o **Bolão Friendly**.
Interface e comentários **em português**.

## Stack

- **Streamlit** (`app.py`, arquivo único) hospedado no Streamlit Community Cloud (`mvp-mma-bolao`)
- **Supabase** (Postgres) como banco — projeto `wwpifdlnbpsxcxdvntge` (*Bolão friendly*)
- Credenciais em `.streamlit/secrets.toml` (nunca no repo)
- `requirements.txt` exige **`streamlit>=1.65`** (`st-key-` desde 1.39; `key`/`on_change` no `st.popover` e `st.container(horizontal=True)` são da 1.65)

## Banco

| Tabela | Colunas |
| --- | --- |
| `lutas` | `id`, `lutador_1`, `lutador_2`, `tipo`, `ordem`, `foto_1`, `foto_2`, `band_1`, `band_2`, `rec_1`, `rec_2`, `hist_1`, `hist_2`, `nasc_1`, `nasc_2` |
| `palpites` | `id`, `nome`, `luta_id`, `palpite`, `fotn_1`, `fotn_2`, `potn_1`, `potn_2`, `created_at` |
| `resultados` | `luta_id`, `vencedor_real`, `pontos` |
| `config` | `id`, `fotn_1`, `fotn_2`, `potn_1`, `potn_2`, `f2_especial`, `bloqueado`, `abertura`, `fechamento`, `tema`, `espn_evento`, `espn_auto` |

Para atualizar um banco antigo sem perder dados, basta rodar `supabase_schema.sql` no SQL Editor do Supabase (usa `add column if not exists`). Mesmo antes da migração rodar, `app.py` possui fallback seguro para funcionar com o schema antigo.
