-- 在 Supabase SQL Editor 中运行以下 SQL

-- 1. 创建存储回复的表
CREATE TABLE date_responses (
  id BIGSERIAL PRIMARY KEY,
  selected_date TEXT NOT NULL,
  time_slot TEXT NOT NULL,
  food_name TEXT NOT NULL,
  food_emoji TEXT NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 2. 允许匿名用户插入数据（让对方能提交）
ALTER TABLE date_responses ENABLE ROW LEVEL SECURITY;

CREATE POLICY "allow_insert_for_all"
  ON date_responses FOR INSERT
  TO anon
  WITH CHECK (true);

CREATE POLICY "allow_select_for_all"
  ON date_responses FOR SELECT
  TO anon
  USING (true);

-- 3. 开启实时订阅（可选，让 admin 页自动刷新）
ALTER PUBLICATION supabase_realtime ADD TABLE date_responses;
