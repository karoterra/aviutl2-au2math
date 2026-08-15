--[[
au2math LuaLS 定義ファイル
]]

---@meta _

---2次元ベクトル
---@class au2math.Vec2
---@field x number # X要素
---@field y number # Y要素
---@field xx au2math.Vec2 # スウィズル
---@field xy au2math.Vec2 # スウィズル
---@field yx au2math.Vec2 # スウィズル
---@field yy au2math.Vec2 # スウィズル
---@operator unm: au2math.Vec2
local Vec2 = {}

---ベクトルの長さを計算します。
---@return number
function Vec2:length() end

---正規化されたベクトルを作成します。
---
---元のベクトル自身は変更しません。
---@return au2math.Vec2
function Vec2:normalize() end

---@class au2math
local au2math = {}

---au2math のバージョンを返します。
---
---例：`"0.1.0"`
---@return string
function au2math.version() end

---2次元ベクトルを作成します。
---@param x number # X成分
---@param y number # Y成分
---@return au2math.Vec2
function au2math.vec2(x, y) end

---2次元のゼロベクトルを作成します。
---@return au2math.Vec2
function au2math.vec2_zero() end

---2次元の全1ベクトルを作成します。
---@return au2math.Vec2
function au2math.vec2_one() end

---全ての要素が `v` の2次元ベクトルを作成します。
---@param v number # 要素の値
---@return au2math.Vec2
function au2math.vec2_splat(v) end

---スクリプトモジュール(.mod2)の関数を取得します。
---@param name "au2math" # モジュール名(スクリプトモジュールのファイル名本体)
---@return au2math # スクリプトモジュールの関数テーブル
function obj.module(name) end
