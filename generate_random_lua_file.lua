-- Function to generate a random string for the filename
function generateRandomString(length)
    local randomString = ""
    local charset = "abcdefghijklmnopqrstuvwxyz0123456789"
    
    math.randomseed(os.time())
    
    for i = 1, length do
        local randomIndex = math.random(1, #charset)
        randomString = randomString .. charset:sub(randomIndex, randomIndex)
    end
    
    return randomString
end

-- Lua table to store student grades
local studentGrades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Function to calculate average grade
function calculateAverage(grades)
    local sum = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        sum = sum + student.grade
        count = count + 1
    end
    
    if count > 0 then
        return sum / count
    else
        return 0
    end
end

-- Calculate the average grade
local averageGrade = calculateAverage(studentGrades)

-- Generate a random filename
local randomName = generateRandomString(10)
local fileName = randomName .. ".lua"

-- Create and write to the random-named file
local file = io.open(fileName, "w")
if file then
    file:write("-- Student grades data\n")
    file:write("local studentGrades = {\n")
    
    for i, student in ipairs(studentGrades) do
        file:write("    {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n")
    end
    
    file:write("}\n\n")
    file:write("-- Average grade: " .. string.format("%.2f", averageGrade) .. "\n")
    file:write("return {\n")
    file:write("    grades = studentGrades,\n")
    file:write("    average = " .. string.format("%.2f", averageGrade) .. "\n")
    file:write("}\n")
    
    file:close()
    
    print("Data saved to: " .. fileName)
    print("Student Grades:")
    for i, student in ipairs(studentGrades) do
        print("  " .. student.name .. ": " .. student.grade)
    end
    print("\nAverage Grade: " .. string.format("%.2f", averageGrade))
else
    print("Error: Could not create file " .. fileName)
end