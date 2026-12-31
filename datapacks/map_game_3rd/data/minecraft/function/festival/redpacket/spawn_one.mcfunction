##
## 节日游戏：春节·红包雨 生成 1 个掉落物（不递归；由 second 每秒补充时调用）
## 空域随机位置：x 2..52、y 29、z -400..-350
## 概率：普通红包 75%（+1~10）、金色福袋 10%（+5~20）、炸弹 15%（-1~-5 最低 0）
##
execute store result storage minecraft:temp festival_drop.x int 1 run random value 2..52
execute store result storage minecraft:temp festival_drop.z int 1 run random value -400..-350
execute store result score festival.drop.kind board run random value 1..100
execute if score festival.drop.kind board matches ..75 in minecraft:overworld run function minecraft:festival/redpacket/summon_normal with storage minecraft:temp festival_drop
execute if score festival.drop.kind board matches 76..85 in minecraft:overworld run function minecraft:festival/redpacket/summon_gold with storage minecraft:temp festival_drop
execute if score festival.drop.kind board matches 86..100 in minecraft:overworld run function minecraft:festival/redpacket/summon_bomb with storage minecraft:temp festival_drop

