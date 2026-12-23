# 重置补弹状态：若正在补弹则恢复目标槽位原余弹与外观，同时重置开火冷却
execute if entity @s[tag=gun.reloading] run return run function gun:reload/cancel
function gun:reload/clear_state
scoreboard players reset @s gun.cooldown
tellraw @s [{text:"已重置枪械补弹状态。",color:"green"}]
return 1
