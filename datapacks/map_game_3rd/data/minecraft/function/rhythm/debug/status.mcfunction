##
## 节奏回响：调试——查看当前对局状态（state/轮次/长度/播放指针/倒计时/存活人数/当前序列/各玩家进度）
##
# 统计存活人数与在场参与者人数
scoreboard players set rhythm.dbg.alive board 0
execute as @a[team=rhythm,tag=rhythm.alive] run scoreboard players add rhythm.dbg.alive board 1
scoreboard players set rhythm.dbg.play board 0
execute as @a[team=rhythm,scores={rhythm.idx=0..}] run scoreboard players add rhythm.dbg.play board 1

tellraw @s ["§6[节奏回响调试] §7state=",{"score":{"name":"rhythm.state","objective":"state"}}," §7轮次=",{"score":{"name":"rhythm.round_no","objective":"board"}}," §7长度=",{"score":{"name":"rhythm.len","objective":"board"}}," §7播放指针=",{"score":{"name":"rhythm.playidx","objective":"board"}}," §7倒计时=",{"score":{"name":"rhythm.phase","objective":"board"}}," §7限时=",{"score":{"name":"rhythm.limit","objective":"board"}}," §7存活=",{"score":{"name":"rhythm.dbg.alive","objective":"board"}}," §7参与者=",{"score":{"name":"rhythm.dbg.play","objective":"board"}}," §7next=",{"score":{"name":"rhythm.next","objective":"board"}}," §7旋律模式=",{"score":{"name":"rhythm.gen.melody_mode","objective":"board"}}]
execute if data storage rhythm:state seq[0] run tellraw @s ["§6[节奏回响调试] §7当前序列=",{"nbt":"seq","storage":"rhythm:state"}]
execute unless data storage rhythm:state seq[0] run tellraw @s ["§6[节奏回响调试] §7当前序列：（空）"]

# 逐玩家输出到达轮次、输入进度、expect、档案下标与标签（向全服广播，确保调用者不在 rhythm 队伍时也能看到）
execute as @a[team=rhythm,scores={rhythm.idx=0..}] run tellraw @a [{"text":"§7 - "},{"selector":"@s"},{"text":" §7reached="},{"score":{"name":"@s","objective":"rhythm.reached"}},{"text":" §7progress="},{"score":{"name":"@s","objective":"rhythm.progress"}},{"text":" §7expect="},{"score":{"name":"@s","objective":"rhythm.expect"}},{"text":" §7idx="},{"score":{"name":"@s","objective":"rhythm.idx"}},{"text":" §7tags="},{"nbt":"Tags","entity":"@s"}]
