# 在标记位置生成点燃 TNT（fuse 60~80 tick）
execute store result storage minecraft:temp pillar_event.fuse int 1 run random value 60..80
function minecraft:pillar/event/tnt_rain/summon_one with storage minecraft:temp pillar_event
