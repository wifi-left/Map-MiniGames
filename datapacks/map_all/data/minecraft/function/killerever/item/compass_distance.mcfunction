##
## 密室杀手：雷达距离计算（整数，二分求平方根）
## 以使用者为 @s，最近玩家带 killer.compass.target
##
execute store result score killer.dist.hx board run data get entity @s Pos[0]
execute store result score killer.dist.hy board run data get entity @s Pos[1]
execute store result score killer.dist.hz board run data get entity @s Pos[2]
execute store result score killer.dist.tx board run data get entity @e[tag=killer.compass.target,limit=1] Pos[0]
execute store result score killer.dist.ty board run data get entity @e[tag=killer.compass.target,limit=1] Pos[1]
execute store result score killer.dist.tz board run data get entity @e[tag=killer.compass.target,limit=1] Pos[2]

scoreboard players operation killer.dist.dx board = killer.dist.hx board
scoreboard players operation killer.dist.dx board -= killer.dist.tx board
scoreboard players operation killer.dist.dy board = killer.dist.hy board
scoreboard players operation killer.dist.dy board -= killer.dist.ty board
scoreboard players operation killer.dist.dz board = killer.dist.hz board
scoreboard players operation killer.dist.dz board -= killer.dist.tz board

scoreboard players operation killer.dist.d2 board = killer.dist.dx board
scoreboard players operation killer.dist.d2 board *= killer.dist.dx board
scoreboard players operation killer.dist.tmp board = killer.dist.dy board
scoreboard players operation killer.dist.tmp board *= killer.dist.dy board
scoreboard players operation killer.dist.d2 board += killer.dist.tmp board
scoreboard players operation killer.dist.tmp board = killer.dist.dz board
scoreboard players operation killer.dist.tmp board *= killer.dist.dz board
scoreboard players operation killer.dist.d2 board += killer.dist.tmp board

# 二分求 floor(sqrt(d2))：lo=0, hi=1024，10 次后区间宽度为 1
scoreboard players set killer.dist.two board 2
scoreboard players set killer.dist.lo board 0
scoreboard players set killer.dist.hi board 1024

scoreboard players operation killer.dist.mid board = killer.dist.lo board
scoreboard players operation killer.dist.mid board += killer.dist.hi board
scoreboard players operation killer.dist.mid board /= killer.dist.two board
scoreboard players operation killer.dist.sq board = killer.dist.mid board
scoreboard players operation killer.dist.sq board *= killer.dist.mid board
execute if score killer.dist.sq board <= killer.dist.d2 board run scoreboard players operation killer.dist.lo board = killer.dist.mid board
execute if score killer.dist.sq board > killer.dist.d2 board run scoreboard players operation killer.dist.hi board = killer.dist.mid board

scoreboard players operation killer.dist.mid board = killer.dist.lo board
scoreboard players operation killer.dist.mid board += killer.dist.hi board
scoreboard players operation killer.dist.mid board /= killer.dist.two board
scoreboard players operation killer.dist.sq board = killer.dist.mid board
scoreboard players operation killer.dist.sq board *= killer.dist.mid board
execute if score killer.dist.sq board <= killer.dist.d2 board run scoreboard players operation killer.dist.lo board = killer.dist.mid board
execute if score killer.dist.sq board > killer.dist.d2 board run scoreboard players operation killer.dist.hi board = killer.dist.mid board

scoreboard players operation killer.dist.mid board = killer.dist.lo board
scoreboard players operation killer.dist.mid board += killer.dist.hi board
scoreboard players operation killer.dist.mid board /= killer.dist.two board
scoreboard players operation killer.dist.sq board = killer.dist.mid board
scoreboard players operation killer.dist.sq board *= killer.dist.mid board
execute if score killer.dist.sq board <= killer.dist.d2 board run scoreboard players operation killer.dist.lo board = killer.dist.mid board
execute if score killer.dist.sq board > killer.dist.d2 board run scoreboard players operation killer.dist.hi board = killer.dist.mid board

scoreboard players operation killer.dist.mid board = killer.dist.lo board
scoreboard players operation killer.dist.mid board += killer.dist.hi board
scoreboard players operation killer.dist.mid board /= killer.dist.two board
scoreboard players operation killer.dist.sq board = killer.dist.mid board
scoreboard players operation killer.dist.sq board *= killer.dist.mid board
execute if score killer.dist.sq board <= killer.dist.d2 board run scoreboard players operation killer.dist.lo board = killer.dist.mid board
execute if score killer.dist.sq board > killer.dist.d2 board run scoreboard players operation killer.dist.hi board = killer.dist.mid board

scoreboard players operation killer.dist.mid board = killer.dist.lo board
scoreboard players operation killer.dist.mid board += killer.dist.hi board
scoreboard players operation killer.dist.mid board /= killer.dist.two board
scoreboard players operation killer.dist.sq board = killer.dist.mid board
scoreboard players operation killer.dist.sq board *= killer.dist.mid board
execute if score killer.dist.sq board <= killer.dist.d2 board run scoreboard players operation killer.dist.lo board = killer.dist.mid board
execute if score killer.dist.sq board > killer.dist.d2 board run scoreboard players operation killer.dist.hi board = killer.dist.mid board

scoreboard players operation killer.dist.mid board = killer.dist.lo board
scoreboard players operation killer.dist.mid board += killer.dist.hi board
scoreboard players operation killer.dist.mid board /= killer.dist.two board
scoreboard players operation killer.dist.sq board = killer.dist.mid board
scoreboard players operation killer.dist.sq board *= killer.dist.mid board
execute if score killer.dist.sq board <= killer.dist.d2 board run scoreboard players operation killer.dist.lo board = killer.dist.mid board
execute if score killer.dist.sq board > killer.dist.d2 board run scoreboard players operation killer.dist.hi board = killer.dist.mid board

scoreboard players operation killer.dist.mid board = killer.dist.lo board
scoreboard players operation killer.dist.mid board += killer.dist.hi board
scoreboard players operation killer.dist.mid board /= killer.dist.two board
scoreboard players operation killer.dist.sq board = killer.dist.mid board
scoreboard players operation killer.dist.sq board *= killer.dist.mid board
execute if score killer.dist.sq board <= killer.dist.d2 board run scoreboard players operation killer.dist.lo board = killer.dist.mid board
execute if score killer.dist.sq board > killer.dist.d2 board run scoreboard players operation killer.dist.hi board = killer.dist.mid board

scoreboard players operation killer.dist.mid board = killer.dist.lo board
scoreboard players operation killer.dist.mid board += killer.dist.hi board
scoreboard players operation killer.dist.mid board /= killer.dist.two board
scoreboard players operation killer.dist.sq board = killer.dist.mid board
scoreboard players operation killer.dist.sq board *= killer.dist.mid board
execute if score killer.dist.sq board <= killer.dist.d2 board run scoreboard players operation killer.dist.lo board = killer.dist.mid board
execute if score killer.dist.sq board > killer.dist.d2 board run scoreboard players operation killer.dist.hi board = killer.dist.mid board

scoreboard players operation killer.dist.mid board = killer.dist.lo board
scoreboard players operation killer.dist.mid board += killer.dist.hi board
scoreboard players operation killer.dist.mid board /= killer.dist.two board
scoreboard players operation killer.dist.sq board = killer.dist.mid board
scoreboard players operation killer.dist.sq board *= killer.dist.mid board
execute if score killer.dist.sq board <= killer.dist.d2 board run scoreboard players operation killer.dist.lo board = killer.dist.mid board
execute if score killer.dist.sq board > killer.dist.d2 board run scoreboard players operation killer.dist.hi board = killer.dist.mid board

scoreboard players operation killer.dist.mid board = killer.dist.lo board
scoreboard players operation killer.dist.mid board += killer.dist.hi board
scoreboard players operation killer.dist.mid board /= killer.dist.two board
scoreboard players operation killer.dist.sq board = killer.dist.mid board
scoreboard players operation killer.dist.sq board *= killer.dist.mid board
execute if score killer.dist.sq board <= killer.dist.d2 board run scoreboard players operation killer.dist.lo board = killer.dist.mid board
execute if score killer.dist.sq board > killer.dist.d2 board run scoreboard players operation killer.dist.hi board = killer.dist.mid board

scoreboard players operation killer.dist.mid board = killer.dist.lo board
scoreboard players operation killer.dist.mid board += killer.dist.hi board
scoreboard players operation killer.dist.mid board /= killer.dist.two board
scoreboard players operation killer.dist.sq board = killer.dist.mid board
scoreboard players operation killer.dist.sq board *= killer.dist.mid board
execute if score killer.dist.sq board <= killer.dist.d2 board run scoreboard players operation killer.dist.lo board = killer.dist.mid board
execute if score killer.dist.sq board > killer.dist.d2 board run scoreboard players operation killer.dist.hi board = killer.dist.mid board

scoreboard players operation killer.dist.dist board = killer.dist.lo board
