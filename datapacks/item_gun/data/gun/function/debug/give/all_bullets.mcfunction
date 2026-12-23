# 发放全部标准子弹
function gun:template/bullet/all
tellraw @s [{text:"已发放全部标准子弹。",color:"green"}]
return 1
