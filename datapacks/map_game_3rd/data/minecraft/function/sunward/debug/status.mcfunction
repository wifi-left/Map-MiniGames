##
## 阳光守卫战：调试查看状态（不改变任何正式状态）
##
scoreboard players set #sunward.dbg.z temp 0
execute as @e[tag=sunward.zombie] run scoreboard players add #sunward.dbg.z temp 1
scoreboard players set #sunward.dbg.d temp 0
execute as @e[tag=sunward.device] run scoreboard players add #sunward.dbg.d temp 1
scoreboard players set #sunward.dbg.s temp 0
execute as @e[type=interaction,tag=sunward.site] run scoreboard players add #sunward.dbg.s temp 1
tellraw @s ["§6[阳光守卫战状态] §estate=",{"score":{"name":"sunward.state","objective":"state"}}," §e轮次=",{"score":{"name":"sunward.round","objective":"board"}}," §e剩余秒=",{"score":{"name":"sunward.time","objective":"board"}}," §e配置时长=",{"score":{"name":"sunward.limit","objective":"board"}}," §e初始资源=",{"score":{"name":"sunward.cfg.start","objective":"board"}}," §e被动收入=",{"score":{"name":"sunward.cfg.income","objective":"board"}}," §e怪物上限=",{"score":{"name":"sunward.cfg.maxzombies","objective":"board"}}]
tellraw @s ["§7资源：§a阳光 ",{"score":{"name":"sunward.sun","objective":"state"}}," §d腐化 ",{"score":{"name":"sunward.corrupt","objective":"state"}}," §7| §c核心 ",{"score":{"name":"sunward.core.hp","objective":"state"}},"/",{"score":{"name":"sunward.core.max","objective":"state"}}," §7(配置 ",{"score":{"name":"sunward.basehp","objective":"board"}},")"]
tellraw @s ["§7实体：僵尸 ",{"score":{"name":"#sunward.dbg.z","objective":"temp"}}," 装置 ",{"score":{"name":"#sunward.dbg.d","objective":"temp"}}," 塔位锚点 ",{"score":{"name":"#sunward.dbg.s","objective":"temp"}}," §7| 本轮记录：r1伤害 ",{"score":{"name":"sunward.r1.dmg","objective":"board"}}," r2伤害 ",{"score":{"name":"sunward.r2.dmg","objective":"board"}}," r1防核 ",{"score":{"name":"sunward.r1.defhp","objective":"board"}}," r2防核 ",{"score":{"name":"sunward.r2.defhp","objective":"board"}}]
