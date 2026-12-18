##
## 节奏回响：调试——设置当前序列长度并按新长度重新生成序列从头播放
## 用法：/function minecraft:rhythm/debug/set_len {len:5}
## 状态要求：state 2..6 且存在存活玩家；严格校验：len 必须为 1..rhythm.cfg.max_len 的整数
## 小数/非数字类型、范围不符均拒绝并提示，清理调试临时数据后返回，不会用旧长度播放或报成功
##
# 每次调用先清理旧临时数据，避免残留参数干扰本次校验
function minecraft:rhythm/debug/clean_dbg

execute unless score rhythm.state state matches 2..6 run return run tellraw @s ["§c[节奏回响调试] 当前不在对局中（state=",{"score":{"name":"rhythm.state","objective":"state"}},"），无法设置长度。"]
execute unless entity @a[team=rhythm,tag=rhythm.alive] run return run tellraw @s ["§c[节奏回响调试] 当前没有存活玩家。"]

# 先写入临时存储，便于严格校验整数类型
$data modify storage rhythm:temp dbg_force set value {len:$(len)}

# 校验 len 为严格整数（拒绝小数与字符串/复合等非数字类型）
scoreboard players set rhythm.dbg.bad board 0
scoreboard players set rhythm.dbg.len board 0
execute store result score rhythm.dbg.len board run data get storage rhythm:temp dbg_force.len
execute store result storage rhythm:temp dbg_norm.note int 1 run scoreboard players get rhythm.dbg.len board
function minecraft:rhythm/debug/verify_len with storage rhythm:temp dbg_norm
execute if score rhythm.dbg.bad board matches 1 run tellraw @s ["§c[节奏回响调试] len 必须为整数（范围 1..",{"score":{"name":"rhythm.cfg.max_len","objective":"board"}},"）。"]
execute if score rhythm.dbg.bad board matches 1 run function minecraft:rhythm/debug/clean_dbg
execute if score rhythm.dbg.bad board matches 1 run return 0

# 校验 len 范围（1..rhythm.cfg.max_len）
execute unless score rhythm.dbg.len board matches 1.. run tellraw @s ["§c[节奏回响调试] len 必须在 1..",{"score":{"name":"rhythm.cfg.max_len","objective":"board"}}," 之间（当前 ",{"score":{"name":"rhythm.dbg.len","objective":"board"}},"）。"]
execute unless score rhythm.dbg.len board matches 1.. run function minecraft:rhythm/debug/clean_dbg
execute unless score rhythm.dbg.len board matches 1.. run return 0
execute if score rhythm.dbg.len board > rhythm.cfg.max_len board run tellraw @s ["§c[节奏回响调试] len 不能超过 rhythm.cfg.max_len（当前上限 ",{"score":{"name":"rhythm.cfg.max_len","objective":"board"}},"，传入 ",{"score":{"name":"rhythm.dbg.len","objective":"board"}},"）。"]
execute if score rhythm.dbg.len board > rhythm.cfg.max_len board run function minecraft:rhythm/debug/clean_dbg
execute if score rhythm.dbg.len board > rhythm.cfg.max_len board run return 0

# 校验通过后按新长度重新生成随机序列并从头播放
scoreboard players operation rhythm.len board = rhythm.dbg.len board
data modify storage rhythm:state seq set value []
scoreboard players set rhythm.gen.i board 0
function minecraft:rhythm/seq/gen
function minecraft:rhythm/debug/play_now
tellraw @s ["§a[节奏回响调试] 已重新生成长度 ",{"score":{"name":"rhythm.len","objective":"board"}}," 的序列并从头播放：",{"nbt":"seq","storage":"rhythm:state"}]
function minecraft:rhythm/debug/clean_dbg
return 0
