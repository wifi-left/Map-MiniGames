# boatwars 船炮命中钩子入口（@s=被命中的对方船只；storage gun:hit params 为命中上下文）
# team_id=1 表示 A 队发射，应命中 B 队船；team_id=2 表示 B 队发射，应命中 A 队船
execute if data storage gun:hit params{team_id:1} run function boatwars/gun/hit_a with storage gun:hit params
execute if data storage gun:hit params{team_id:2} run function boatwars/gun/hit_b with storage gun:hit params
return 1
