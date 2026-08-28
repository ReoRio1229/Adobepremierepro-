-- Premiere Pro 学習ハブ：クラウド同期用のテーブルを作るための命令文
-- Supabaseの管理画面 →「SQL Editor」に、この中身をそのまま貼り付けて実行してください。

create table if not exists pp_hub_progress (
  code text primary key,       -- 合言葉（このページで入力する言葉と同じもの）
  data jsonb not null,         -- 進み具合と追加したスキルのデータ
  updated_at timestamptz not null default now()
);

-- 「合言葉さえ分かれば読み書きできる」という手軽な方式にするための設定
alter table pp_hub_progress enable row level security;

create policy "allow read/write with anon key"
  on pp_hub_progress
  for all
  using (true)
  with check (true);
