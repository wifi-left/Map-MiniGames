##
## 兽圈争霸：阶段一越界怪物拉回随机生成点（执行者=怪物，直接枚举 40 个生成点，不使用 macros）
##
execute store result score ranch.rnd board run random value 0..39
execute if score ranch.rnd board matches 0 run tp @s -538 -58 609
execute if score ranch.rnd board matches 1 run tp @s -538 -58 605
execute if score ranch.rnd board matches 2 run tp @s -538 -58 600
execute if score ranch.rnd board matches 3 run tp @s -540 -58 606
execute if score ranch.rnd board matches 4 run tp @s -540 -58 613
execute if score ranch.rnd board matches 5 run tp @s -540 -58 618
execute if score ranch.rnd board matches 6 run tp @s -539 -58 624
execute if score ranch.rnd board matches 7 run tp @s -540 -58 629
execute if score ranch.rnd board matches 8 run tp @s -547 -58 631
execute if score ranch.rnd board matches 9 run tp @s -553 -58 631
execute if score ranch.rnd board matches 10 run tp @s -556 -58 631
execute if score ranch.rnd board matches 11 run tp @s -563 -58 630
execute if score ranch.rnd board matches 12 run tp @s -569 -58 625
execute if score ranch.rnd board matches 13 run tp @s -572 -58 621
execute if score ranch.rnd board matches 14 run tp @s -572 -58 615
execute if score ranch.rnd board matches 15 run tp @s -572 -58 610
execute if score ranch.rnd board matches 16 run tp @s -572 -58 605
execute if score ranch.rnd board matches 17 run tp @s -570 -58 601
execute if score ranch.rnd board matches 18 run tp @s -564 -58 600
execute if score ranch.rnd board matches 19 run tp @s -559 -58 600
execute if score ranch.rnd board matches 20 run tp @s -552 -58 600
execute if score ranch.rnd board matches 21 run tp @s -546 -58 600
execute if score ranch.rnd board matches 22 run tp @s -540 -58 600
execute if score ranch.rnd board matches 23 run tp @s -533 -58 600
execute if score ranch.rnd board matches 24 run tp @s -527 -58 600
execute if score ranch.rnd board matches 25 run tp @s -521 -58 599
execute if score ranch.rnd board matches 26 run tp @s -515 -58 600
execute if score ranch.rnd board matches 27 run tp @s -510 -58 600
execute if score ranch.rnd board matches 28 run tp @s -505 -58 604
execute if score ranch.rnd board matches 29 run tp @s -505 -58 610
execute if score ranch.rnd board matches 30 run tp @s -505 -58 616
execute if score ranch.rnd board matches 31 run tp @s -505 -58 622
execute if score ranch.rnd board matches 32 run tp @s -505 -58 627
execute if score ranch.rnd board matches 33 run tp @s -510 -58 629
execute if score ranch.rnd board matches 34 run tp @s -515 -58 630
execute if score ranch.rnd board matches 35 run tp @s -522 -58 630
execute if score ranch.rnd board matches 36 run tp @s -527 -58 629
execute if score ranch.rnd board matches 37 run tp @s -532 -58 629
execute if score ranch.rnd board matches 38 run tp @s -538 -58 629
execute if score ranch.rnd board matches 39 run tp @s -541 -58 629
