<?php
/**
 * Form Processing Script
 * Handles form submissions and saves data
 */

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if the request method is POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    
    // Process form data
    $name = isset($_POST["name"]) ? sanitizeInput($_POST["name"]) : "";
    $email = isset($_POST["email"]) ? sanitizeInput($_POST["email"]) : "";
    $message = isset($_POST["message"]) ? sanitizeInput($_POST["message"]) : "";
    
    // Validation
    $errors = array();
    
    if (empty($name)) {
        $errors[] = "Name is required";
    }
    
    if (empty($email)) {
        $errors[] = "Email is required";
    } else if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format";
    }
    
    if (empty($message)) {
        $errors[] = "Message is required";
    }
    
    // If no errors, save the data
    if (empty($errors)) {
        
        // Prepare data for saving
        $formData = array(
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        );
        
        // Save to a JSON file
        $filename = "form_submissions.json";
        $jsonData = array();
        
        // Read existing data if file exists
        if (file_exists($filename)) {
            $jsonContent = file_get_contents($filename);
            $jsonData = json_decode($jsonContent, true) ?: array();
        }
        
        // Add new form data
        $jsonData[] = $formData;
        
        // Write back to file
        file_put_contents($filename, json_encode($jsonData, JSON_PRETTY_PRINT));
        
        // Success response
        echo "<!DOCTYPE html>
        <html lang='en'>
        <head>
            <meta charset='UTF-8'>
            <meta name='viewport' content='width=device-width, initial-scale=1.0'>
            <title>Form Submitted</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 50px; }
                .success { color: green; }
            </style>
        </head>
        <body>
            <div class='success'>
                <h2>Form Submitted Successfully!</h2>
                <p>Thank you for your submission, {$name}.</p>
                <p>We have received your message and will get back to you soon.</p>
                <p><a href=''>Submit another form</a></p>
            </div>
        </body>
        </html>";
        
    } else {
        // Display errors
        echo "<!DOCTYPE html>
        <html lang='en'>
        <head>
            <meta charset='UTF-8'>
            <meta name='viewport' content='width=device-width, initial-scale=1.0'>
            <title>Form Errors</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 50px; }
                .error { color: red; }
            </style>
        </head>
        <body>
            <div class='error'>
                <h2>Please fix the following errors:</h2>
                <ul>";
        foreach ($errors as $error) {
            echo "<li>" . $error . "</li>";
        }
        echo "  </ul>
                <p><a href='javascript:history.back()'>Go back and fix errors</a></p>
            </div>
        </body>
        </html>";
    }
    
} else {
    // Display the form if not a POST request
    echo "<!DOCTYPE html>
    <html lang='en'>
    <head>
        <meta charset='UTF-8'>
        <meta name='viewport' content='width=device-width, initial-scale=1.0'>
        <title>Contact Form</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 50px; max-width: 600px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; box-sizing: border-box; }
            input[type='submit'] { background-color: #4CAF50; color: white; border: none; cursor: pointer; }
            input[type='submit']:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <h1>Contact Form</h1>
        <form method='post' action='" . htmlspecialchars($_SERVER["PHP_SELF"]) . "'>
            <div class='form-group'>
                <label for='name'>Name:</label>
                <input type='text' id='name' name='name' required>
            </div>
            
            <div class='form-group'>
                <label for='email'>Email:</label>
                <input type='email' id='email' name='email' required>
            </div>
            
            <div class='form-group'>
                <label for='message'>Message:</label>
                <textarea id='message' name='message' rows='5' required></textarea>
            </div>
            
            <div class='form-group'>
                <input type='submit' value='Submit'>
            </div>
        </form>
    </body>
    </html>";
}
?>