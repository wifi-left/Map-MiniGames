##
## 躲猫猫：近战命中入口（由 advancement hideseek/knife_hurt 触发，以被击中玩家为 @s）
##
advancement revoke @s only hideseek/knife_hurt
execute unless score hide.state state matches 1 run return 0
execute unless entity @s[team=hide.play.ani,gamemode=adventure] run return 0
execute if score @s hide.down matches 1.. run return 0
function hideseek/down/hit {dmg:5}
