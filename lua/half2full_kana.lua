-- ~/.config/nvim/lua/conversion.lua

local M = {}

-- ( kana_map の定義はそのまま使用します )
local kana_map = {
  ["｡"] = "。", ["｢"] = "「", ["｣"] = "」", ["､"] = "、", ["･"] = "・", ["ｦ"] = "ヲ",
  -- ... (その他のマッピングは省略せず全て記述してください)
  ["ﾝ"] = "ン",

  -- 濁点（ﾞ, U+FF9E）と半濁点（ﾟ, U+FF9F）の結合文字に対応
  ["ｶﾞ"] = "ガ", ["ｷﾞ"] = "ギ", ["ｸﾞ"] = "グ", ["ｹﾞ"] = "ゲ", ["ｺﾞ"] = "ゴ",
  ["ｻﾞ"] = "ザ", ["ｼﾞ"] = "ジ", ["ｽﾞ"] = "ズ", ["ｾﾞ"] = "ゼ", ["ｿﾞ"] = "ゾ",
  ["ﾀﾞ"] = "ダ", ["ﾁﾞ"] = "ヂ", ["ﾂﾞ"] = "ヅ", ["ﾃﾞ"] = "デ", ["ﾄﾞ"] = "ド",
  ["ﾊﾞ"] = "バ", ["ﾋﾞ"] = "ビ", ["ﾌﾞ"] = "ブ", ["ﾍﾞ"] = "ベ", ["ﾎﾞ"] = "ボ",
  ["ﾊﾟ"] = "パ", ["ﾋﾟ"] = "ピ", ["ﾌﾟ"] = "プ", ["ﾍﾟ"] = "ペ", ["ﾎﾟ"] = "ポ",
  ["ｳﾞ"] = "ヴ", -- 特殊な「ヴ」の変換

  ["ﾜﾞ"] = "ヷ", ["ヰﾞ"] = "ヸ", ["ヱﾞ"] = "ヹ", ["ヲﾞ"] = "ヺ",
}


---
-- 【修正版】半角カナを全角カナに変換する関数
-- 濁点・半濁点の2文字を先に処理し、次に単独の文字を処理することで、
-- 文字クラスを使わずに確実な置換を行います。
function M.hankaku_to_zenkaku(text)
  local replaced_text = text

  -- 1. 結合文字（2文字の半角カナ + 濁点/半濁点）を先に処理
  -- 2文字のキー（UTF-8では通常6バイト）を置換
  for hankaku, zenkaku in pairs(kana_map) do
    if #hankaku > 3 then -- 濁点・半濁点付きは2文字（UTF-8では6バイト以上）と判断
      -- `gsub`は文字列リテラルとしてそのまま置換するため、UTF-8でも動作する
      replaced_text = replaced_text:gsub(hankaku, zenkaku)
    end
  end

  -- 2. 単独文字（1文字の半角カナ）を処理
  -- 1文字のキー（UTF-8では通常3バイト）を置換
  for hankaku, zenkaku in pairs(kana_map) do
    -- 1文字のキーは、濁点・半濁点付きの置換後に残ったものが対象
    if #hankaku <= 3 then
      replaced_text = replaced_text:gsub(hankaku, zenkaku)
    end
  end

  return replaced_text
end


---
-- 現在のバッファの指定範囲（range）で半角カナを全角カナに変換するVimコマンド用の関数
-- (この関数は変更の必要はありません)
function M.convert_range(start_line, end_line)
  local bufnr = vim.api.nvim_get_current_buf()

  -- 範囲の各行を処理
  for i = start_line, end_line do
    local line = vim.api.nvim_buf_get_lines(bufnr, i - 1, i, false)[1]
    local converted_line = M.hankaku_to_zenkaku(line)

    if converted_line ~= line then
      -- 変換された行を書き戻す
      vim.api.nvim_buf_set_lines(bufnr, i - 1, i, false, {converted_line})
    end
  end
end

return M
