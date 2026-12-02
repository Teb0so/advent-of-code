Waypoints =    {'r', 'o', 'y', 'g', 'b', 'v'}
Instructions = {}

function Waypoints:get_prev(current)
    if current == 1 then
        next = #Waypoints
    else
        next = current - 1
    end
    return next
end

function Instructions:sort()
    local sorted = {}
    local current = 1

    for n = 1, #Waypoints do
        for i = 1, #Instructions do 
            if Instructions[i] == Waypoints[current] then
                table.insert(sorted, Instructions[i])
            end
        end
        current = Waypoints:get_prev(current)
    end
    Instructions = sorted
end

function Waypoints:get_next(current)
    if current  == #Waypoints then
        next = 1
    else
        next = current + 1
    end
    return next
end

input = io.open("input.txt", "r")
if not input then print("ERROR: couldn't open file") return end

while true do
    local char = input:read(1)
    if not char then break end
    table.insert(Instructions, char)
end
table.remove(Instructions)

Instructions.sort(Instructions)

Steps = 1
Current = 1

for i = 1, #Instructions do
    if Instructions[i] == Waypoints[Waypoints:get_next(Current)] then
        Steps = Steps + 1
        Current = Waypoints:get_next(Current)
        end
    while Instructions[i] ~= Waypoints[Waypoints:get_next(Current)] do
        Steps = Steps + 1
        Current = Waypoints:get_next(Current)
    end
end

print(Steps)
