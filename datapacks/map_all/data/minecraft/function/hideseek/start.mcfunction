##
## 躲猫猫：开局（地图 / 人数 / 时长 / 分队 / 节点初始化 / 进入准备阶段）
## 状态：0=空闲，2=准备阶段（猎人锁定），1=追逐阶段
##
# 地图选择：0=随机，1=庄园之歌，2=洞窟之家，3=雪山
execute unless score hideseek.settings.map state matches 0..3 run scoreboard players set hideseek.settings.map state 0
scoreboard players operation hideseek.settings.map board = hideseek.settings.map state
execute if score hideseek.settings.map board matches 0 store result score hideseek.settings.map board run random value 1..3

# 载入本图配置（节点 / 出生点 / 补给箱 / 猎人点 / 安全点）
function hideseek/config/load
function hideseek/starting/reset
# 开局补给：清空后按战利品表填充
function hideseek/supply/fill_all

# 开局先清一遍参与者的残留物品/药水（随后分队会重新发装备和指南书）
execute as @a[team=hide.wait,gamemode=adventure] run function hideseek/cleanup_player_item

# 参与人数
scoreboard players set hide.n board 0
execute as @a[team=hide.wait,gamemode=adventure] run scoreboard players add hide.n board 1

# 准备时间：clamp(20 + 人数 × 0.5, 20, 30)
scoreboard players operation hide.prepare board = hide.n board
scoreboard players set 5 temp 5
scoreboard players set 10 temp 10
scoreboard players operation hide.prepare board *= 5 temp
scoreboard players operation hide.prepare board /= 10 temp
scoreboard players add hide.prepare board 20
execute if score hide.prepare board matches 31.. run scoreboard players set hide.prepare board 30
execute if score hide.prepare board matches ..19 run scoreboard players set hide.prepare board 20

# 追逐时间：clamp(120 + 人数 × 6, 180, 360)
scoreboard players operation hide.maxtime board = hide.n board
scoreboard players set 6 temp 6
scoreboard players operation hide.maxtime board *= 6 temp
scoreboard players add hide.maxtime board 120
execute if score hide.maxtime board matches 361.. run scoreboard players set hide.maxtime board 360
execute if score hide.maxtime board matches ..179 run scoreboard players set hide.maxtime board 180
scoreboard players operation hide.resttime board = hide.maxtime board

# 节点点亮耗时：3 秒 × clamp(动物数/8, 0.5, 2.5) → clamp(round(n*3/8), 2, 8)
scoreboard players operation hide.need board = hide.n board
scoreboard players set 3 temp 3
scoreboard players set 8 temp 8
scoreboard players operation hide.need board *= 3 temp
scoreboard players operation hide.need board /= 8 temp
execute if score hide.need board matches ..1 run scoreboard players set hide.need board 2
execute if score hide.need board matches 4.. run scoreboard players set hide.need board 5

# 重置玩家数据并分队
function hideseek/reset_players
function hideseek/roles/distribute

# 节点启用 + 准备阶段光柱展示
function hideseek/node/init
function hideseek/node/reveal

scoreboard players operation hide.huntgo board = hide.prepare board
scoreboard players set hide.gunlock board 20
scoreboard players set hide.supstage board 0
scoreboard players set hide.tickcnt board 0
scoreboard players set hide.winner board 0
scoreboard players set hide.state state 2

scoreboard players reset * die
team join hide.wait @a[tag=GLOBAL.SPEC,team=hide.play.ani]
team join hide.wait @a[tag=GLOBAL.SPEC,team=hide.play.hun]
gamemode spectator @a[tag=GLOBAL.SPEC,team=hide.wait]

# 准备阶段发一本指南书，方便新玩家趁准备时间阅读
execute as @a[team=hide.play.ani,gamemode=adventure] run function hideseek/guide/give
execute as @a[team=hide.play.hun,gamemode=adventure] run function hideseek/guide/give

tellraw @a[team=hide.play.ani] [{"text":"\n[躲猫猫] 猎人将在 ",color:"gold"},{"score":{"objective":"board","name":"hide.prepare"},"color":"yellow"},{"text":" 秒后出动，请抓紧时间分散并伪装。\n",color:"gold"}]
tellraw @a[team=hide.play.hun] [{"text":"\n[躲猫猫] 你将在 ",color:"gold"},{"score":{"objective":"board","name":"hide.prepare"},"color":"yellow"},{"text":" 秒后出动。\n",color:"gold"}]
