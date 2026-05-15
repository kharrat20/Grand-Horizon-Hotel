<?php
session_start();
require_once 'db.php';

header('Content-Type: application/json');

$action = $_GET['action'] ?? '';

if ($action === 'register') {
    $full_name = $_POST['full_name'] ?? '';
    $email = $_POST['email'] ?? '';
    $password = $_POST['password'] ?? '';
    
    if (!$full_name || !$email || !$password) {
        echo json_encode(['error' => 'All fields are required']);
        exit;
    }

    // Handle Profile Picture Upload
    $profile_pic = 'default-profile.png';
    if (isset($_FILES['profile_pic']) && $_FILES['profile_pic']['error'] === UPLOAD_ERR_OK) {
        $upload_dir = '../assets/uploads/profiles/';
        if (!is_dir($upload_dir)) {
            mkdir($upload_dir, 0777, true);
        }
        
        $file_ext = pathinfo($_FILES['profile_pic']['name'], PATHINFO_EXTENSION);
        $file_name = uniqid('profile_') . '.' . $file_ext;
        $target_file = $upload_dir . $file_name;
        
        if (move_uploaded_file($_FILES['profile_pic']['tmp_id'], $target_file)) {
            $profile_pic = $file_name;
        }
    }

    $hashed_password = password_hash($password, PASSWORD_DEFAULT);

    try {
        $stmt = $pdo->prepare("INSERT INTO users (full_name, email, password, profile_pic) VALUES (?, ?, ?, ?)");
        $stmt->execute([$full_name, $email, $hashed_password, $profile_pic]);
        echo json_encode(['success' => 'Registration successful']);
    } catch (PDOException $e) {
        if ($e->getCode() == 23000) {
            echo json_encode(['error' => 'Email already exists']);
        } else {
            echo json_encode(['error' => 'Registration failed: ' . $e->getMessage()]);
        }
    }
}

elseif ($action === 'login') {
    $email = $_POST['email'] ?? '';
    $password = $_POST['password'] ?? '';

    $stmt = $pdo->prepare("SELECT * FROM users WHERE email = ?");
    $stmt->execute([$email]);
    $user = $stmt->fetch();

    if ($user && password_verify($password, $user['password'])) {
        $_SESSION['user_id'] = $user['id'];
        $_SESSION['user_name'] = $user['full_name'];
        $_SESSION['profile_pic'] = $user['profile_pic'];
        echo json_encode(['success' => 'Login successful', 'user' => [
            'name' => $user['full_name'],
            'profile_pic' => $user['profile_pic']
        ]]);
    } else {
        echo json_encode(['error' => 'Invalid email or password']);
    }
}

elseif ($action === 'logout') {
    session_destroy();
    echo json_encode(['success' => 'Logged out']);
}

elseif ($action === 'check') {
    if (isset($_SESSION['user_id'])) {
        echo json_encode([
            'logged_in' => true,
            'user' => [
                'name' => $_SESSION['user_name'],
                'profile_pic' => $_SESSION['profile_pic']
            ]
        ]);
    } else {
        echo json_encode(['logged_in' => false]);
    }
}
?>
