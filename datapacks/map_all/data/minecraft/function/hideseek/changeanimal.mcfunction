##
## 躲猫猫：模仿脚下方块（玩家技能）
## 以玩家为 @s 执行
##
tag @s add seel
execute as @e[tag=hide.animals,tag=hide.cosplay] if score @s LRS_START_DJS = @a[tag=seel,limit=1] park.uuid run tag @s add shouldtp
tag @s remove seel

# 空气/不可见方块不允许伪装（#hideseek 通过 #bwplace 包含 replaceable）
execute at @s align xyz if block ~ ~-0.3 ~ air run return run function hideseek/changeanimal_fail
execute at @s align xyz if block ~ ~-0.3 ~ cave_air run return run function hideseek/changeanimal_fail
execute at @s align xyz if block ~ ~-0.3 ~ void_air run return run function hideseek/changeanimal_fail
execute at @s align xyz if block ~ ~-0.3 ~ light run return run function hideseek/changeanimal_fail
execute at @s align xyz if block ~ ~-0.3 ~ structure_void run return run function hideseek/changeanimal_fail

item replace block 0 2 0 container.0 with air
execute at @s align xyz if block ~ ~-0.3 ~ #hideseek run summon minecraft:block_display ~ ~ ~ {Invulnerable:1b,Tags:["hianimal","hide.animals","neww"],block_state:"minecraft:diamond_block"}
execute at @s align xyz if block ~ ~-0.3 ~ #hideseek run loot replace block 0 2 0 container.0 mine ~ ~-0.3 ~ shears[enchantments={"minecraft:silk_touch":1}]

# 方块不支持（不在 #hideseek，或拿不到物品：水/岩浆等）
execute at @s align xyz unless block ~ ~-0.3 ~ #hideseek run return run function hideseek/changeanimal_fail
execute at @s align xyz if block ~ ~-0.3 ~ #hideseek unless data block 0 2 0 Items[0] run return run function hideseek/changeanimal_fail

# 成功：套用新伪装，去掉原来的伪装
execute if data block 0 2 0 Items[0] as @e[tag=neww] run data modify entity @s block_state set from block 0 2 0 Items[0].id
scoreboard players reset @e[tag=shouldtp,limit=1]
kill @e[tag=shouldtp,limit=1]
tag @e[tag=neww] add hide.cosplay
team join hide.play.ani @e[tag=neww]
scoreboard players operation @e[tag=neww] LRS_START_DJS = @s park.uuid
tellraw @s ["\n§a   §l你的新身份为： ",{"nbt":"Items[0].id","block":"0 2 0","color":"gold",interpret:true},"\n"]

tag @e[tag=neww] remove neww
tag @e remove shouldtp

advancement grant @s only games/hide_block_animal
