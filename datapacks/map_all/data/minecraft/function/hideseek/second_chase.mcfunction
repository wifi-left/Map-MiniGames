##
## 躲猫猫：追逐阶段每秒逻辑
##
scoreboard players remove hide.resttime board 1

# 猎人出发后的节点点亮保护期（15 秒）
execute if score hide.litlock board matches 1.. run scoreboard players remove hide.litlock board 1
execute if score hide.litlock board matches 1.. run title @a[team=hide.play.ani] actionbar [{"text":"节点保护期：","color":"gold"},{"score":{"name":"hide.litlock","objective":"board"},"color":"yellow"},{"text":" 秒后可开始点亮","color":"gold"}]

# 存活 CP：每 20 秒 +1，上限 6（倒地期间暂停）
execute as @a[team=hide.play.ani,gamemode=adventure,scores={hide.down=0}] run scoreboard players add @s hide.survtime 1
execute as @a[team=hide.play.ani,gamemode=adventure,scores={hide.down=0,hide.survtime=20..}] run function hideseek/cp/survive

# 倒地 / 救援 / 转化
execute as @a[team=hide.play.ani,gamemode=adventure,scores={hide.down=1..}] run function hideseek/down/tick_one

# 补给阶段（40% / 70% 刷新补给箱）——先算进度，供节点点亮时判断是否已过 70%
function hideseek/supply/stage

# 节点
function hideseek/node/second_begin
function hideseek/node/probe_ani
function hideseek/node/probe_hun
function hideseek/node/decay

# 70% 进度后若节点仍未集齐 → 高亮全部启用节点（此后高亮永不移除）
execute if score hide.prog board matches 70.. if score hide.nodehint board matches 0 run function hideseek/node/late_reveal_check

# 嘲讽
execute as @a[team=hide.play.ani,scores={hide.tauntwin=1..}] run function hideseek/ab/taunt_tick

# 烟雾倒计时
execute as @a[team=hide.play.ani,scores={hide.smoke=1..}] run scoreboard players remove @s hide.smoke 1
execute as @a[team=hide.play.hun,scores={hide.smoke=1..}] run scoreboard players remove @s hide.smoke 1

# 气息 / 心跳
function hideseek/track/breath
function hideseek/track/heartbeat

# 定期贡献排行榜（45 秒一次）
scoreboard players add hide.ranktimer board 1
execute if score hide.ranktimer board matches 45.. run function hideseek/rank/show
execute if score hide.ranktimer board matches 45.. run scoreboard players set hide.ranktimer board 0

# 开局 20 秒枪械禁用倒计时
execute if score hide.gunlock board matches 1.. run scoreboard players remove hide.gunlock board 1

# 胜负判定（每次判定前都确认仍处于追逐阶段，避免重复结算）
function hideseek/node/wincheck
execute if score hide.state state matches 1 if score hide.animalscount board matches ..0 run function hideseek/gameover/hunt
execute if score hide.state state matches 1 if score hide.huntscount board matches ..0 run function hideseek/gameover/nohunt
execute if score hide.state state matches 1 if score hide.resttime board matches ..0 run function hideseek/gameover/timeout
