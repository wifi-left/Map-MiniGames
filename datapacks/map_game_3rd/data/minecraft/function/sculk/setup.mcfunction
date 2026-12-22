##
## 幽匿潜行：共享配置数据（由 map_main/setup 每次 reload 调用）
## 只补默认值，避免 /reload 覆盖进行中的对局或告示牌设置。
##
scoreboard players add sculk.state state 0
scoreboard objectives add sculk.respawn_sec dummy "幽匿潜行|复活秒数"

# 每局时长（秒）：告示牌循环 120/180/240/300，默认 240
execute unless score sculk.limit board matches 120 unless score sculk.limit board matches 180 unless score sculk.limit board matches 240 unless score sculk.limit board matches 300 run scoreboard players set sculk.limit board 240

# 玩法数值配置（默认值；只补缺失，保留手动修改）
execute unless score sculk.cfg.prep_seconds board matches 0.. run scoreboard players set sculk.cfg.prep_seconds board 5
execute unless score sculk.cfg.gem_need board matches 1.. run scoreboard players set sculk.cfg.gem_need board 3
execute unless score sculk.cfg.gem_points board matches 1.. run scoreboard players set sculk.cfg.gem_points board 6
execute unless score sculk.cfg.gem_interval board matches 1.. run scoreboard players set sculk.cfg.gem_interval board 15
execute unless score sculk.cfg.chest_cd board matches 1.. run scoreboard players set sculk.cfg.chest_cd board 15
execute unless score sculk.cfg.warden_need board matches 1.. run scoreboard players set sculk.cfg.warden_need board 3
execute unless score sculk.cfg.warden_life board matches 1.. run scoreboard players set sculk.cfg.warden_life board 30
execute unless score sculk.cfg.mob_per_player board matches 1.. run scoreboard players set sculk.cfg.mob_per_player board 5
execute unless score sculk.cfg.max_mobs board matches 1.. run scoreboard players set sculk.cfg.max_mobs board 30
execute unless score sculk.cfg.mob_interval board matches 1.. run scoreboard players set sculk.cfg.mob_interval board 5
execute unless score sculk.cfg.final_shorten board matches 0.. run scoreboard players set sculk.cfg.final_shorten board 30
execute unless score sculk.cfg.respawn_seconds board matches 1.. run scoreboard players set sculk.cfg.respawn_seconds board 3
