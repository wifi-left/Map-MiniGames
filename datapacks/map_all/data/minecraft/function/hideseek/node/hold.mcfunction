##
## 躲猫猫：全部节点点亮后的坚守计时（每秒调用）
## 用 31 起步，第一秒显示 30；守满 30 秒后保持 0，直到剩余时间 ≤ 60 秒才获胜。
## 中途有节点被拆时暂停计时并保留进度，重新全亮后继续累加。不可清零。
##
# -1 = 未在坚守；刚开始坚守时提示并启动倒计时
execute if score hide.lithold board matches ..-1 if score hide.resttime board matches 30.. run tellraw @a[team=hide.play.ani] [{"text":"\n[躲猫猫] ",color:"gold"},{"text":"全部节点已点亮！累计守满 30 秒（中断不清零），并在最后 60 秒内保持全亮即可获胜。",color:"green"}]
execute if score hide.lithold board matches ..-1 if score hide.resttime board matches ..29 run tellraw @a[team=hide.play.ani] [{"text":"\n[躲猫猫] ",color:"gold"},{"text":"全部节点已点亮！剩余时间不足 30 秒，保持全亮到时间结束即可获胜。",color:"green"}]
execute if score hide.lithold board matches ..-1 if score hide.resttime board matches 30.. run tellraw @a[team=hide.play.hun] [{"text":"\n[躲猫猫] ",color:"gold"},{"text":"全部节点被点亮！拆掉任意一个节点可暂停他们的坚守进度。",color:"red"}]
execute if score hide.lithold board matches ..-1 if score hide.resttime board matches ..29 run tellraw @a[team=hide.play.hun] [{"text":"\n[躲猫猫] ",color:"gold"},{"text":"全部节点被点亮！在时间结束前拆掉至少一个节点，否则对方获胜。",color:"red"}]
execute if score hide.lithold board matches ..-1 run scoreboard players set hide.lithold board 31
# 倒计时只减到 0，之后保持在 0 等待最后 60 秒
execute if score hide.lithold board matches 1.. run scoreboard players remove hide.lithold board 1
# 剩余时间足够守满 30 秒：显示还需坚守的秒数
execute if score hide.lithold board matches 1.. if score hide.lithold board <= hide.resttime board run title @a[team=hide.play.ani] actionbar [{"text":"全亮坚守：",color:"gold"},{"score":{"name":"hide.lithold","objective":"board"},"color":"yellow"},{"text":" 秒",color:"gold"}]
execute if score hide.lithold board matches 1.. if score hide.lithold board <= hide.resttime board run title @a[team=hide.play.hun] actionbar [{"text":"节点被守住：",color:"red"},{"score":{"name":"hide.lithold","objective":"board"},"color":"yellow"},{"text":" 秒",color:"red"}]
# 剩余时间不足以守满 30 秒：改为提示保持全亮到时间结束所需秒数（全亮撑到超时即可获胜）
execute if score hide.lithold board matches 1.. if score hide.lithold board > hide.resttime board run title @a[team=hide.play.ani] actionbar [{"text":"坚守时间不足！保持全亮 ","color":"gold"},{"score":{"name":"hide.resttime","objective":"board"},"color":"yellow"},{"text":" 秒到时间结束即可获胜",color:"gold"}]
execute if score hide.lithold board matches 1.. if score hide.lithold board > hide.resttime board run title @a[team=hide.play.hun] actionbar [{"text":"对方可靠超时获胜！在时间结束前拆掉至少一个节点",color:"red"}]
# 守满 30 秒但还没到最后 60 秒：继续等待
scoreboard players operation hide.holdleft board = hide.resttime board
scoreboard players remove hide.holdleft board 60
execute if score hide.lithold board matches ..0 if score hide.resttime board matches 61.. run title @a[team=hide.play.ani] actionbar [{"text":"坚守完成！再坚持 ","color":"green"},{"score":{"name":"hide.holdleft","objective":"board"},"color":"yellow"},{"text":" 秒并保持全亮即可获胜","color":"green"}]
execute if score hide.lithold board matches ..0 if score hide.resttime board matches 61.. run title @a[team=hide.play.hun] actionbar [{"text":"坚守完成！阻止他们全亮直到时间结束","color":"red"}]
# 条件全部满足 → 躲藏者获胜
execute if score hide.lithold board matches ..0 if score hide.resttime board matches ..60 run function hideseek/gameover/ani
