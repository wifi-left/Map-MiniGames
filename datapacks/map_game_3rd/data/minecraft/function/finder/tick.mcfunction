execute if score finder.mode board matches 1 run function minecraft:finder/collect/tick
execute if score finder.mode board matches 1 run return 0
# 准备阶段全员离场（如被跳局移至 play.total）：直接结算
execute if score finder.state state matches 2 unless entity @a[team=finder,gamemode=adventure] run return run function minecraft:finder/over/timeout
execute as @e[tag=finder.eggs.interaction,type=interaction] run function minecraft:finder/egg_whether_find
kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{finder:coin}}}}]