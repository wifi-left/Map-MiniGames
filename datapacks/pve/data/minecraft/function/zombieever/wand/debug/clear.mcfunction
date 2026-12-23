# 调试：清除 pve 魔法棒靶子与引擎弹丸
kill @e[tag=pve.wand.debug]
function gun:cleanup/all
tellraw @s [{text:"[pve 魔法棒调试] 已清理靶子与全部枪械弹丸。",color:"green"}]
return 1
