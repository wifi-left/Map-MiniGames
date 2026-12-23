# 玩家按 F 后枪械在副手：互换回原位，并按是否在补弹决定取消或开始补弹
# 保存当前主手（原副手）物品到临时槽 9
execute in overworld run item replace block 0 -64 0 container.9 from entity @s weapon.mainhand
# 枪械回到主手
item replace entity @s weapon.mainhand from entity @s weapon.offhand
# 原副手物品回到副手
execute in overworld run item replace entity @s weapon.offhand from block 0 -64 0 container.9
execute in overworld run item replace block 0 -64 0 container.9 with air
# 已在补弹则取消，否则尝试开始补弹
execute if entity @s[tag=gun.reloading] run return run function gun:reload/cancel
function gun:reload/start
return 1
