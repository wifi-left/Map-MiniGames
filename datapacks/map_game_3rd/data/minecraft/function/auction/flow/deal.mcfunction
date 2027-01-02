##
## 盲盒拍卖会：本轮成交，扣款并进入开箱前等待（约 2 秒后开箱）
##
scoreboard players set auction.state state 4
scoreboard players set auction.phase_time board 2
scoreboard players set auction.revealed board 0
tag @a[team=auction,tag=auction.turn] remove auction.turn
function minecraft:auction/item/clear_team

# 扣成交价，再把盲盒价值计入金币；记录拍得件数
execute store result score auction.deal_value board run data get storage auction:round item_value
execute as @a[team=auction,tag=auction.high,limit=1] run scoreboard players operation @s auction.gold -= auction.price board
execute as @a[team=auction,tag=auction.high,limit=1] run scoreboard players operation @s auction.gold += auction.deal_value board
execute as @a[team=auction,tag=auction.high,limit=1] run scoreboard players add @s auction.wins 1
execute as @a[team=auction,tag=auction.high,limit=1] run function minecraft:auction/state/winner_update

# 先保持盲盒关闭，等待约 2 秒后再由 open_box 开箱揭晓
function minecraft:auction/display/wait_open
function minecraft:auction/host/deal
function minecraft:auction/display/dynamic
function minecraft:auction/hud
