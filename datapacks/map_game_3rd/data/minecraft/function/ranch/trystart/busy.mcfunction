##
## 兽圈争霸：对局进行中点击开始告示牌
##
execute if score ranch.state state matches 1 if entity @s[team=ranch,gamemode=adventure] run return run tellraw @s ["§c兽圈争霸对局正在进行中，你已在本场对局中。"]
execute if entity @s[team=ranch.red] run return run tellraw @s ["§c兽圈争霸对局正在进行中，你已在本场对局中。"]
execute if entity @s[team=ranch.blue] run return run tellraw @s ["§c兽圈争霸对局正在进行中，你已在本场对局中。"]
function minecraft:ranch/join
