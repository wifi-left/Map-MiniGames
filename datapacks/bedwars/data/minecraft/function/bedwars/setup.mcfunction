##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
scoreboard objectives modify bw.info displayname ["\u00a7e\u00a7l起床战争"]

bossbar add minigames:bedwars "起床战争"

# 公共重置 API 的可配置参数（state 计分板）
# 单批最多修改的方块数：默认 32768（约一层）。调大 → 批次数更少、重置更快，但单次卡顿更明显
# 不要超过游戏规则 max_block_modifications，API 会自动夹紧到该上限
scoreboard players set bw.max_blocks_per_copy state 10000
# 每批之间的间隔 tick：1 = 每 tick 推进一批
scoreboard players set bw.reset.interval state 1

# 写入地图定点配置（storage bedwars:points）
function bedwars/resets/points/config

# 地图注册表（顺序 / 名称 / 支持的最大队伍数都在 bedwars:maps 里）
function bedwars/maps/config

# 大厅选项默认值（已有进度就保持）
scoreboard players add bw.map board 0
scoreboard players add bw.teamcount state 0

# 8 队（bw.orange / bw.black / bw.white / bw.pink）的队伍属性已在存档里配置好，这里不再重复 setup

# 自毁床检测计分项（统计玩家挖掉了多少张该颜色的床；绿色床是 lime_bed）
scoreboard objectives remove pickblue
scoreboard objectives remove pickgreen
scoreboard objectives remove pickyellow
scoreboard objectives remove pickred
scoreboard objectives add pickblue minecraft.mined:minecraft.blue_bed
scoreboard objectives add pickgreen minecraft.mined:minecraft.lime_bed
scoreboard objectives add pickyellow minecraft.mined:minecraft.yellow_bed
scoreboard objectives add pickred minecraft.mined:minecraft.red_bed
scoreboard objectives remove pickorange
scoreboard objectives remove pickblack
scoreboard objectives remove pickwhite
scoreboard objectives remove pickpink
scoreboard objectives add pickorange minecraft.mined:minecraft.orange_bed
scoreboard objectives add pickblack minecraft.mined:minecraft.black_bed
scoreboard objectives add pickwhite minecraft.mined:minecraft.white_bed
scoreboard objectives add pickpink minecraft.mined:minecraft.pink_bed


