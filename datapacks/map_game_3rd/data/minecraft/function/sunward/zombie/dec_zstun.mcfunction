##
## 阳光守卫战：僵尸 zstun 递减（#sunward.d.zstun temp 已加载；写回实体 data.sunward.zstun）
##
scoreboard players remove #sunward.d.zstun temp 1
execute store result entity @s data.sunward.zstun int 1 run scoreboard players get #sunward.d.zstun temp
