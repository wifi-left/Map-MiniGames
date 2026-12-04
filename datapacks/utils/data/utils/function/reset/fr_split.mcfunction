# 公共重置 API：forceload 自动分条计算（内部）
# 把方块坐标换算成区块坐标，按 x 方向区块数决定每条最多能放多少 z 区块（≤256）
scoreboard players set fr.k16 state 16
scoreboard players set fr.k256 state 256

execute store result score fr.sx1 state run data get storage utils:reset fr.x1
execute store result score fr.sz1 state run data get storage utils:reset fr.z1
execute store result score fr.sx2 state run data get storage utils:reset fr.x2
execute store result score fr.sz2 state run data get storage utils:reset fr.z2

# c1x = floor(sx1 / 16)
scoreboard players operation fr.c1x state = fr.sx1 state
scoreboard players operation fr.c1x state /= fr.k16 state
scoreboard players operation fr.tmp state = fr.sx1 state
scoreboard players operation fr.tmp state %= fr.k16 state
execute if score fr.sx1 state matches ..-1 if score fr.tmp state matches ..-1 run scoreboard players remove fr.c1x state 1

# c2x = floor(sx2 / 16)
scoreboard players operation fr.c2x state = fr.sx2 state
scoreboard players operation fr.c2x state /= fr.k16 state
scoreboard players operation fr.tmp state = fr.sx2 state
scoreboard players operation fr.tmp state %= fr.k16 state
execute if score fr.sx2 state matches ..-1 if score fr.tmp state matches ..-1 run scoreboard players remove fr.c2x state 1

# c1z = floor(sz1 / 16)
scoreboard players operation fr.c1z state = fr.sz1 state
scoreboard players operation fr.c1z state /= fr.k16 state
scoreboard players operation fr.tmp state = fr.sz1 state
scoreboard players operation fr.tmp state %= fr.k16 state
execute if score fr.sz1 state matches ..-1 if score fr.tmp state matches ..-1 run scoreboard players remove fr.c1z state 1

# c2z = floor(sz2 / 16)
scoreboard players operation fr.c2z state = fr.sz2 state
scoreboard players operation fr.c2z state /= fr.k16 state
scoreboard players operation fr.tmp state = fr.sz2 state
scoreboard players operation fr.tmp state %= fr.k16 state
execute if score fr.sz2 state matches ..-1 if score fr.tmp state matches ..-1 run scoreboard players remove fr.c2z state 1

# x 方向区块数
scoreboard players operation fr.nx state = fr.c2x state
scoreboard players operation fr.nx state -= fr.c1x state
scoreboard players add fr.nx state 1
# z 方向区块数
scoreboard players operation fr.nz state = fr.c2z state
scoreboard players operation fr.nz state -= fr.c1z state
scoreboard players add fr.nz state 1

# 每条最多 z 区块数 = 256 / nx（至少 1；nx > 256 的区域目前不支持）
scoreboard players operation fr.maxz state = fr.k256 state
scoreboard players operation fr.maxz state /= fr.nx state
execute if score fr.maxz state matches ..0 run scoreboard players set fr.maxz state 1

# 分条数 = ceil(nz / maxz)
scoreboard players operation fr.count state = fr.nz state
scoreboard players operation fr.count state += fr.maxz state
scoreboard players remove fr.count state 1
scoreboard players operation fr.count state /= fr.maxz state

scoreboard players set fr.i state 0
function utils:reset/fr_next
