##
## 兽圈争霸：对局进行中点击开始告示牌
##
execute if entity @s[tag=ranch.play] run return run tellraw @s ["§c兽圈争霸对局正在进行中，你已在本场对局中。"]
function minecraft:ranch/join
