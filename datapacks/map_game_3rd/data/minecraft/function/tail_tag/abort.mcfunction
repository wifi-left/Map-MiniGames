##
## 抢尾巴：无人可开局时中止并清理
##
schedule clear minecraft:tail_tag/try_reset
scoreboard players set tail_tag.state state 0
function minecraft:tail_tag/cleanup/world
function minecraft:tail_tag/reset_board
scoreboard players set tail_tag.next_color board 1
execute in minecraft:overworld run forceload remove 1 -340 53 -288
tag @a[team=tail_tag] remove tail_tag.has
tag @a[team=tail_tag] remove tail_tag.prot
tag @a[team=tail_tag] remove tail_tag.hit.atk
tag @a[team=tail_tag] remove tail_tag.hit.vic
tag @a[team=tail_tag] remove tail_tag.hit.choose
tag @a[team=tail_tag] remove tail_tag.tmp.atk
tag @a[team=tail_tag] remove tail_tag.rank.cur
tag @a[team=tail_tag] remove tail_tag.disp.done
tag @a[team=tail_tag] remove tail_tag.disp.pick
tag @a[team=tail_tag] remove tail_tag.win
tag @a[team=tail_tag] remove tail_tag.tobecalc
gamemode adventure @a[team=tail_tag,gamemode=spectator]
execute as @a[team=tail_tag,gamemode=!creative] run function minecraft:tail_tag/join
team modify tail_tag friendlyFire false
team modify tail_tag collisionRule never
