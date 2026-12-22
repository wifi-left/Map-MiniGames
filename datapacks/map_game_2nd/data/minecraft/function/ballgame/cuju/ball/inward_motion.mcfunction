# 蹴鞠：靠近边界墙的自由球给一个朝场内的初速度
data modify entity @s Motion[0] set value 0d
data modify entity @s Motion[1] set value 0d
data modify entity @s Motion[2] set value 0d
execute store result score cuju.bx board run data get entity @s Pos[0] 100
execute store result score cuju.bz board run data get entity @s Pos[2] 100
# 西墙（x=971）
execute if score cuju.bx board matches ..97350 run data modify entity @s Motion[0] set value 0.3d
execute if score cuju.bx board matches ..97350 run data modify entity @s Motion[1] set value 0.15d
# 东墙（x=999）
execute if score cuju.bx board matches 99650.. run data modify entity @s Motion[0] set value -0.3d
execute if score cuju.bx board matches 99650.. run data modify entity @s Motion[1] set value 0.15d
# 南墙（z=-225）
execute if score cuju.bz board matches ..-22250 run data modify entity @s Motion[2] set value 0.3d
execute if score cuju.bz board matches ..-22250 run data modify entity @s Motion[1] set value 0.15d
# 北墙（z=-121）
execute if score cuju.bz board matches -12350.. run data modify entity @s Motion[2] set value -0.3d
execute if score cuju.bz board matches -12350.. run data modify entity @s Motion[1] set value 0.15d