##
## 工坊大师：Bingo 点亮后给单个队友发送音效与标题（宏 bfb 提供行列与目标名）
##
playsound entity.player.levelup player @s ~ ~ ~ 1 1 1
execute if score workshop.bingo.firstlink board matches 1 run title @s title {"text":"★ Bingo 连线达成！","color":"gold","bold":true}
execute if score workshop.bingo.firstlink board matches 0 run title @s title {"text":"Bingo 点亮成功！","color":"green","bold":true}
function workshop/bingo/fb_sub with storage workshop:tmp bfb
