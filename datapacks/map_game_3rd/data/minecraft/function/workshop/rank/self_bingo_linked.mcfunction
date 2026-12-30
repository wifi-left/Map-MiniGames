##
## 工坊大师：Bingo 个人成绩展示（已连线；宏参数 s1, t1）
##
$tellraw @s ["",{text:"你的队伍成绩：",color:"yellow"},{text:"第 ",color:"gold",bold:true},{"score":{"name":"@s","objective":"workshop.rank"},"color":"yellow","bold":true},{text:" 名",color:"gold"},{text:"  ｜  ",color:"gray"},{text:"已连线 ✔",color:"green",bold:true},{text:"（用时 ",color:"gray"},{text:"$(s1).$(t1)",color:"aqua"},{text:" 秒） ｜ 点亮 ",color:"gray"},{"score":{"name":"@s","objective":"workshop.done"},"color":"yellow"},{text:"/25 格",color:"gray"}]
