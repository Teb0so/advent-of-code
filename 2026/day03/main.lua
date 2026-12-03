local function check_square(i, j)
    local limit = function()
        local limit = 0
        if j > i then limit = #Map - j else limit = #Map - i end
        return limit
    end

    local square_count = 0
    for _i = 1, limit() do
        if Map[i][j] == '#' and
            Map[i+_i][j] == '#' and
            Map[i][j + _i] == '#' and
            Map[i + _i][j + _i] == '#' then
            square_count = square_count + 1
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
for i = 1, #Map do
    for j = 1, #Map[1] do
        Square_count = Square_count + check_square(i, j)
    end
end

print(Square_count)
