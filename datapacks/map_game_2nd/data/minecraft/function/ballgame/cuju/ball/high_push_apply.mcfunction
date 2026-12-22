# 蹴鞠：朝中心 z=-173 施加水平初速度，仅修改 z（不修改 x/y）
execute store result score cuju.bz board run data get entity @s Pos[2] 100
execute if score cuju.bz board matches ..-17301 run data modify entity @s Motion[2] set value 0.2d
execute if score cuju.bz board matches -17299.. run data modify entity @s Motion[2] set value -0.2d