##
## 兽圈争霸：固定扣除 2 点生命（1 颗心；使用 out_of_world 无视抗性 25）
##

execute if score ranch.cfg.hit_hp board matches ..200 run damage @s 2 force_damage
execute if score ranch.cfg.hit_hp board matches 201.. run damage @s 5 force_damage
