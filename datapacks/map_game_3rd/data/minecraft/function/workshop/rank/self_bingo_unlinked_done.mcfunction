##
## 工坊大师：Bingo 个人成绩展示（未连线但至少点亮 1 格；宏参数 s2, t2）
##
$tellraw @s ["",{text:"你的队伍成绩：",color:"yellow"},{text:"第 ",color:"gold",bold:true},{"score":{"name":"@s","objective":"workshop.rank"},"color":"yellow","bold":true},{text:" 名",color:"gold"},{text:"  ｜  ",color:"gray"},{text:"未连线",color:"gray"},{text:" ｜ 点亮 ",color:"white"},{"score":{"name":"@s","objective":"workshop.done"},"color":"yellow"},{text:"/25 格",color:"gray"},{text:" ｜ 最后点亮 ",color:"gray"},{text:"$(s2).$(t2)",color:"aqua"},{text:" 秒",color:"gray"}]
