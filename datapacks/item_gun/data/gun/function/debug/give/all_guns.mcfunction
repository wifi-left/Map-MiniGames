# 发放全部标准枪械
function gun:template/gun/pistol
function gun:template/gun/smg
function gun:template/gun/sniper
function gun:template/gun/anesthetic
tellraw @s [{text:"已发放全部标准枪械。",color:"green"}]
return 1
