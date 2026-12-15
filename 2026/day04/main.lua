local Barcodes = {}

function Read_file_lines()
    local input = io.open("input.txt", "r")
    if not input then
        print("ERROR: couldn't open file")
        return
    end

    local barcode = {}

    while true do
        local char = input:read(1)
        if not char then break end

        if char == '\n' then
            if #barcode > 0 then
                table.insert(Barcodes, barcode)
            end
            barcode = {}
        elseif char ~= '\r' then
            table.insert(barcode, char)
        end
    end

    if #barcode > 0 then
        table.insert(Barcodes, barcode)
    end

    input:close()
end

function Read_file()
    local input = io.open("input.txt", "r")
    if not input then
        print("ERROR: couldn't open file")
        return
    end

    local barcode = {}

    while true do
        local char = input:read(1)
        if not char then break end

        if char ~= '\r' then
            table.insert(barcode, char)
        end
    end

    if #barcode > 0 then
        table.insert(Barcodes, barcode)
    end

    input:close()
end

Barcode = {
    barcode = {},
    ucolors = {},
    instructions = 0
}

function Barcode:Get_ucolors()
    for i = 1, #self.barcode do
        local found = false

        for j = 1, #self.ucolors do
            if self.barcode[i] == self.ucolors[j] then found = true end
        end
        if not found and self.barcode[i] ~= '?' then table.insert(self.ucolors, self.barcode[i]) end
    end
end

function Barcode:Get_instructions()
    local n = #self.barcode

    for k = 1, n do
        local pattern = {}
        local valid = true

        for i = 1, n do
            local patternIndex = ((i - 1) % k) + 1
            local char = self.barcode[i]

            if char ~= '?' then
                if pattern[patternIndex] == nil then
                    pattern[patternIndex] = char
                elseif pattern[patternIndex] ~= char then
                    valid = false
                    break
                end
            end
        end

        if valid then
            return k
        end
    end

    return 1
end

Read_file_lines()

Count = 0
for i = 1, #Barcodes do
    Barcode.barcode = Barcodes[i]
    Barcode.instructions = Barcode:Get_instructions()

    Count = Count + Barcode.instructions
end
print(Count)
