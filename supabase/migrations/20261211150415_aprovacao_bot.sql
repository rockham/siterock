-- =====================================================================
-- 009 — APROVACAO DE PREVIA FEITA PELO BOT (11/12/2026). SO ADITIVA. NAO APLICADA (aguarda o Felipe).
-- aprovada_visual_por e uuid (auth.uid()): o bot nao cabe nela e ela continua NULL na aprovacao do bot. Duas colunas novas, nulas por padrao:
--   aprovada_visual_por_bot    text   'bot:rock-seo' (so o servidor grava: app/api/aprovacao-bot.js, pela chave de servico)
--   aprovada_visual_auditoria  jsonb  { por, delegacao, em, geracao_id, hash, url_previa, checagens[], antes{...}, desfeita? }
-- Nada muda para a aprovacao humana (RPC aprovar_lp_visual intocada). Reversao: 009-aprovacao-bot-reverter.sql
-- =====================================================================
alter table public.site_lp_paginas add column if not exists aprovada_visual_por_bot   text;
alter table public.site_lp_paginas add column if not exists aprovada_visual_auditoria jsonb;
alter table public.site_lp_paginas drop constraint if exists site_lp_aprovacao_bot_formato;
alter table public.site_lp_paginas add constraint site_lp_aprovacao_bot_formato
  check (aprovada_visual_por_bot is null or aprovada_visual_por_bot ~ '^bot:[a-z0-9][a-z0-9._-]{1,40}$');
