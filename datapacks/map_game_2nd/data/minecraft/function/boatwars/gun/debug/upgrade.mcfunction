# 调试：直接提升一级 btw.gunspeed（验证船炮速度换算与经验消耗流程）
scoreboard players add @s btw.gunspeed 1
tellraw @s ["§a[船炮调试] 已将船炮速度升级为：",{"score":{"name":"@s","objective":"btw.gunspeed"},"color":"aqua"}]
return 1
