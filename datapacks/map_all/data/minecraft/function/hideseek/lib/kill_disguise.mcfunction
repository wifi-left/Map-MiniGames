##
## 躲猫猫：解除玩家当前跟随的伪装方块（以玩家为 @s 执行）
##
tag @s add hide.seel
execute as @e[tag=hide.animals,tag=hide.cosplay] if score @s LRS_START_DJS = @a[tag=hide.seel,limit=1] park.uuid run kill @s
tag @s remove hide.seel
