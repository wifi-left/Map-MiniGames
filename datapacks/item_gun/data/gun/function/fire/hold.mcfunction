# 全自动开火通道：按住右键时 using_item 每 tick 触发
execute unless data entity @s {SelectedItem:{components:{"minecraft:custom_data":{gun_data:{is_gun:true}}}}} run return fail

# 补弹期间只提示、不打断补弹（节流）；半自动/全自动统一走 using_item 提示
execute if entity @s[tag=gun.reloading] run return run function gun:fire/hold_reloading

# 非全自动枪械不通过本通道连发
execute unless data entity @s {SelectedItem:{components:{"minecraft:custom_data":{gun_data:{fire_mode:"auto"}}}}} run return fail
# 开火间隔：冷却中（>0）时阻挡，gun:main 每 tick 对冷却中玩家递减
execute if score @s gun.cooldown matches 1.. run return fail
function gun:fire/auto_once
return 1
