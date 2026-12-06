##
## 密室杀手：换位失败（存活玩家不足）
##
tellraw @s ["§c至少需要 3 名存活玩家才能使用空间互换。"]
playsound block.anvil.land player @s ~ ~ ~ 1 0.8 0
tag @a remove killer.swap.a
tag @a remove killer.swap.b
tag @a remove killer.swap.self
