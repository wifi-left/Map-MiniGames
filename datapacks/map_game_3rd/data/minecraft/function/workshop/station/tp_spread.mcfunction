##
## 工坊大师：把执行者传送到当前工坊站位附近的散开位置（读取 storage workshop:tmp st.sx / st.sz）
## 组队共用一间工坊时使用（非宏函数，直接 function 调用，朝向 -90 0）
##
execute store result score workshop.tmp.sx board run data get storage workshop:tmp st.sx
execute store result score workshop.tmp.sz board run data get storage workshop:tmp st.sz
execute store result score workshop.tmp.ox board run random value -2..2
execute store result score workshop.tmp.oz board run random value -2..2
scoreboard players operation workshop.tmp.sx board += workshop.tmp.ox board
scoreboard players operation workshop.tmp.sz board += workshop.tmp.oz board
execute store result storage workshop:tmp st.sx int 1 run scoreboard players get workshop.tmp.sx board
execute store result storage workshop:tmp st.sz int 1 run scoreboard players get workshop.tmp.sz board
function workshop/station/tp with storage workshop:tmp st
