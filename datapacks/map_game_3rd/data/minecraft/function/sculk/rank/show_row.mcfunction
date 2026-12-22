##
## 幽匿潜行：输出一名玩家的排名行（执行者为玩家）
##
execute if entity @s[tag=sculk.escaped] run tellraw @a[team=sculk] ["§6§l第 ",{"score":{"name":"@s","objective":"sculk.rank"},"color":"yellow"}," 名 §a",{"selector":"@s","color":"aqua"}," §7| §a已逃离（第 ",{"score":{"name":"@s","objective":"sculk.order"},"color":"green"},{"text":" 名）","color":"green"}]
execute unless entity @s[tag=sculk.escaped] run tellraw @a[team=sculk] ["§6§l第 ",{"score":{"name":"@s","objective":"sculk.rank"},"color":"yellow"}," 名 §e",{"selector":"@s","color":"aqua"}," §7| §b携带宝石 ",{"score":{"name":"@s","objective":"sculk.gems"},"color":"yellow"},{"text":" 颗","color":"aqua"}]
