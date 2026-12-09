##
## 躲猫猫：节点“没人时”的缓慢回退 / 猎人离开后拆除进度清零
##
execute if score hide.p1 board matches 0 if score hide.l1 board matches 0 if score hide.n1 board matches 1.. run scoreboard players remove hide.n1 board 1
execute if score hide.p2 board matches 0 if score hide.l2 board matches 0 if score hide.n2 board matches 1.. run scoreboard players remove hide.n2 board 1
execute if score hide.p3 board matches 0 if score hide.l3 board matches 0 if score hide.n3 board matches 1.. run scoreboard players remove hide.n3 board 1
execute if score hide.p4 board matches 0 if score hide.l4 board matches 0 if score hide.n4 board matches 1.. run scoreboard players remove hide.n4 board 1
execute if score hide.p5 board matches 0 if score hide.l5 board matches 0 if score hide.n5 board matches 1.. run scoreboard players remove hide.n5 board 1
execute if score hide.p6 board matches 0 if score hide.l6 board matches 0 if score hide.n6 board matches 1.. run scoreboard players remove hide.n6 board 1
execute if score hide.q1 board matches 0 run scoreboard players set hide.h1 board 0
execute if score hide.q2 board matches 0 run scoreboard players set hide.h2 board 0
execute if score hide.q3 board matches 0 run scoreboard players set hide.h3 board 0
execute if score hide.q4 board matches 0 run scoreboard players set hide.h4 board 0
execute if score hide.q5 board matches 0 run scoreboard players set hide.h5 board 0
execute if score hide.q6 board matches 0 run scoreboard players set hide.h6 board 0
