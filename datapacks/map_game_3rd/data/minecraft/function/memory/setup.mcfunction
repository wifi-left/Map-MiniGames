##
## 记忆配对（memory）：默认配置（由 map_main/setup 每次 /reload 调用；只补默认值，不覆盖设置/进行中状态）
## 说明：state / board 仅用假名 holder 存全局状态与数据；个人累计总分存 number；
## 临时计分项 memory.sel / memory.cd 由 start 创建、结束时删除
##
scoreboard players add memory.state state 0

# ===== 可调设置（告示牌循环切换；只补默认值，不覆盖设置） =====
# 每人轮数：1 / 2 / 3，默认 1
execute unless score memory.rounds board matches 1..3 run scoreboard players set memory.rounds board 1
# 单轮翻牌限时（秒）：30 / 60 / 90 / 120，默认 60
execute unless score memory.limit board matches 30 unless score memory.limit board matches 60 unless score memory.limit board matches 90 unless score memory.limit board matches 120 run scoreboard players set memory.limit board 60

# ===== 固定配置（只补缺失） =====
execute unless score memory.cfg.show_seconds board matches 1.. run scoreboard players set memory.cfg.show_seconds board 3
execute unless score memory.cfg.prep_seconds board matches 1.. run scoreboard players set memory.cfg.prep_seconds board 5
execute unless score memory.cfg.transition_seconds board matches 1.. run scoreboard players set memory.cfg.transition_seconds board 3
execute unless score memory.cfg.rev_ticks board matches 1.. run scoreboard players set memory.cfg.rev_ticks board 30
execute unless score memory.cfg.cd_ticks board matches 1.. run scoreboard players set memory.cfg.cd_ticks board 40
execute unless score memory.cfg.min_players board matches 1.. run scoreboard players set memory.cfg.min_players board 1
execute unless score memory.cfg.card_pairs board matches 1.. run scoreboard players set memory.cfg.card_pairs board 8
execute unless score memory.setting.tmp board matches 0.. run scoreboard players set memory.setting.tmp board 0

# ===== 运行时共享值：只确保存在，不覆盖进行中的值 =====
execute unless score memory.time board matches 0.. run scoreboard players set memory.time board 0
execute unless score memory.phase board matches 0.. run scoreboard players set memory.phase board 0
execute unless score memory.round board matches 0.. run scoreboard players set memory.round board 0
execute unless score memory.pairs_left board matches 0.. run scoreboard players set memory.pairs_left board 8
execute unless score memory.pcount board matches 0.. run scoreboard players set memory.pcount board 0
execute unless score memory.turn.ok board matches 0.. run scoreboard players set memory.turn.ok board 0
