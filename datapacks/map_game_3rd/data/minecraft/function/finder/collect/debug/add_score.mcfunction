##
## 采蜜大作战：给自己加分
## 用法：/function finder/collect/debug/add_score {score:3}
##
$scoreboard players add @s finder.score $(score)
$tellraw @s ["§a[采蜜大作战调试] 得分已增加 $(score)，当前 ",{"score":{"name":"@s","objective":"finder.score"}},"。"]
