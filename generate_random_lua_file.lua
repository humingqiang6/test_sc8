-- Function to generate a random filename
local function generateRandomFilename()
    local charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    local filename = "grades_"
    
    math.randomseed(os.time())
    
    for i = 1, 8 do
        filename = filename .. charset:sub(math.random(1, #charset), math.random(1, #charset))
    end
    
    return filename .. ".lua"
end

-- Student grades table
local studentGrades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Function to calculate average grade
local function calculateAverage(grades)
    local total = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        total = total + student.grade
        count = count + 1
    end
    
    if count > 0 then
        return total / count
    else
        return 0
    end
end

-- Calculate average
local average = calculateAverage(studentGrades)

-- Generate random filename
local randomFilename = generateRandomFilename()

-- Write the data to the random-named file
local file = io.open(randomFilename, "w")
if file then
    file:write("-- Student grades data saved to randomly named file\n")
    file:write("local studentGrades = {\n")
    
    for i, student in ipairs(studentGrades) do
        file:write("    {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n")
    end
    
    file:write("}\n\n")
    file:write("-- Average grade: " .. string.format("%.2f", average) .. "\n")
    file:write("return {\n")
    file:write("    students = studentGrades,\n")
    file:write("    average = " .. average .. "\n")
    file:write("}\n")
    
    file:close()
    
    print("Data saved to: " .. randomFilename)
    print("Average grade: " .. string.format("%.2f", average))
else
    print("Error: Could not create file " .. randomFilename)
end