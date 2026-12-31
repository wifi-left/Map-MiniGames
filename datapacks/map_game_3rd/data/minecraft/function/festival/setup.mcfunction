##
## 节日游戏（festival）：默认配置（由 map_main/setup 每次 /reload 调用；只补默认值，不覆盖设置/进行中状态）
## 说明：仅使用公共 state / board / number / temp，不新增任何计分项
##  - state：festival.state 存游戏状态（0 空闲 / 1 加载 / 2 准备 / 3..99 对局 / 100 结算）
##  - board：假名 holder 存配置（mode/time.setting/cfg.*）与运行时值（time/elapsed/phase/…）
##  - number：春节个人总分（玩家名 holder）；元旦结算时临时换算为剩余生命用于排名
##  - temp：函数内临时值
##

# 模式：0 春节·红包雨、1 元旦·烟花大战（默认春节）
execute unless score festival.mode board matches 0 unless score festival.mode board matches 1 run scoreboard players set festival.mode board 0

# 时长档位：0 短、1 中、2 长、3 超长（默认中；对应秒数由 calc_limit 按模式换算）
execute unless score festival.time.setting board matches 0..3 run scoreboard players set festival.time.setting board 1

# 准备倒计时（秒）、最少开始人数（默认 2，不设人数上限）
execute unless score festival.cfg.prep_seconds board matches 1.. run scoreboard players set festival.cfg.prep_seconds board 5
execute unless score festival.cfg.min_players board matches 1.. run scoreboard players set festival.cfg.min_players board 2

# 运行时共享值：只确保存在，不覆盖进行中的值
execute unless score festival.phase board matches 0.. run scoreboard players set festival.phase board 0
execute unless score festival.time board matches 0.. run scoreboard players set festival.time board 0
execute unless score festival.elapsed board matches 0.. run scoreboard players set festival.elapsed board 0
execute unless score festival.pcount board matches 0.. run scoreboard players set festival.pcount board 0
execute unless score festival.alive board matches 0.. run scoreboard players set festival.alive board 0
execute unless score festival.drop.count board matches 0.. run scoreboard players set festival.drop.count board 0
execute unless score festival.rank.max board matches 0.. run scoreboard players set festival.rank.max board 0
execute unless score festival.rank.tmp board matches 0.. run scoreboard players set festival.rank.tmp board 0
execute unless score festival.limit board matches 0.. run scoreboard players set festival.limit board 0
execute unless score festival.drop.kind board matches 0.. run scoreboard players set festival.drop.kind board 0

# 根据当前模式与时长档位计算本局时长（秒）
function minecraft:festival/calc_limit



