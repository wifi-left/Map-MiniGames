##
## 躲猫猫：嘲讽 3 秒窗口结束 → 成功 +3（倒地会提前清零窗口，不会走到这里）
##
execute unless entity @s[team=hide.play.ani] run return 0
execute if score @s hide.down matches 1.. run return run tellraw @s [{"text":"嘲讽失败。","color":"gray"}]
function hideseek/cp/add {n:3}
tellraw @s [{"text":"[躲猫猫] 嘲讽成功！贡献 +3",color:"green"}]
title @s title {"text":"嘲讽成功！","color":"gold","bold":true}
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.2 1
