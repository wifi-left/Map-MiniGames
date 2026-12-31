##
## 阳光守卫战：整场初始化（分配红/蓝阵营并进入第 1 轮准备）
##
schedule clear minecraft:sunward/try_reset
schedule clear minecraft:sunward/round/after_end
function minecraft:sunward/setup
function minecraft:sunward/cleanup/world

# 清理参与者残留的阵营/身份标签
tag @a[tag=sunward.play] remove sunward.red
tag @a[tag=sunward.play] remove sunward.blue
tag @a[tag=sunward.play] remove sunward.def
tag @a[tag=sunward.play] remove sunward.atk
tag @a[tag=sunward.play] remove sunward.clicker

# 统计参与者；无人则中止
scoreboard players set sunward.pcount board 0
execute as @a[tag=sunward.play] run scoreboard players add sunward.pcount board 1
execute if score sunward.pcount board matches ..0 run return run function minecraft:sunward/abort

# 自动尽量平均地分到红/蓝两队（每队至少 1 人，不设硬上限）
function utils:team/distribute_cmd {players:"@a[tag=sunward.play]",cmds:["function sunward/team/red","function sunward/team/blue"]}

# 重置整场统计
scoreboard players set sunward.round board 1
scoreboard players set sunward.r1.defhp board 0
scoreboard players set sunward.r2.defhp board 0
scoreboard players set sunward.r1.dmg board 0
scoreboard players set sunward.r2.dmg board 0
scoreboard players set sunward.r1.break board 0
scoreboard players set sunward.r2.break board 0
scoreboard players set sunward.winner board 0
scoreboard players set sunward.reason board 0
scoreboard players set sunward.atk.acc board 0
scoreboard players set sunward.atk.devacc board 0

function minecraft:sunward/round/begin
