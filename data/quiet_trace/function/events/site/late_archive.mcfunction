execute store result score #late_site_sound qt run random value 1..3
execute if score #late_site_sound qt matches 1 run playsound minecraft:block.lectern.book_page_turn block @a[gamemode=survival,distance=..26] ~ ~1 ~ 0.14 0.60
execute if score #late_site_sound qt matches 2 run playsound minecraft:block.chiseled_bookshelf.insert.enchanted block @a[gamemode=survival,distance=..26] ~ ~1 ~ 0.10 0.72
execute if score #late_site_sound qt matches 3 run playsound minecraft:block.barrel.open block @a[gamemode=survival,distance=..26] ~ ~1 ~ 0.12 0.50
