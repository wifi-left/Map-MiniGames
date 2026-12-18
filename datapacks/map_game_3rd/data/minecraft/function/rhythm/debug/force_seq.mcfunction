##
## 节奏回响：调试——强制设置当前序列并立即从头播放
## 用法：/function minecraft:rhythm/debug/force_seq {seq:[3,3,7],len:3}
## 兼容写法（seq 以 SNBT 字符串传入）：/function minecraft:rhythm/debug/force_seq {seq:"[3,3,7]",len:3}
## 状态要求：state 2..6 且存在存活玩家；严格校验：len 为 1..rhythm.cfg.max_len 的整数，seq 为长度等于 len 的整数列表且音符 1..8
## 小数/非数字类型、范围或长度不符均拒绝并提示，清理调试临时数据后返回，不会用旧序列播放或报成功
##

# 每次调用先清理旧临时数据，避免残留参数干扰本次校验
function minecraft:rhythm/debug/clean_dbg

# 状态与存活玩家校验
execute unless score rhythm.state state matches 2..6 run return run tellraw @s ["§c[节奏回响调试] 当前不在对局中（state=",{"score":{"name":"rhythm.state","objective":"state"}},"），无法设置序列。"]
execute unless entity @a[team=rhythm,tag=rhythm.alive] run return run tellraw @s ["§c[节奏回响调试] 当前没有存活玩家，无法设置播放序列。"]

# 先写入临时存储，便于校验长度与音符合法性
$data modify storage rhythm:temp dbg_force set value {seq:$(seq),len:$(len)}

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

# 校验 seq 为列表且长度等于 len
scoreboard players set rhythm.dbg.seqlen board 0
execute store result score rhythm.dbg.seqlen board run data get storage rhythm:temp dbg_force.seq
execute unless score rhythm.dbg.seqlen board = rhythm.dbg.len board run tellraw @s ["§c[节奏回响调试] seq 长度（",{"score":{"name":"rhythm.dbg.seqlen","objective":"board"}},"）与 len（",{"score":{"name":"rhythm.dbg.len","objective":"board"}},"）不一致。"]
execute unless score rhythm.dbg.seqlen board = rhythm.dbg.len board run function minecraft:rhythm/debug/clean_dbg
execute unless score rhythm.dbg.seqlen board = rhythm.dbg.len board run return 0

# 逐音校验每个音符为严格整数且在 1..8（每轮重置临时分）
scoreboard players set rhythm.dbg.bad board 0
scoreboard players set rhythm.dbg.i board 0
function minecraft:rhythm/debug/seq_check_loop
execute if score rhythm.dbg.bad board matches 1 run tellraw @s ["§c[节奏回响调试] seq 中存在非法音符（只允许 1..8 的整数，小数/字符串等非整数会被拒绝）；未修改当前序列。"]
execute if score rhythm.dbg.bad board matches 1 run function minecraft:rhythm/debug/clean_dbg
execute if score rhythm.dbg.bad board matches 1 run return 0

# 校验全部通过后才写入序列与长度并从头播放
function minecraft:rhythm/debug/force_seq_apply with storage rhythm:temp dbg_force
function minecraft:rhythm/debug/play_now
tellraw @s ["§a[节奏回响调试] 已设置序列并从头播放，当前长度 ",{"score":{"name":"rhythm.len","objective":"board"}},"：",{"nbt":"seq","storage":"rhythm:state"}]
function minecraft:rhythm/debug/clean_dbg
return 0
