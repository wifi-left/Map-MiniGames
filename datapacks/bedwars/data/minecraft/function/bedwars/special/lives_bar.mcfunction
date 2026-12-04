# 永久床（mode 7）：行动栏显示本队剩余重生次数
execute as @a[tag=bw.play,team=bw.red] run title @s actionbar ["§7剩余重生：§c",{"score":{"objective":"board","name":"bw.lives.red"}}]
execute as @a[tag=bw.play,team=bw.blue] run title @s actionbar ["§7剩余重生：§9",{"score":{"objective":"board","name":"bw.lives.blue"}}]
execute as @a[tag=bw.play,team=bw.yellow] run title @s actionbar ["§7剩余重生：§e",{"score":{"objective":"board","name":"bw.lives.yellow"}}]
execute as @a[tag=bw.play,team=bw.green] run title @s actionbar ["§7剩余重生：§a",{"score":{"objective":"board","name":"bw.lives.green"}}]
execute as @a[tag=bw.play,team=bw.orange] run title @s actionbar ["§7剩余重生：§6",{"score":{"objective":"board","name":"bw.lives.orange"}}]
execute as @a[tag=bw.play,team=bw.black] run title @s actionbar ["§7剩余重生：§0",{"score":{"objective":"board","name":"bw.lives.black"}}]
execute as @a[tag=bw.play,team=bw.white] run title @s actionbar ["§7剩余重生：§f",{"score":{"objective":"board","name":"bw.lives.white"}}]
execute as @a[tag=bw.play,team=bw.pink] run title @s actionbar ["§7剩余重生：§d",{"score":{"objective":"board","name":"bw.lives.pink"}}]
