execute if score ballgame.state state matches 1 run return run function minecraft:ballgame/actions/football/roundwin/no
execute if score ballgame.state state matches 2 if score ballgame.type board matches 4 run return run function minecraft:ballgame/actions/football_old/start_ball_timeout
execute if score ballgame.state state matches 2 unless score ballgame.type board matches 4 run return run function minecraft:ballgame/actions/football/start_ball_timeout
execute if score ballgame.state state matches 3 if score ballgame.type board matches 4 run return run function minecraft:ballgame/actions/football_old/next_round
execute if score ballgame.state state matches 3 unless score ballgame.type board matches 4 run return run function minecraft:ballgame/actions/football/next_round
