##
## 节日游戏：按当前模式与时长档位（短/中/长/超长）计算本局时长（秒）到 festival.limit
## 春节：短 60 / 中 90 / 长 120 / 超长 180
## 元旦：短 120 / 中 180 / 长 240 / 超长 300
##

scoreboard players set festival.limit board 90
execute if score festival.mode board matches 0 if score festival.time.setting board matches 0 run scoreboard players set festival.limit board 60
execute if score festival.mode board matches 0 if score festival.time.setting board matches 1 run scoreboard players set festival.limit board 90
execute if score festival.mode board matches 0 if score festival.time.setting board matches 2 run scoreboard players set festival.limit board 120
execute if score festival.mode board matches 0 if score festival.time.setting board matches 3 run scoreboard players set festival.limit board 180
execute if score festival.mode board matches 1 if score festival.time.setting board matches 0 run scoreboard players set festival.limit board 120
execute if score festival.mode board matches 1 if score festival.time.setting board matches 1 run scoreboard players set festival.limit board 180
execute if score festival.mode board matches 1 if score festival.time.setting board matches 2 run scoreboard players set festival.limit board 240
execute if score festival.mode board matches 1 if score festival.time.setting board matches 3 run scoreboard players set festival.limit board 300
