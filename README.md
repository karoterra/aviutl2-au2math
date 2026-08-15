# au2math

AviUtl2 のスクリプト向け数値計算スクリプトモジュール

> [!WARNING]
> 開発中です。
> APIは今後変更される可能性があります。

## 使い方

```lua
local m = obj.module("au2math")

local v = m.vec2(3, 4)
print(v:length())
```

## ステータス

現在 Vec2 API を実装・検討中です。

将来的に以下が利用可能になる予定です。

- Vec2 / Vec3 / Vec4
- Mat2 / Mat3 / Mat4
- Quat

## ライセンス

このソフトウェアは MIT ライセンスのもとで公開されます。
詳細は [LICENSE](LICENSE) を参照してください。
