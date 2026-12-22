##
## 掉落（platform_drop）：共享配置（由 map_main/setup 与 reset 调用；只补默认值，不覆盖进行中状态）
##
scoreboard players add platform_drop.state state 0

# 每局时长（秒）：默认 120，告示牌循环 60/90/120/180
execute unless score platform_drop.limit board matches 60 unless score platform_drop.limit board matches 90 unless score platform_drop.limit board matches 120 unless score platform_drop.limit board matches 180 run scoreboard players set platform_drop.limit board 120

# 玩法配置（只补缺失）
execute unless score platform_drop.cfg.prep_seconds board matches 1.. run scoreboard players set platform_drop.cfg.prep_seconds board 5
execute unless score platform_drop.cfg.total_cells board matches 1.. run scoreboard players set platform_drop.cfg.total_cells board 441
execute unless score platform_drop.cfg.max_colors board matches 1.. run scoreboard players set platform_drop.cfg.max_colors board 16

# 颜色顺序游标（1..16 循环）
execute unless score platform_drop.next_color board matches 1..16 run scoreboard players set platform_drop.next_color board 1

# 运行时共享板值：只确保存在，不覆盖进行中的值
execute unless score platform_drop.time board matches 0.. run scoreboard players set platform_drop.time board 0
execute unless score platform_drop.phase board matches 0.. run scoreboard players set platform_drop.phase board 0
execute unless score platform_drop.converted board matches 0.. run scoreboard players set platform_drop.converted board 0
execute unless score platform_drop.pcount board matches 0.. run scoreboard players set platform_drop.pcount board 0
