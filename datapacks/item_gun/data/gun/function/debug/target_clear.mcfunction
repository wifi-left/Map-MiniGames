# 清除所有调试靶子
kill @e[tag=gun.target_dummy]
tellraw @s [{text:"已清除枪械靶子。",color:"green"}]
return 1
