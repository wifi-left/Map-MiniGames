# 清空全部枪械弹丸
function gun:cleanup/all
tellraw @s [{text:"已清空枪械弹丸。",color:"green"}]
return 1
