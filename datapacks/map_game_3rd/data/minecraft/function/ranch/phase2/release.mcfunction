##
## 兽圈争霸：释放捕获怪（执行者=怪物）
##
data merge entity @s {NoAI:0b,Invulnerable:0b,PersistenceRequired:1b,Motion:[0.0d,0.0d,0.0d]}
effect clear @s minecraft:resistance
effect give @s minecraft:glowing infinite 0 true
tag @s add ranch.mob.p2
# 清理阶段一对玩家的仇恨记录，阶段二只挑拨怪物互殴
data remove entity @s last_hurt_by_player
data remove entity @s last_hurt_by_player_memory_time
data remove entity @s last_hurt_by_mob
data remove entity @s ticks_since_last_hurt_by_mob
data remove entity @s angry_at
data remove entity @s anger_end_time
