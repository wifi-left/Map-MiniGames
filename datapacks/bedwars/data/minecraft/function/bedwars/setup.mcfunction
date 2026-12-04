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


