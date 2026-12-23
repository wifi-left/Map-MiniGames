# 调试：躲猫猫魔法箭（瞬时穿墙，需以猎人身份执行；前方放一名伪装者可见命中）
function hideseek/fly_bow
tellraw @s [{text:"[躲猫猫调试] 魔法箭已发射（瞬时、无视墙体、伤害 7）。",color:"green"}]
return 1
