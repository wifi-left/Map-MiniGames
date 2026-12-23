# 查看玩家枪械补弹/无限弹夹状态
execute if entity @s[tag=gun.reloading] run tellraw @s [{text:"[枪械] 补弹中 剩余:",color:"gold"},{score:{name:"@s",objective:"gun.reload.left"},color:"yellow"},{text:" / ",color:"gray"},{score:{name:"@s",objective:"gun.reload.total"},color:"yellow"},{text:" tick 槽位:",color:"gold"},{score:{name:"@s",objective:"gun.reload.slot"},color:"aqua"}]
execute unless entity @s[tag=gun.reloading] run tellraw @s [{text:"[枪械] 当前未在补弹。",color:"gray"}]
execute if entity @s[tag=gun.debug.infinite] run tellraw @s [{text:"[枪械] 无限弹夹：开启",color:"aqua"}]
return 1
