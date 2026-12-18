##
## 节奏回响：玩家复现阶段丢弃音符时触发仅自己可听/可见的复弹反馈（执行者为玩家）
## 读取已由 input/detect 写入的 rhythm.drop.note temp（丢弃编号 1..8）
##
scoreboard players operation rhythm.drop.idx temp = rhythm.drop.note temp
scoreboard players remove rhythm.drop.idx temp 1
execute store result storage rhythm:temp note_idx_self.index int 1 run scoreboard players get rhythm.drop.idx temp
function minecraft:rhythm/note/self_cfg with storage rhythm:temp note_idx_self
