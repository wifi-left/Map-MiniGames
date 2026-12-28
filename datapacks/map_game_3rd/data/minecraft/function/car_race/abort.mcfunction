##
## 赛车：无人可开局时中止并清理
##
schedule clear minecraft:car_race/try_reset
schedule clear minecraft:car_race/over/tp
scoreboard players set car.state state 0
function minecraft:car_race/cleanup/world
function minecraft:car_race/reset_board
execute in parkourworld run forceload remove 514 -236 769 19
execute in parkourworld run forceload remove 637 -113 646 -104
execute in parkourworld run forceload remove 683 -92 685 -86
execute in parkourworld run forceload remove 558 -144 568 -142
execute in parkourworld run forceload remove 593 -61 599 -55
execute in parkourworld run forceload remove 631 -177 631 -169
execute in parkourworld run forceload remove 609 -111 611 -111
execute in parkourworld run forceload remove 618 -59 624 -59
execute in parkourworld run forceload remove 652 -30 652 -24
function minecraft:car_race/cleanup/players
team modify car.play friendlyFire false
team modify car.play collisionRule never
