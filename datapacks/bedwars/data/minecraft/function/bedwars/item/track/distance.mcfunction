# 追踪指南针：计算执行者到 bw.track.target 的水平+垂直直线距离（整数，二分求平方根）
execute store result score bw.track.hx board run data get entity @s Pos[0]
execute store result score bw.track.hy board run data get entity @s Pos[1]
execute store result score bw.track.hz board run data get entity @s Pos[2]
execute store result score bw.track.tx board run data get entity @e[tag=bw.track.target,limit=1] Pos[0]
execute store result score bw.track.ty board run data get entity @e[tag=bw.track.target,limit=1] Pos[1]
execute store result score bw.track.tz board run data get entity @e[tag=bw.track.target,limit=1] Pos[2]

scoreboard players operation bw.track.dx board = bw.track.hx board
scoreboard players operation bw.track.dx board -= bw.track.tx board
scoreboard players operation bw.track.dy board = bw.track.hy board
scoreboard players operation bw.track.dy board -= bw.track.ty board
scoreboard players operation bw.track.dz board = bw.track.hz board
scoreboard players operation bw.track.dz board -= bw.track.tz board

scoreboard players operation bw.track.d2 board = bw.track.dx board
scoreboard players operation bw.track.d2 board *= bw.track.dx board
scoreboard players operation bw.track.tmp board = bw.track.dy board
scoreboard players operation bw.track.tmp board *= bw.track.dy board
scoreboard players operation bw.track.d2 board += bw.track.tmp board
scoreboard players operation bw.track.tmp board = bw.track.dz board
scoreboard players operation bw.track.tmp board *= bw.track.dz board
scoreboard players operation bw.track.d2 board += bw.track.tmp board

# 二分求 floor(sqrt(d2))：lo=0, hi=1024，10 次后区间宽度为 1
scoreboard players set bw.track.two board 2
scoreboard players set bw.track.lo board 0
scoreboard players set bw.track.hi board 1024

scoreboard players operation bw.track.mid board = bw.track.lo board
scoreboard players operation bw.track.mid board += bw.track.hi board
scoreboard players operation bw.track.mid board /= bw.track.two board
scoreboard players operation bw.track.sq board = bw.track.mid board
scoreboard players operation bw.track.sq board *= bw.track.mid board
execute if score bw.track.sq board <= bw.track.d2 board run scoreboard players operation bw.track.lo board = bw.track.mid board
execute if score bw.track.sq board > bw.track.d2 board run scoreboard players operation bw.track.hi board = bw.track.mid board

scoreboard players operation bw.track.mid board = bw.track.lo board
scoreboard players operation bw.track.mid board += bw.track.hi board
scoreboard players operation bw.track.mid board /= bw.track.two board
scoreboard players operation bw.track.sq board = bw.track.mid board
scoreboard players operation bw.track.sq board *= bw.track.mid board
execute if score bw.track.sq board <= bw.track.d2 board run scoreboard players operation bw.track.lo board = bw.track.mid board
execute if score bw.track.sq board > bw.track.d2 board run scoreboard players operation bw.track.hi board = bw.track.mid board

scoreboard players operation bw.track.mid board = bw.track.lo board
scoreboard players operation bw.track.mid board += bw.track.hi board
scoreboard players operation bw.track.mid board /= bw.track.two board
scoreboard players operation bw.track.sq board = bw.track.mid board
scoreboard players operation bw.track.sq board *= bw.track.mid board
execute if score bw.track.sq board <= bw.track.d2 board run scoreboard players operation bw.track.lo board = bw.track.mid board
execute if score bw.track.sq board > bw.track.d2 board run scoreboard players operation bw.track.hi board = bw.track.mid board

scoreboard players operation bw.track.mid board = bw.track.lo board
scoreboard players operation bw.track.mid board += bw.track.hi board
scoreboard players operation bw.track.mid board /= bw.track.two board
scoreboard players operation bw.track.sq board = bw.track.mid board
scoreboard players operation bw.track.sq board *= bw.track.mid board
execute if score bw.track.sq board <= bw.track.d2 board run scoreboard players operation bw.track.lo board = bw.track.mid board
execute if score bw.track.sq board > bw.track.d2 board run scoreboard players operation bw.track.hi board = bw.track.mid board

scoreboard players operation bw.track.mid board = bw.track.lo board
scoreboard players operation bw.track.mid board += bw.track.hi board
scoreboard players operation bw.track.mid board /= bw.track.two board
scoreboard players operation bw.track.sq board = bw.track.mid board
scoreboard players operation bw.track.sq board *= bw.track.mid board
execute if score bw.track.sq board <= bw.track.d2 board run scoreboard players operation bw.track.lo board = bw.track.mid board
execute if score bw.track.sq board > bw.track.d2 board run scoreboard players operation bw.track.hi board = bw.track.mid board

scoreboard players operation bw.track.mid board = bw.track.lo board
scoreboard players operation bw.track.mid board += bw.track.hi board
scoreboard players operation bw.track.mid board /= bw.track.two board
scoreboard players operation bw.track.sq board = bw.track.mid board
scoreboard players operation bw.track.sq board *= bw.track.mid board
execute if score bw.track.sq board <= bw.track.d2 board run scoreboard players operation bw.track.lo board = bw.track.mid board
execute if score bw.track.sq board > bw.track.d2 board run scoreboard players operation bw.track.hi board = bw.track.mid board

scoreboard players operation bw.track.mid board = bw.track.lo board
scoreboard players operation bw.track.mid board += bw.track.hi board
scoreboard players operation bw.track.mid board /= bw.track.two board
scoreboard players operation bw.track.sq board = bw.track.mid board
scoreboard players operation bw.track.sq board *= bw.track.mid board
execute if score bw.track.sq board <= bw.track.d2 board run scoreboard players operation bw.track.lo board = bw.track.mid board
execute if score bw.track.sq board > bw.track.d2 board run scoreboard players operation bw.track.hi board = bw.track.mid board

scoreboard players operation bw.track.mid board = bw.track.lo board
scoreboard players operation bw.track.mid board += bw.track.hi board
scoreboard players operation bw.track.mid board /= bw.track.two board
scoreboard players operation bw.track.sq board = bw.track.mid board
scoreboard players operation bw.track.sq board *= bw.track.mid board
execute if score bw.track.sq board <= bw.track.d2 board run scoreboard players operation bw.track.lo board = bw.track.mid board
execute if score bw.track.sq board > bw.track.d2 board run scoreboard players operation bw.track.hi board = bw.track.mid board

scoreboard players operation bw.track.mid board = bw.track.lo board
scoreboard players operation bw.track.mid board += bw.track.hi board
scoreboard players operation bw.track.mid board /= bw.track.two board
scoreboard players operation bw.track.sq board = bw.track.mid board
scoreboard players operation bw.track.sq board *= bw.track.mid board
execute if score bw.track.sq board <= bw.track.d2 board run scoreboard players operation bw.track.lo board = bw.track.mid board
execute if score bw.track.sq board > bw.track.d2 board run scoreboard players operation bw.track.hi board = bw.track.mid board

scoreboard players operation bw.track.mid board = bw.track.lo board
scoreboard players operation bw.track.mid board += bw.track.hi board
scoreboard players operation bw.track.mid board /= bw.track.two board
scoreboard players operation bw.track.sq board = bw.track.mid board
scoreboard players operation bw.track.sq board *= bw.track.mid board
execute if score bw.track.sq board <= bw.track.d2 board run scoreboard players operation bw.track.lo board = bw.track.mid board
execute if score bw.track.sq board > bw.track.d2 board run scoreboard players operation bw.track.hi board = bw.track.mid board

scoreboard players operation bw.track.dist board = bw.track.lo board
