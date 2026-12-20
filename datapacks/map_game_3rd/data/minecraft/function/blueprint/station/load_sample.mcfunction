##
## 蓝图筑造：为执行者当前建造台先同时清空建筑区与参考区，再随机抽取样板并放置到参考区
## 注意：模板可能不含空气，因此每次加载前必须先 fill 清空参考区
##
function blueprint/station/coords
execute in minecraft:overworld run function blueprint/station/clear_both with storage blueprint:tmp st
execute in minecraft:overworld run function blueprint/station/clear_overflow with storage blueprint:tmp st

execute store result score blueprint.tmp.sample.max board run data get storage blueprint:data samples
execute unless score blueprint.tmp.sample.max board matches 1.. run return 0
function blueprint/sample/roll

scoreboard players operation blueprint.tmp.sample.i board = @s blueprint.sample
scoreboard players remove blueprint.tmp.sample.i board 1
execute store result storage blueprint:tmp pick.i int 1 run scoreboard players get blueprint.tmp.sample.i board
function blueprint/sample/get with storage blueprint:tmp pick

data modify storage blueprint:tmp st.id set from storage blueprint:tmp cur.id
execute in minecraft:overworld run function blueprint/station/place with storage blueprint:tmp st
