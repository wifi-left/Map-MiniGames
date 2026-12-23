# 通用命中反馈：粒子在受击目标处；击中音效在攻击者位置播放（音量 0.6，最小音量 0）
particle minecraft:block{block_state:{id:redstone_block,properties:{}}} ~ ~1.5 ~ 0 0 0 1 10
execute as @a[tag=gun.hit.attacker,limit=1] at @s run playsound minecraft:entity.arrow.hit_player player @a ~ ~ ~ 0.6 1 0
playsound minecraft:block.stone.break player @a[distance=..10,tag=!gun.hit.attacker] ~ ~ ~ 0.6 1 0
playsound minecraft:block.wood.hit player @a[distance=..10,tag=!gun.hit.attacker] ~ ~ ~ 0.5 2 0

return 1