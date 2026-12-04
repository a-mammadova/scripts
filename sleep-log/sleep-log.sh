#!/bin/zsh
PIPE="./sleep_pipe"
local bedtime
local sleep_attempt
local awakenings
local fell_asleep
local final_wake
local out_of_bed
local sleepiness
local caffeine
local naps

read "bedtime?when did u get in bed? "
read "sleep_attempt?when did u actually try to sleep? "
read "awakenings?how many times did u wake up throughout the night? "
read "fell_asleep?when did u fall asleep? "
read "final_wake?when was ur final awakening? "
read "out_of_bed?when did u get out of bed? "
read "sleepiness?daytime sleepiness (1-10): "
read "caffeine?did u consume caffeine (y/n): "
read "naps?did u take any naps? (y/n): "

sqlite3 sleep-log.db < "$PIPE" &
SQLITE_PID=$!

SQL="INSERT INTO sleep_data (bedtime, sleep_attempt, awakenings, fell_asleep, final_wake, out_of_bed, sleepiness, caffeine, naps) 
VALUES ('$bedtime', '$sleep_attempt', '$awakenings', '$fell_asleep', '$final_wake', '$out_of_bed', '$sleepiness', '$caffeine', '$naps');"

echo "$SQL" > "$PIPE"

kill "$SQLITE_PID"
