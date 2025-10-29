open System
open System.IO

// Function to generate a random filename
let generateRandomFileName extension =
    let chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
    let random = Random()
    let randomString = 
        [1..10] 
        |> List.map (fun _ -> chars.[random.Next(chars.Length)])
        |> List.toArray
        |> System.String
    sprintf "%s%s" randomString extension

// Function to process a list of numbers
let processNumbers numbers =
    let sum = List.sum numbers
    let average = List.averageBy float numbers
    let max = List.max numbers
    let min = List.min numbers
    let squared = List.map (fun x -> x * x) numbers
    (sum, average, max, min, squared)

// Example list of numbers to process
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let (sum, average, max, min, squared) = processNumbers numbers

// Format the results
let results = 
    sprintf "Original numbers: %A\nSum: %d\nAverage: %.2f\nMax: %d\nMin: %d\nSquared: %A" 
        numbers sum average max min squared

// Generate a random filename
let fileName = generateRandomFileName ".txt"

// Save results to file
File.WriteAllText(fileName, results)

printfn "Results saved to file: %s" fileName
printfn "%s" results