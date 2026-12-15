##
## 缩圈（枚举）：每步把最外一圈冰块整圈清空，三层一起清。
## 由 jumpice/shrink/tick 驱动，jumpice.shrink 为当前步数（1..22）。
## 平台 51x51 -> 49x49 -> ... -> 7x7；第 N 步清掉半径 26-N 的那一圈。

## 第 1 步：51x51 -> 49x49
execute if score jumpice.shrink state matches 1 run fill -20 18 -172 30 18 -172 air replace #ice
execute if score jumpice.shrink state matches 1 run fill -20 18 -122 30 18 -122 air replace #ice
execute if score jumpice.shrink state matches 1 run fill -20 18 -171 -20 18 -123 air replace #ice
execute if score jumpice.shrink state matches 1 run fill 30 18 -171 30 18 -123 air replace #ice
execute if score jumpice.shrink state matches 1 if score jumpice.settings.layers state matches 2.. run fill -20 13 -172 30 13 -172 air replace #ice
execute if score jumpice.shrink state matches 1 if score jumpice.settings.layers state matches 2.. run fill -20 13 -122 30 13 -122 air replace #ice
execute if score jumpice.shrink state matches 1 if score jumpice.settings.layers state matches 2.. run fill -20 13 -171 -20 13 -123 air replace #ice
execute if score jumpice.shrink state matches 1 if score jumpice.settings.layers state matches 2.. run fill 30 13 -171 30 13 -123 air replace #ice
execute if score jumpice.shrink state matches 1 if score jumpice.settings.layers state matches 3.. run fill -20 8 -172 30 8 -172 air replace #ice
execute if score jumpice.shrink state matches 1 if score jumpice.settings.layers state matches 3.. run fill -20 8 -122 30 8 -122 air replace #ice
execute if score jumpice.shrink state matches 1 if score jumpice.settings.layers state matches 3.. run fill -20 8 -171 -20 8 -123 air replace #ice
execute if score jumpice.shrink state matches 1 if score jumpice.settings.layers state matches 3.. run fill 30 8 -171 30 8 -123 air replace #ice

## 第 2 步：49x49 -> 47x47
execute if score jumpice.shrink state matches 2 run fill -19 18 -171 29 18 -171 air replace #ice
execute if score jumpice.shrink state matches 2 run fill -19 18 -123 29 18 -123 air replace #ice
execute if score jumpice.shrink state matches 2 run fill -19 18 -170 -19 18 -124 air replace #ice
execute if score jumpice.shrink state matches 2 run fill 29 18 -170 29 18 -124 air replace #ice
execute if score jumpice.shrink state matches 2 if score jumpice.settings.layers state matches 2.. run fill -19 13 -171 29 13 -171 air replace #ice
execute if score jumpice.shrink state matches 2 if score jumpice.settings.layers state matches 2.. run fill -19 13 -123 29 13 -123 air replace #ice
execute if score jumpice.shrink state matches 2 if score jumpice.settings.layers state matches 2.. run fill -19 13 -170 -19 13 -124 air replace #ice
execute if score jumpice.shrink state matches 2 if score jumpice.settings.layers state matches 2.. run fill 29 13 -170 29 13 -124 air replace #ice
execute if score jumpice.shrink state matches 2 if score jumpice.settings.layers state matches 3.. run fill -19 8 -171 29 8 -171 air replace #ice
execute if score jumpice.shrink state matches 2 if score jumpice.settings.layers state matches 3.. run fill -19 8 -123 29 8 -123 air replace #ice
execute if score jumpice.shrink state matches 2 if score jumpice.settings.layers state matches 3.. run fill -19 8 -170 -19 8 -124 air replace #ice
execute if score jumpice.shrink state matches 2 if score jumpice.settings.layers state matches 3.. run fill 29 8 -170 29 8 -124 air replace #ice

## 第 3 步：47x47 -> 45x45
execute if score jumpice.shrink state matches 3 run fill -18 18 -170 28 18 -170 air replace #ice
execute if score jumpice.shrink state matches 3 run fill -18 18 -124 28 18 -124 air replace #ice
execute if score jumpice.shrink state matches 3 run fill -18 18 -169 -18 18 -125 air replace #ice
execute if score jumpice.shrink state matches 3 run fill 28 18 -169 28 18 -125 air replace #ice
execute if score jumpice.shrink state matches 3 if score jumpice.settings.layers state matches 2.. run fill -18 13 -170 28 13 -170 air replace #ice
execute if score jumpice.shrink state matches 3 if score jumpice.settings.layers state matches 2.. run fill -18 13 -124 28 13 -124 air replace #ice
execute if score jumpice.shrink state matches 3 if score jumpice.settings.layers state matches 2.. run fill -18 13 -169 -18 13 -125 air replace #ice
execute if score jumpice.shrink state matches 3 if score jumpice.settings.layers state matches 2.. run fill 28 13 -169 28 13 -125 air replace #ice
execute if score jumpice.shrink state matches 3 if score jumpice.settings.layers state matches 3.. run fill -18 8 -170 28 8 -170 air replace #ice
execute if score jumpice.shrink state matches 3 if score jumpice.settings.layers state matches 3.. run fill -18 8 -124 28 8 -124 air replace #ice
execute if score jumpice.shrink state matches 3 if score jumpice.settings.layers state matches 3.. run fill -18 8 -169 -18 8 -125 air replace #ice
execute if score jumpice.shrink state matches 3 if score jumpice.settings.layers state matches 3.. run fill 28 8 -169 28 8 -125 air replace #ice

## 第 4 步：45x45 -> 43x43
execute if score jumpice.shrink state matches 4 run fill -17 18 -169 27 18 -169 air replace #ice
execute if score jumpice.shrink state matches 4 run fill -17 18 -125 27 18 -125 air replace #ice
execute if score jumpice.shrink state matches 4 run fill -17 18 -168 -17 18 -126 air replace #ice
execute if score jumpice.shrink state matches 4 run fill 27 18 -168 27 18 -126 air replace #ice
execute if score jumpice.shrink state matches 4 if score jumpice.settings.layers state matches 2.. run fill -17 13 -169 27 13 -169 air replace #ice
execute if score jumpice.shrink state matches 4 if score jumpice.settings.layers state matches 2.. run fill -17 13 -125 27 13 -125 air replace #ice
execute if score jumpice.shrink state matches 4 if score jumpice.settings.layers state matches 2.. run fill -17 13 -168 -17 13 -126 air replace #ice
execute if score jumpice.shrink state matches 4 if score jumpice.settings.layers state matches 2.. run fill 27 13 -168 27 13 -126 air replace #ice
execute if score jumpice.shrink state matches 4 if score jumpice.settings.layers state matches 3.. run fill -17 8 -169 27 8 -169 air replace #ice
execute if score jumpice.shrink state matches 4 if score jumpice.settings.layers state matches 3.. run fill -17 8 -125 27 8 -125 air replace #ice
execute if score jumpice.shrink state matches 4 if score jumpice.settings.layers state matches 3.. run fill -17 8 -168 -17 8 -126 air replace #ice
execute if score jumpice.shrink state matches 4 if score jumpice.settings.layers state matches 3.. run fill 27 8 -168 27 8 -126 air replace #ice

## 第 5 步：43x43 -> 41x41
execute if score jumpice.shrink state matches 5 run fill -16 18 -168 26 18 -168 air replace #ice
execute if score jumpice.shrink state matches 5 run fill -16 18 -126 26 18 -126 air replace #ice
execute if score jumpice.shrink state matches 5 run fill -16 18 -167 -16 18 -127 air replace #ice
execute if score jumpice.shrink state matches 5 run fill 26 18 -167 26 18 -127 air replace #ice
execute if score jumpice.shrink state matches 5 if score jumpice.settings.layers state matches 2.. run fill -16 13 -168 26 13 -168 air replace #ice
execute if score jumpice.shrink state matches 5 if score jumpice.settings.layers state matches 2.. run fill -16 13 -126 26 13 -126 air replace #ice
execute if score jumpice.shrink state matches 5 if score jumpice.settings.layers state matches 2.. run fill -16 13 -167 -16 13 -127 air replace #ice
execute if score jumpice.shrink state matches 5 if score jumpice.settings.layers state matches 2.. run fill 26 13 -167 26 13 -127 air replace #ice
execute if score jumpice.shrink state matches 5 if score jumpice.settings.layers state matches 3.. run fill -16 8 -168 26 8 -168 air replace #ice
execute if score jumpice.shrink state matches 5 if score jumpice.settings.layers state matches 3.. run fill -16 8 -126 26 8 -126 air replace #ice
execute if score jumpice.shrink state matches 5 if score jumpice.settings.layers state matches 3.. run fill -16 8 -167 -16 8 -127 air replace #ice
execute if score jumpice.shrink state matches 5 if score jumpice.settings.layers state matches 3.. run fill 26 8 -167 26 8 -127 air replace #ice

## 第 6 步：41x41 -> 39x39
execute if score jumpice.shrink state matches 6 run fill -15 18 -167 25 18 -167 air replace #ice
execute if score jumpice.shrink state matches 6 run fill -15 18 -127 25 18 -127 air replace #ice
execute if score jumpice.shrink state matches 6 run fill -15 18 -166 -15 18 -128 air replace #ice
execute if score jumpice.shrink state matches 6 run fill 25 18 -166 25 18 -128 air replace #ice
execute if score jumpice.shrink state matches 6 if score jumpice.settings.layers state matches 2.. run fill -15 13 -167 25 13 -167 air replace #ice
execute if score jumpice.shrink state matches 6 if score jumpice.settings.layers state matches 2.. run fill -15 13 -127 25 13 -127 air replace #ice
execute if score jumpice.shrink state matches 6 if score jumpice.settings.layers state matches 2.. run fill -15 13 -166 -15 13 -128 air replace #ice
execute if score jumpice.shrink state matches 6 if score jumpice.settings.layers state matches 2.. run fill 25 13 -166 25 13 -128 air replace #ice
execute if score jumpice.shrink state matches 6 if score jumpice.settings.layers state matches 3.. run fill -15 8 -167 25 8 -167 air replace #ice
execute if score jumpice.shrink state matches 6 if score jumpice.settings.layers state matches 3.. run fill -15 8 -127 25 8 -127 air replace #ice
execute if score jumpice.shrink state matches 6 if score jumpice.settings.layers state matches 3.. run fill -15 8 -166 -15 8 -128 air replace #ice
execute if score jumpice.shrink state matches 6 if score jumpice.settings.layers state matches 3.. run fill 25 8 -166 25 8 -128 air replace #ice

## 第 7 步：39x39 -> 37x37
execute if score jumpice.shrink state matches 7 run fill -14 18 -166 24 18 -166 air replace #ice
execute if score jumpice.shrink state matches 7 run fill -14 18 -128 24 18 -128 air replace #ice
execute if score jumpice.shrink state matches 7 run fill -14 18 -165 -14 18 -129 air replace #ice
execute if score jumpice.shrink state matches 7 run fill 24 18 -165 24 18 -129 air replace #ice
execute if score jumpice.shrink state matches 7 if score jumpice.settings.layers state matches 2.. run fill -14 13 -166 24 13 -166 air replace #ice
execute if score jumpice.shrink state matches 7 if score jumpice.settings.layers state matches 2.. run fill -14 13 -128 24 13 -128 air replace #ice
execute if score jumpice.shrink state matches 7 if score jumpice.settings.layers state matches 2.. run fill -14 13 -165 -14 13 -129 air replace #ice
execute if score jumpice.shrink state matches 7 if score jumpice.settings.layers state matches 2.. run fill 24 13 -165 24 13 -129 air replace #ice
execute if score jumpice.shrink state matches 7 if score jumpice.settings.layers state matches 3.. run fill -14 8 -166 24 8 -166 air replace #ice
execute if score jumpice.shrink state matches 7 if score jumpice.settings.layers state matches 3.. run fill -14 8 -128 24 8 -128 air replace #ice
execute if score jumpice.shrink state matches 7 if score jumpice.settings.layers state matches 3.. run fill -14 8 -165 -14 8 -129 air replace #ice
execute if score jumpice.shrink state matches 7 if score jumpice.settings.layers state matches 3.. run fill 24 8 -165 24 8 -129 air replace #ice

## 第 8 步：37x37 -> 35x35
execute if score jumpice.shrink state matches 8 run fill -13 18 -165 23 18 -165 air replace #ice
execute if score jumpice.shrink state matches 8 run fill -13 18 -129 23 18 -129 air replace #ice
execute if score jumpice.shrink state matches 8 run fill -13 18 -164 -13 18 -130 air replace #ice
execute if score jumpice.shrink state matches 8 run fill 23 18 -164 23 18 -130 air replace #ice
execute if score jumpice.shrink state matches 8 if score jumpice.settings.layers state matches 2.. run fill -13 13 -165 23 13 -165 air replace #ice
execute if score jumpice.shrink state matches 8 if score jumpice.settings.layers state matches 2.. run fill -13 13 -129 23 13 -129 air replace #ice
execute if score jumpice.shrink state matches 8 if score jumpice.settings.layers state matches 2.. run fill -13 13 -164 -13 13 -130 air replace #ice
execute if score jumpice.shrink state matches 8 if score jumpice.settings.layers state matches 2.. run fill 23 13 -164 23 13 -130 air replace #ice
execute if score jumpice.shrink state matches 8 if score jumpice.settings.layers state matches 3.. run fill -13 8 -165 23 8 -165 air replace #ice
execute if score jumpice.shrink state matches 8 if score jumpice.settings.layers state matches 3.. run fill -13 8 -129 23 8 -129 air replace #ice
execute if score jumpice.shrink state matches 8 if score jumpice.settings.layers state matches 3.. run fill -13 8 -164 -13 8 -130 air replace #ice
execute if score jumpice.shrink state matches 8 if score jumpice.settings.layers state matches 3.. run fill 23 8 -164 23 8 -130 air replace #ice

## 第 9 步：35x35 -> 33x33
execute if score jumpice.shrink state matches 9 run fill -12 18 -164 22 18 -164 air replace #ice
execute if score jumpice.shrink state matches 9 run fill -12 18 -130 22 18 -130 air replace #ice
execute if score jumpice.shrink state matches 9 run fill -12 18 -163 -12 18 -131 air replace #ice
execute if score jumpice.shrink state matches 9 run fill 22 18 -163 22 18 -131 air replace #ice
execute if score jumpice.shrink state matches 9 if score jumpice.settings.layers state matches 2.. run fill -12 13 -164 22 13 -164 air replace #ice
execute if score jumpice.shrink state matches 9 if score jumpice.settings.layers state matches 2.. run fill -12 13 -130 22 13 -130 air replace #ice
execute if score jumpice.shrink state matches 9 if score jumpice.settings.layers state matches 2.. run fill -12 13 -163 -12 13 -131 air replace #ice
execute if score jumpice.shrink state matches 9 if score jumpice.settings.layers state matches 2.. run fill 22 13 -163 22 13 -131 air replace #ice
execute if score jumpice.shrink state matches 9 if score jumpice.settings.layers state matches 3.. run fill -12 8 -164 22 8 -164 air replace #ice
execute if score jumpice.shrink state matches 9 if score jumpice.settings.layers state matches 3.. run fill -12 8 -130 22 8 -130 air replace #ice
execute if score jumpice.shrink state matches 9 if score jumpice.settings.layers state matches 3.. run fill -12 8 -163 -12 8 -131 air replace #ice
execute if score jumpice.shrink state matches 9 if score jumpice.settings.layers state matches 3.. run fill 22 8 -163 22 8 -131 air replace #ice

## 第 10 步：33x33 -> 31x31
execute if score jumpice.shrink state matches 10 run fill -11 18 -163 21 18 -163 air replace #ice
execute if score jumpice.shrink state matches 10 run fill -11 18 -131 21 18 -131 air replace #ice
execute if score jumpice.shrink state matches 10 run fill -11 18 -162 -11 18 -132 air replace #ice
execute if score jumpice.shrink state matches 10 run fill 21 18 -162 21 18 -132 air replace #ice
execute if score jumpice.shrink state matches 10 if score jumpice.settings.layers state matches 2.. run fill -11 13 -163 21 13 -163 air replace #ice
execute if score jumpice.shrink state matches 10 if score jumpice.settings.layers state matches 2.. run fill -11 13 -131 21 13 -131 air replace #ice
execute if score jumpice.shrink state matches 10 if score jumpice.settings.layers state matches 2.. run fill -11 13 -162 -11 13 -132 air replace #ice
execute if score jumpice.shrink state matches 10 if score jumpice.settings.layers state matches 2.. run fill 21 13 -162 21 13 -132 air replace #ice
execute if score jumpice.shrink state matches 10 if score jumpice.settings.layers state matches 3.. run fill -11 8 -163 21 8 -163 air replace #ice
execute if score jumpice.shrink state matches 10 if score jumpice.settings.layers state matches 3.. run fill -11 8 -131 21 8 -131 air replace #ice
execute if score jumpice.shrink state matches 10 if score jumpice.settings.layers state matches 3.. run fill -11 8 -162 -11 8 -132 air replace #ice
execute if score jumpice.shrink state matches 10 if score jumpice.settings.layers state matches 3.. run fill 21 8 -162 21 8 -132 air replace #ice

## 第 11 步：31x31 -> 29x29
execute if score jumpice.shrink state matches 11 run fill -10 18 -162 20 18 -162 air replace #ice
execute if score jumpice.shrink state matches 11 run fill -10 18 -132 20 18 -132 air replace #ice
execute if score jumpice.shrink state matches 11 run fill -10 18 -161 -10 18 -133 air replace #ice
execute if score jumpice.shrink state matches 11 run fill 20 18 -161 20 18 -133 air replace #ice
execute if score jumpice.shrink state matches 11 if score jumpice.settings.layers state matches 2.. run fill -10 13 -162 20 13 -162 air replace #ice
execute if score jumpice.shrink state matches 11 if score jumpice.settings.layers state matches 2.. run fill -10 13 -132 20 13 -132 air replace #ice
execute if score jumpice.shrink state matches 11 if score jumpice.settings.layers state matches 2.. run fill -10 13 -161 -10 13 -133 air replace #ice
execute if score jumpice.shrink state matches 11 if score jumpice.settings.layers state matches 2.. run fill 20 13 -161 20 13 -133 air replace #ice
execute if score jumpice.shrink state matches 11 if score jumpice.settings.layers state matches 3.. run fill -10 8 -162 20 8 -162 air replace #ice
execute if score jumpice.shrink state matches 11 if score jumpice.settings.layers state matches 3.. run fill -10 8 -132 20 8 -132 air replace #ice
execute if score jumpice.shrink state matches 11 if score jumpice.settings.layers state matches 3.. run fill -10 8 -161 -10 8 -133 air replace #ice
execute if score jumpice.shrink state matches 11 if score jumpice.settings.layers state matches 3.. run fill 20 8 -161 20 8 -133 air replace #ice

## 第 12 步：29x29 -> 27x27
execute if score jumpice.shrink state matches 12 run fill -9 18 -161 19 18 -161 air replace #ice
execute if score jumpice.shrink state matches 12 run fill -9 18 -133 19 18 -133 air replace #ice
execute if score jumpice.shrink state matches 12 run fill -9 18 -160 -9 18 -134 air replace #ice
execute if score jumpice.shrink state matches 12 run fill 19 18 -160 19 18 -134 air replace #ice
execute if score jumpice.shrink state matches 12 if score jumpice.settings.layers state matches 2.. run fill -9 13 -161 19 13 -161 air replace #ice
execute if score jumpice.shrink state matches 12 if score jumpice.settings.layers state matches 2.. run fill -9 13 -133 19 13 -133 air replace #ice
execute if score jumpice.shrink state matches 12 if score jumpice.settings.layers state matches 2.. run fill -9 13 -160 -9 13 -134 air replace #ice
execute if score jumpice.shrink state matches 12 if score jumpice.settings.layers state matches 2.. run fill 19 13 -160 19 13 -134 air replace #ice
execute if score jumpice.shrink state matches 12 if score jumpice.settings.layers state matches 3.. run fill -9 8 -161 19 8 -161 air replace #ice
execute if score jumpice.shrink state matches 12 if score jumpice.settings.layers state matches 3.. run fill -9 8 -133 19 8 -133 air replace #ice
execute if score jumpice.shrink state matches 12 if score jumpice.settings.layers state matches 3.. run fill -9 8 -160 -9 8 -134 air replace #ice
execute if score jumpice.shrink state matches 12 if score jumpice.settings.layers state matches 3.. run fill 19 8 -160 19 8 -134 air replace #ice

## 第 13 步：27x27 -> 25x25
execute if score jumpice.shrink state matches 13 run fill -8 18 -160 18 18 -160 air replace #ice
execute if score jumpice.shrink state matches 13 run fill -8 18 -134 18 18 -134 air replace #ice
execute if score jumpice.shrink state matches 13 run fill -8 18 -159 -8 18 -135 air replace #ice
execute if score jumpice.shrink state matches 13 run fill 18 18 -159 18 18 -135 air replace #ice
execute if score jumpice.shrink state matches 13 if score jumpice.settings.layers state matches 2.. run fill -8 13 -160 18 13 -160 air replace #ice
execute if score jumpice.shrink state matches 13 if score jumpice.settings.layers state matches 2.. run fill -8 13 -134 18 13 -134 air replace #ice
execute if score jumpice.shrink state matches 13 if score jumpice.settings.layers state matches 2.. run fill -8 13 -159 -8 13 -135 air replace #ice
execute if score jumpice.shrink state matches 13 if score jumpice.settings.layers state matches 2.. run fill 18 13 -159 18 13 -135 air replace #ice
execute if score jumpice.shrink state matches 13 if score jumpice.settings.layers state matches 3.. run fill -8 8 -160 18 8 -160 air replace #ice
execute if score jumpice.shrink state matches 13 if score jumpice.settings.layers state matches 3.. run fill -8 8 -134 18 8 -134 air replace #ice
execute if score jumpice.shrink state matches 13 if score jumpice.settings.layers state matches 3.. run fill -8 8 -159 -8 8 -135 air replace #ice
execute if score jumpice.shrink state matches 13 if score jumpice.settings.layers state matches 3.. run fill 18 8 -159 18 8 -135 air replace #ice

## 第 14 步：25x25 -> 23x23
execute if score jumpice.shrink state matches 14 run fill -7 18 -159 17 18 -159 air replace #ice
execute if score jumpice.shrink state matches 14 run fill -7 18 -135 17 18 -135 air replace #ice
execute if score jumpice.shrink state matches 14 run fill -7 18 -158 -7 18 -136 air replace #ice
execute if score jumpice.shrink state matches 14 run fill 17 18 -158 17 18 -136 air replace #ice
execute if score jumpice.shrink state matches 14 if score jumpice.settings.layers state matches 2.. run fill -7 13 -159 17 13 -159 air replace #ice
execute if score jumpice.shrink state matches 14 if score jumpice.settings.layers state matches 2.. run fill -7 13 -135 17 13 -135 air replace #ice
execute if score jumpice.shrink state matches 14 if score jumpice.settings.layers state matches 2.. run fill -7 13 -158 -7 13 -136 air replace #ice
execute if score jumpice.shrink state matches 14 if score jumpice.settings.layers state matches 2.. run fill 17 13 -158 17 13 -136 air replace #ice
execute if score jumpice.shrink state matches 14 if score jumpice.settings.layers state matches 3.. run fill -7 8 -159 17 8 -159 air replace #ice
execute if score jumpice.shrink state matches 14 if score jumpice.settings.layers state matches 3.. run fill -7 8 -135 17 8 -135 air replace #ice
execute if score jumpice.shrink state matches 14 if score jumpice.settings.layers state matches 3.. run fill -7 8 -158 -7 8 -136 air replace #ice
execute if score jumpice.shrink state matches 14 if score jumpice.settings.layers state matches 3.. run fill 17 8 -158 17 8 -136 air replace #ice

## 第 15 步：23x23 -> 21x21
execute if score jumpice.shrink state matches 15 run fill -6 18 -158 16 18 -158 air replace #ice
execute if score jumpice.shrink state matches 15 run fill -6 18 -136 16 18 -136 air replace #ice
execute if score jumpice.shrink state matches 15 run fill -6 18 -157 -6 18 -137 air replace #ice
execute if score jumpice.shrink state matches 15 run fill 16 18 -157 16 18 -137 air replace #ice
execute if score jumpice.shrink state matches 15 if score jumpice.settings.layers state matches 2.. run fill -6 13 -158 16 13 -158 air replace #ice
execute if score jumpice.shrink state matches 15 if score jumpice.settings.layers state matches 2.. run fill -6 13 -136 16 13 -136 air replace #ice
execute if score jumpice.shrink state matches 15 if score jumpice.settings.layers state matches 2.. run fill -6 13 -157 -6 13 -137 air replace #ice
execute if score jumpice.shrink state matches 15 if score jumpice.settings.layers state matches 2.. run fill 16 13 -157 16 13 -137 air replace #ice
execute if score jumpice.shrink state matches 15 if score jumpice.settings.layers state matches 3.. run fill -6 8 -158 16 8 -158 air replace #ice
execute if score jumpice.shrink state matches 15 if score jumpice.settings.layers state matches 3.. run fill -6 8 -136 16 8 -136 air replace #ice
execute if score jumpice.shrink state matches 15 if score jumpice.settings.layers state matches 3.. run fill -6 8 -157 -6 8 -137 air replace #ice
execute if score jumpice.shrink state matches 15 if score jumpice.settings.layers state matches 3.. run fill 16 8 -157 16 8 -137 air replace #ice

## 第 16 步：21x21 -> 19x19
execute if score jumpice.shrink state matches 16 run fill -5 18 -157 15 18 -157 air replace #ice
execute if score jumpice.shrink state matches 16 run fill -5 18 -137 15 18 -137 air replace #ice
execute if score jumpice.shrink state matches 16 run fill -5 18 -156 -5 18 -138 air replace #ice
execute if score jumpice.shrink state matches 16 run fill 15 18 -156 15 18 -138 air replace #ice
execute if score jumpice.shrink state matches 16 if score jumpice.settings.layers state matches 2.. run fill -5 13 -157 15 13 -157 air replace #ice
execute if score jumpice.shrink state matches 16 if score jumpice.settings.layers state matches 2.. run fill -5 13 -137 15 13 -137 air replace #ice
execute if score jumpice.shrink state matches 16 if score jumpice.settings.layers state matches 2.. run fill -5 13 -156 -5 13 -138 air replace #ice
execute if score jumpice.shrink state matches 16 if score jumpice.settings.layers state matches 2.. run fill 15 13 -156 15 13 -138 air replace #ice
execute if score jumpice.shrink state matches 16 if score jumpice.settings.layers state matches 3.. run fill -5 8 -157 15 8 -157 air replace #ice
execute if score jumpice.shrink state matches 16 if score jumpice.settings.layers state matches 3.. run fill -5 8 -137 15 8 -137 air replace #ice
execute if score jumpice.shrink state matches 16 if score jumpice.settings.layers state matches 3.. run fill -5 8 -156 -5 8 -138 air replace #ice
execute if score jumpice.shrink state matches 16 if score jumpice.settings.layers state matches 3.. run fill 15 8 -156 15 8 -138 air replace #ice

## 第 17 步：19x19 -> 17x17
execute if score jumpice.shrink state matches 17 run fill -4 18 -156 14 18 -156 air replace #ice
execute if score jumpice.shrink state matches 17 run fill -4 18 -138 14 18 -138 air replace #ice
execute if score jumpice.shrink state matches 17 run fill -4 18 -155 -4 18 -139 air replace #ice
execute if score jumpice.shrink state matches 17 run fill 14 18 -155 14 18 -139 air replace #ice
execute if score jumpice.shrink state matches 17 if score jumpice.settings.layers state matches 2.. run fill -4 13 -156 14 13 -156 air replace #ice
execute if score jumpice.shrink state matches 17 if score jumpice.settings.layers state matches 2.. run fill -4 13 -138 14 13 -138 air replace #ice
execute if score jumpice.shrink state matches 17 if score jumpice.settings.layers state matches 2.. run fill -4 13 -155 -4 13 -139 air replace #ice
execute if score jumpice.shrink state matches 17 if score jumpice.settings.layers state matches 2.. run fill 14 13 -155 14 13 -139 air replace #ice
execute if score jumpice.shrink state matches 17 if score jumpice.settings.layers state matches 3.. run fill -4 8 -156 14 8 -156 air replace #ice
execute if score jumpice.shrink state matches 17 if score jumpice.settings.layers state matches 3.. run fill -4 8 -138 14 8 -138 air replace #ice
execute if score jumpice.shrink state matches 17 if score jumpice.settings.layers state matches 3.. run fill -4 8 -155 -4 8 -139 air replace #ice
execute if score jumpice.shrink state matches 17 if score jumpice.settings.layers state matches 3.. run fill 14 8 -155 14 8 -139 air replace #ice

## 第 18 步：17x17 -> 15x15
execute if score jumpice.shrink state matches 18 run fill -3 18 -155 13 18 -155 air replace #ice
execute if score jumpice.shrink state matches 18 run fill -3 18 -139 13 18 -139 air replace #ice
execute if score jumpice.shrink state matches 18 run fill -3 18 -154 -3 18 -140 air replace #ice
execute if score jumpice.shrink state matches 18 run fill 13 18 -154 13 18 -140 air replace #ice
execute if score jumpice.shrink state matches 18 if score jumpice.settings.layers state matches 2.. run fill -3 13 -155 13 13 -155 air replace #ice
execute if score jumpice.shrink state matches 18 if score jumpice.settings.layers state matches 2.. run fill -3 13 -139 13 13 -139 air replace #ice
execute if score jumpice.shrink state matches 18 if score jumpice.settings.layers state matches 2.. run fill -3 13 -154 -3 13 -140 air replace #ice
execute if score jumpice.shrink state matches 18 if score jumpice.settings.layers state matches 2.. run fill 13 13 -154 13 13 -140 air replace #ice
execute if score jumpice.shrink state matches 18 if score jumpice.settings.layers state matches 3.. run fill -3 8 -155 13 8 -155 air replace #ice
execute if score jumpice.shrink state matches 18 if score jumpice.settings.layers state matches 3.. run fill -3 8 -139 13 8 -139 air replace #ice
execute if score jumpice.shrink state matches 18 if score jumpice.settings.layers state matches 3.. run fill -3 8 -154 -3 8 -140 air replace #ice
execute if score jumpice.shrink state matches 18 if score jumpice.settings.layers state matches 3.. run fill 13 8 -154 13 8 -140 air replace #ice

## 第 19 步：15x15 -> 13x13
execute if score jumpice.shrink state matches 19 run fill -2 18 -154 12 18 -154 air replace #ice
execute if score jumpice.shrink state matches 19 run fill -2 18 -140 12 18 -140 air replace #ice
execute if score jumpice.shrink state matches 19 run fill -2 18 -153 -2 18 -141 air replace #ice
execute if score jumpice.shrink state matches 19 run fill 12 18 -153 12 18 -141 air replace #ice
execute if score jumpice.shrink state matches 19 if score jumpice.settings.layers state matches 2.. run fill -2 13 -154 12 13 -154 air replace #ice
execute if score jumpice.shrink state matches 19 if score jumpice.settings.layers state matches 2.. run fill -2 13 -140 12 13 -140 air replace #ice
execute if score jumpice.shrink state matches 19 if score jumpice.settings.layers state matches 2.. run fill -2 13 -153 -2 13 -141 air replace #ice
execute if score jumpice.shrink state matches 19 if score jumpice.settings.layers state matches 2.. run fill 12 13 -153 12 13 -141 air replace #ice
execute if score jumpice.shrink state matches 19 if score jumpice.settings.layers state matches 3.. run fill -2 8 -154 12 8 -154 air replace #ice
execute if score jumpice.shrink state matches 19 if score jumpice.settings.layers state matches 3.. run fill -2 8 -140 12 8 -140 air replace #ice
execute if score jumpice.shrink state matches 19 if score jumpice.settings.layers state matches 3.. run fill -2 8 -153 -2 8 -141 air replace #ice
execute if score jumpice.shrink state matches 19 if score jumpice.settings.layers state matches 3.. run fill 12 8 -153 12 8 -141 air replace #ice

## 第 20 步：13x13 -> 11x11
execute if score jumpice.shrink state matches 20 run fill -1 18 -153 11 18 -153 air replace #ice
execute if score jumpice.shrink state matches 20 run fill -1 18 -141 11 18 -141 air replace #ice
execute if score jumpice.shrink state matches 20 run fill -1 18 -152 -1 18 -142 air replace #ice
execute if score jumpice.shrink state matches 20 run fill 11 18 -152 11 18 -142 air replace #ice
execute if score jumpice.shrink state matches 20 if score jumpice.settings.layers state matches 2.. run fill -1 13 -153 11 13 -153 air replace #ice
execute if score jumpice.shrink state matches 20 if score jumpice.settings.layers state matches 2.. run fill -1 13 -141 11 13 -141 air replace #ice
execute if score jumpice.shrink state matches 20 if score jumpice.settings.layers state matches 2.. run fill -1 13 -152 -1 13 -142 air replace #ice
execute if score jumpice.shrink state matches 20 if score jumpice.settings.layers state matches 2.. run fill 11 13 -152 11 13 -142 air replace #ice
execute if score jumpice.shrink state matches 20 if score jumpice.settings.layers state matches 3.. run fill -1 8 -153 11 8 -153 air replace #ice
execute if score jumpice.shrink state matches 20 if score jumpice.settings.layers state matches 3.. run fill -1 8 -141 11 8 -141 air replace #ice
execute if score jumpice.shrink state matches 20 if score jumpice.settings.layers state matches 3.. run fill -1 8 -152 -1 8 -142 air replace #ice
execute if score jumpice.shrink state matches 20 if score jumpice.settings.layers state matches 3.. run fill 11 8 -152 11 8 -142 air replace #ice

## 第 21 步：11x11 -> 9x9
execute if score jumpice.shrink state matches 21 run fill 0 18 -152 10 18 -152 air replace #ice
execute if score jumpice.shrink state matches 21 run fill 0 18 -142 10 18 -142 air replace #ice
execute if score jumpice.shrink state matches 21 run fill 0 18 -151 0 18 -143 air replace #ice
execute if score jumpice.shrink state matches 21 run fill 10 18 -151 10 18 -143 air replace #ice
execute if score jumpice.shrink state matches 21 if score jumpice.settings.layers state matches 2.. run fill 0 13 -152 10 13 -152 air replace #ice
execute if score jumpice.shrink state matches 21 if score jumpice.settings.layers state matches 2.. run fill 0 13 -142 10 13 -142 air replace #ice
execute if score jumpice.shrink state matches 21 if score jumpice.settings.layers state matches 2.. run fill 0 13 -151 0 13 -143 air replace #ice
execute if score jumpice.shrink state matches 21 if score jumpice.settings.layers state matches 2.. run fill 10 13 -151 10 13 -143 air replace #ice
execute if score jumpice.shrink state matches 21 if score jumpice.settings.layers state matches 3.. run fill 0 8 -152 10 8 -152 air replace #ice
execute if score jumpice.shrink state matches 21 if score jumpice.settings.layers state matches 3.. run fill 0 8 -142 10 8 -142 air replace #ice
execute if score jumpice.shrink state matches 21 if score jumpice.settings.layers state matches 3.. run fill 0 8 -151 0 8 -143 air replace #ice
execute if score jumpice.shrink state matches 21 if score jumpice.settings.layers state matches 3.. run fill 10 8 -151 10 8 -143 air replace #ice

## 第 22 步：9x9 -> 7x7
execute if score jumpice.shrink state matches 22 run fill 1 18 -151 9 18 -151 air replace #ice
execute if score jumpice.shrink state matches 22 run fill 1 18 -143 9 18 -143 air replace #ice
execute if score jumpice.shrink state matches 22 run fill 1 18 -150 1 18 -144 air replace #ice
execute if score jumpice.shrink state matches 22 run fill 9 18 -150 9 18 -144 air replace #ice
execute if score jumpice.shrink state matches 22 if score jumpice.settings.layers state matches 2.. run fill 1 13 -151 9 13 -151 air replace #ice
execute if score jumpice.shrink state matches 22 if score jumpice.settings.layers state matches 2.. run fill 1 13 -143 9 13 -143 air replace #ice
execute if score jumpice.shrink state matches 22 if score jumpice.settings.layers state matches 2.. run fill 1 13 -150 1 13 -144 air replace #ice
execute if score jumpice.shrink state matches 22 if score jumpice.settings.layers state matches 2.. run fill 9 13 -150 9 13 -144 air replace #ice
execute if score jumpice.shrink state matches 22 if score jumpice.settings.layers state matches 3.. run fill 1 8 -151 9 8 -151 air replace #ice
execute if score jumpice.shrink state matches 22 if score jumpice.settings.layers state matches 3.. run fill 1 8 -143 9 8 -143 air replace #ice
execute if score jumpice.shrink state matches 22 if score jumpice.settings.layers state matches 3.. run fill 1 8 -150 1 8 -144 air replace #ice
execute if score jumpice.shrink state matches 22 if score jumpice.settings.layers state matches 3.. run fill 9 8 -150 9 8 -144 air replace #ice
