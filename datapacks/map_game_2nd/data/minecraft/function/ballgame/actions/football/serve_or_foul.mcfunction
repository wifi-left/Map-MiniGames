# 开球阶段：开球方碰球则开始比赛；非开球方碰球则黄牌犯规，恢复开球状态并重置倒计时
execute if score ball.serve board matches 1 if entity @a[tag=ball.nearest,tag=ball.teama] run return run function minecraft:ballgame/actions/football/have_started_ball
execute if score ball.serve board matches 2 if entity @a[tag=ball.nearest,tag=ball.teamb] run return run function minecraft:ballgame/actions/football/have_started_ball
# 非开球方触球 -> 黄牌并恢复原开球点/朝向，重新发球、恢复倒计时
execute if score ball.serve board matches 1 as @a[tag=ball.nearest,tag=ball.teamb] run function minecraft:ballgame/actions/football/foul_notify
execute if score ball.serve board matches 2 as @a[tag=ball.nearest,tag=ball.teama] run function minecraft:ballgame/actions/football/foul_notify
function minecraft:ballgame/actions/football/restore_serve_ball with storage minecraft:temp football_serve
execute if score ball.serve board matches 1 run function minecraft:ballgame/actions/football/start_ball/a
execute if score ball.serve board matches 2 run function minecraft:ballgame/actions/football/start_ball/b
