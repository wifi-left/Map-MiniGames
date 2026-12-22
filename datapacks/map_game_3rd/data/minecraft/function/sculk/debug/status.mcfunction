##
## 幽匿潜行：查看当前状态与关键计数
##
scoreboard players set sculk.dbg.gem.board board 0
execute store result score sculk.dbg.gem.board board run execute if entity @e[tag=sculk.gem]
scoreboard players set sculk.dbg.gem.active.board board 0
execute store result score sculk.dbg.gem.active.board board run execute if entity @e[tag=sculk.gem.point,tag=sculk.gem.active]
scoreboard players set sculk.dbg.chest.board board 0
execute store result score sculk.dbg.chest.board board run execute if entity @e[tag=sculk.chest.point]
scoreboard players set sculk.dbg.mob.board board 0
execute store result score sculk.dbg.mob.board board run execute if entity @e[tag=sculk.mob]
scoreboard players set sculk.dbg.warden.board board 0
execute store result score sculk.dbg.warden.board board run execute if entity @e[tag=sculk.warden]
tellraw @s ["§6[幽匿潜行调试] §7state=",{"score":{"name":"sculk.state","objective":"state"}}," §7time=",{"score":{"name":"sculk.time","objective":"board"}},"s §7phase=",{"score":{"name":"sculk.phase","objective":"board"}},"s §7limit=",{"score":{"name":"sculk.limit","objective":"board"}},"s §7pcount=",{"score":{"name":"sculk.pcount","objective":"board"}}," §7escaped=",{"score":{"name":"sculk.escaped_count","objective":"board"}}]
tellraw @s ["§6[幽匿潜行调试] §7gems=",{"score":{"name":"sculk.dbg.gem.board","objective":"board"}}," §7active_points=",{"score":{"name":"sculk.dbg.gem.active.board","objective":"board"}}," §7chests=",{"score":{"name":"sculk.dbg.chest.board","objective":"board"}}," §7mobs=",{"score":{"name":"sculk.dbg.mob.board","objective":"board"}}," §7wardens=",{"score":{"name":"sculk.dbg.warden.board","objective":"board"}}," §7gem_t=",{"score":{"name":"sculk.gem.t","objective":"board"}}," §7mob_t=",{"score":{"name":"sculk.mob.t","objective":"board"}}]
tellraw @s ["§6[幽匿潜行调试] §7shriek counts: ",{"score":{"name":"sculk.sh.0","objective":"board"}},"/",{"score":{"name":"sculk.sh.1","objective":"board"}},"/",{"score":{"name":"sculk.sh.2","objective":"board"}},"/",{"score":{"name":"sculk.sh.3","objective":"board"}},"/",{"score":{"name":"sculk.sh.4","objective":"board"}},"/",{"score":{"name":"sculk.sh.5","objective":"board"}},"/",{"score":{"name":"sculk.sh.6","objective":"board"}},"/",{"score":{"name":"sculk.sh.7","objective":"board"}},"/",{"score":{"name":"sculk.sh.8","objective":"board"}}]
tellraw @s ["§6[幽匿潜行调试] §7你的宝石=",{"score":{"name":"@s","objective":"sculk.gems"}}," §7名次=",{"score":{"name":"@s","objective":"sculk.rank"}}," §7逃离顺序=",{"score":{"name":"@s","objective":"sculk.order"}}," §7复活倒计时=",{"score":{"name":"@s","objective":"sculk.respawn_sec"}}]
