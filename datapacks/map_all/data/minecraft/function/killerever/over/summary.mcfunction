##
## 密室杀手：结算 —— 谁击杀了杀手 + 最后谁存活
## 在 over.mcfunction 里、转旁观和清标签之前调用
##
# 杀手阵亡名单
execute if entity @a[tag=killer.killer,gamemode=spectator] run tellraw @a ["\n§c    杀手阵亡：\n"]
execute as @a[tag=killer.killer,gamemode=spectator] run function minecraft:killerever/over/summary_dead
# 最后存活
execute if entity @a[team=play.killer,gamemode=adventure] run tellraw @a ["\n§a    最后存活：",{"selector":"@a[team=play.killer,gamemode=adventure]"},"\n"]
execute unless entity @a[team=play.killer,gamemode=adventure] run tellraw @a ["\n§a    最后存活：§7无\n"]
