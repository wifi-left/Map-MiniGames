##
## 节日游戏：春节·红包雨 拾取结算（执行者为拾取玩家，执行位置在掉落物处）
## 随机分值：普通红包 +1~10、金色福袋 +5~20、炸弹 -1~-5（最低 0）；不把物品放进背包
##
execute if score festival.drop.kind board matches 1 store result score festival.score.gain temp run random value 1..10
execute if score festival.drop.kind board matches 2 store result score festival.score.gain temp run random value 5..20
execute if score festival.drop.kind board matches 3 store result score festival.score.gain temp run random value 1..5

execute if score festival.drop.kind board matches 1..2 run scoreboard players operation @s number += festival.score.gain temp
execute if score festival.drop.kind board matches 3 run scoreboard players operation @s number -= festival.score.gain temp
execute if score @s number matches ..0 run scoreboard players set @s number 0

execute if score festival.drop.kind board matches 1 at @s run playsound entity.experience_orb.pickup player @s ~ ~ ~ 1 1.2
execute if score festival.drop.kind board matches 2 at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1
execute if score festival.drop.kind board matches 3 at @s run playsound entity.tnt.primed player @s ~ ~ ~ 1 1
execute if score festival.drop.kind board matches 1 at @s run title @s actionbar [{"text":"红包 +","color":"green"},{"score":{"name":"festival.score.gain","objective":"temp"},"color":"yellow"},{"text":" 分","color":"green"}]
execute if score festival.drop.kind board matches 2 at @s run title @s actionbar [{"text":"金色福袋 +","color":"gold"},{"score":{"name":"festival.score.gain","objective":"temp"},"color":"yellow"},{"text":" 分","color":"gold"}]
execute if score festival.drop.kind board matches 3 at @s run title @s actionbar [{"text":"炸弹 -","color":"red"},{"score":{"name":"festival.score.gain","objective":"temp"},"color":"yellow"},{"text":" 分","color":"red"}]
