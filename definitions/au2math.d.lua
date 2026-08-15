--[[
au2math LuaLS 定義ファイル
]]

---@meta _

---2次元ベクトル
---@class (exact) au2math.Vec2
---@field x number # X要素
---@field y number # Y要素
---@field xx au2math.Vec2 # スウィズル
---@field xy au2math.Vec2 # スウィズル
---@field yx au2math.Vec2 # スウィズル
---@field yy au2math.Vec2 # スウィズル
---@operator unm: au2math.Vec2
local Vec2 = {}

---各要素の絶対値を持つベクトルを返します。
---
---元のベクトル自身は変更しません。
---@return au2math.Vec2
function Vec2:abs() end

---各要素の符号を要素に持つベクトルを返します。
---
---元のベクトル自身は変更しません。
---@return au2math.Vec2
function Vec2:sign() end

---ベクトルの長さを計算します。
---@return number
function Vec2:length() end

---ベクトルの長さの2乗を計算します。
---@return number
function Vec2:length_squared() end

---正規化されたベクトルを作成します。
---
---元のベクトル自身は変更しません。
---@return au2math.Vec2
function Vec2:normalize() end

---正規化されたベクトルを作成します。
---正規化できない場合はゼロベクトルを返します。
---
---長さが0または非常に0に近い場合や、非有限値を含む場合などにゼロベクトルになります。
---
---元のベクトル自身は変更しません。
---@return au2math.Vec2
function Vec2:normalize_or_zero() end

---各要素を最も近い整数に丸めたベクトルを返します。
---
---元のベクトル自身は変更しません。
---@return au2math.Vec2
function Vec2:round() end

---各要素について、その数値以下の最大の整数にしたベクトルを返します。
---
---元のベクトル自身は変更しません。
---@return au2math.Vec2
function Vec2:floor() end

---各要素について、その数値以上の最小の整数にしたベクトルを返します。
---
---元のベクトル自身は変更しません。
---@return au2math.Vec2
function Vec2:ceil() end

---各要素の整数部分を要素に持つベクトルを返します。
---
---元のベクトル自身は変更しません。
---@return au2math.Vec2
function Vec2:trunc() end

---各要素を [0, 1] の範囲にクランプしたベクトルを返します。
---
---元のベクトル自身は変更しません。
---@return au2math.Vec2
function Vec2:saturate() end

---各要素に対して指数関数 e^x を計算したベクトルを返します。
---
---元のベクトル自身は変更しません。
---@return au2math.Vec2
function Vec2:exp() end

---各要素に対して 2^x を計算したベクトルを返します。
---
---元のベクトル自身は変更しません。
---@return au2math.Vec2
function Vec2:exp2() end

---各要素に対して自然対数を計算したベクトルを返します。
---
---元のベクトル自身は変更しません。
---@return au2math.Vec2
function Vec2:ln() end

---各要素に対して常用対数を計算したベクトルを返します。
---
---元のベクトル自身は変更しません。
---@return au2math.Vec2
function Vec2:log10() end

---各要素に対して2を底とする対数を計算したベクトルを返します。
---
---元のベクトル自身は変更しません。
---@return au2math.Vec2
function Vec2:log2() end

---各要素に対して平方根を計算したベクトルを返します。
---
---元のベクトル自身は変更しません。
---@return au2math.Vec2
function Vec2:sqrt() end

---各要素を度数法からラジアンに変換したベクトルを返します。
---
---元のベクトル自身は変更しません。
---@return au2math.Vec2
function Vec2:radians() end

---各要素をラジアンから度数法に変換したベクトルを返します。
---
---元のベクトル自身は変更しません。
---@return au2math.Vec2
function Vec2:degrees() end

---各要素に対して sin(x) を計算したベクトルを返します。
---各要素はラジアンとして解釈します。
---
---元のベクトル自身は変更しません。
---@return au2math.Vec2
function Vec2:sin() end

---各要素に対して cos(x) を計算したベクトルを返します。
---各要素はラジアンとして解釈します。
---
---元のベクトル自身は変更しません。
---@return au2math.Vec2
function Vec2:cos() end

---各要素に対して tan(x) を計算したベクトルを返します。
---各要素はラジアンとして解釈します。
---
---元のベクトル自身は変更しません。
---@return au2math.Vec2
function Vec2:tan() end

---各要素に対して逆正弦 arcsin(x) を計算したベクトルを返します。
---結果はラジアンです。
---
---元のベクトル自身は変更しません。
---@return au2math.Vec2
function Vec2:asin() end

---各要素に対して逆余弦 arccos(x) を計算したベクトルを返します。
---結果はラジアンです。
---
---元のベクトル自身は変更しません。
---@return au2math.Vec2
function Vec2:acos() end

---各要素に対して逆正接 arctan(x) を計算したベクトルを返します。
---結果はラジアンです。
---
---元のベクトル自身は変更しません。
---@return au2math.Vec2
function Vec2:atan() end

---各要素の値をタプルとして取り出します。
---@return number # X成分
---@return number # Y成分
function Vec2:unpack() end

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

---2次元ベクトル [cos(angle), sin(angle)] を作成します。
---@param angle number # 角度（ラジアン）
---@return au2math.Vec2
function au2math.vec2_from_angle(angle) end

---スクリプトモジュール(.mod2)の関数を取得します。
---@param name "au2math" # モジュール名(スクリプトモジュールのファイル名本体)
---@return au2math # スクリプトモジュールの関数テーブル
function obj.module(name) end
