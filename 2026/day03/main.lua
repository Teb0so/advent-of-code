local function check_bounds(x, y, max)
    if x < 1 or x > max or
       y < 1 or y > max then
    return false
    else return true
    end
end

local function check_square(x, y)
    local square_count = 0
    for i = 1, #Map do
        for j = 0, #Map do
            local v1 = {x = x, y = y}
            local v2 = {x = v1.x + i, y = v1.y + j}
            local v3 = {x = v2.x - j, y = v2.y + i}
            local v4 = {x = v3.x - i, y = v3.y - j}
            if not check_bounds(v2.x, v2.y, #Map) or
               not check_bounds(v3.x, v3.y, #Map) or
               not check_bounds(v4.x, v4.y, #Map) then
            break
            end

            if  Map[v1.x][v1.y] == '#' and
                Map[v2.x][v2.y] == '#' and
                Map[v3.x][v3.y] == '#' and
                Map[v4.x][v4.y] == '#' then
                square_count = square_count + 1
            end
        end
    end
    return square_count
end

input = io.open("input.txt", "r")
if not input then print("ERROR: couldn't open file") return end

Map = {}

local array = {}
while true do
    local char = input:read(1)
    if not char then break end
    if char == '\n' then
        table.insert(Map, array)
        array = {}
    else
        table.insert(array, char)
    end
end

Square_count = 0
for x = 1, #Map do
    for y = 1, #Map[1] do
        Square_count = Square_count + check_square(x, y)
    end
end

print(Square_count)
