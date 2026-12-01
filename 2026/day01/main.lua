MULTIPLY_AMMOUNT = 3

input = io.open("input.txt", "r")
if not input then print("ERROR: couldn't open file") return end

items = {}

for line in input:lines() do
    local inserted = false
    local object = {id = line, count = 1}
    for j, item in ipairs(items) do
        if line == item.id then
            item.count = item.count + 1
            inserted = true
            break
        end
    end
    if not inserted then table.insert(items, object) end
end

function Most_Commoncomp(a, b) return a.count > b.count end
function Least_Commoncomp(a, b) return a.count < b.count end

for i = 1, #items do
    table.sort(items, Most_Commoncomp)
    n = 1
    for j = 1, MULTIPLY_AMMOUNT do
        n = n * items[j].id
    end
end

print(n)
