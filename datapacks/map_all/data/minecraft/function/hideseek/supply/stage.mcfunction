##
## 躲猫猫：补给阶段推进（追逐进度 40% / 70% 时各开放一次新的领取阶段）
##
scoreboard players operation hide.prog board = hide.maxtime board
scoreboard players operation hide.prog board -= hide.resttime board
scoreboard players set 100 temp 100
scoreboard players operation hide.prog board *= 100 temp
scoreboard players operation hide.prog board /= hide.maxtime board
execute if score hide.prog board matches 40.. if score hide.supstage board matches ..0 run tellraw @a [{"text":"\n[躲猫猫] ",color:"gold"},{"text":"补给刷新（阶段 2）：打开补给箱获取新道具。",color:"green"}]
execute if score hide.prog board matches 40.. if score hide.supstage board matches ..0 run function hideseek/supply/refill_all
execute if score hide.prog board matches 40.. if score hide.supstage board matches ..0 run scoreboard players set hide.supstage board 1
execute if score hide.prog board matches 70.. if score hide.supstage board matches ..1 run tellraw @a [{"text":"\n[躲猫猫] ",color:"gold"},{"text":"补给刷新（阶段 3）：打开补给箱获取新道具。",color:"green"}]
execute if score hide.prog board matches 70.. if score hide.supstage board matches ..1 run function hideseek/supply/refill_all
execute if score hide.prog board matches 70.. if score hide.supstage board matches ..1 run scoreboard players set hide.supstage board 2
