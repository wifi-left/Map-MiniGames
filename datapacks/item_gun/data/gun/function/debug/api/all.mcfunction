# 调试：依次发射函数 API 各行为档（需前方有靶子）
function gun:debug/api/line
function gun:debug/api/scatter
function gun:debug/api/pierce
function gun:debug/api/instant
function gun:debug/api/aoe
function gun:debug/api/fireball
function gun:debug/api/arrow
function gun:debug/api/shulker
function gun:debug/api/hook
tellraw @s [{text:"函数 API：全部行为档调试入口已执行",color:"green"}]
return 1
