##
## 抢尾巴（tail_tag）：共享配置（由 map_main/setup 与 reset 调用；只补默认值，不覆盖设置/进行中状态）
## 说明：仅使用公共 state / board / number，不新增计分项
##  - state：tail_tag.state 存游戏状态；玩家名 holder 存玩家颜色（1..16，仅本游戏对局中）
##  - board：假名存配置与运行时值；玩家名 holder 存保护期剩余刻（tail_tag.prot 期间有效）
##  - number：玩家名 holder 存持有尾巴累计秒数（个人得分/排名依据）
##
scoreboard players add tail_tag.state state 0

# 每局时长（秒）：默认 120，告示牌循环 60/90/120/180
execute unless score tail_tag.limit board matches 60 unless score tail_tag.limit board matches 90 unless score tail_tag.limit board matches 120 unless score tail_tag.limit board matches 180 run scoreboard players set tail_tag.limit board 120

# 玩法配置（只补缺失）
execute unless score tail_tag.cfg.prep_seconds board matches 1.. run scoreboard players set tail_tag.cfg.prep_seconds board 5
execute unless score tail_tag.cfg.prot_ticks board matches 1.. run scoreboard players set tail_tag.cfg.prot_ticks board 40

# 颜色顺序游标（1..16 循环）
execute unless score tail_tag.next_color board matches 1..16 run scoreboard players set tail_tag.next_color board 1

# 运行时共享板值：只确保存在，不覆盖进行中的值
execute unless score tail_tag.time board matches 0.. run scoreboard players set tail_tag.time board 0
execute unless score tail_tag.phase board matches 0.. run scoreboard players set tail_tag.phase board 0
execute unless score tail_tag.pcount board matches 0.. run scoreboard players set tail_tag.pcount board 0
