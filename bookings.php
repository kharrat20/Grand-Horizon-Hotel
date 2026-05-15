<?php
session_start();
require_once 'db.php';

header('Content-Type: application/json');

// Check if user is logged in
if (!isset($_SESSION['user_id'])) {
    echo json_encode(['error' => 'Please login to book a room']);
    exit;
}

$user_id = $_SESSION['user_id'];

if ($_SERVER['REQUEST_METHOD'] === 'GET') {
    // Fetch bookings for the logged-in user
    $stmt = $pdo->prepare("
        SELECT b.*, r.room_type, h.name as hotel_name, h.country 
        FROM bookings b
        JOIN rooms r ON b.room_id = r.id
        JOIN hotels h ON r.hotel_id = h.id
        WHERE b.user_id = ?
        ORDER BY b.check_in DESC
    ");
    $stmt->execute([$user_id]);
    echo json_encode($stmt->fetchAll());
} 

elseif ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $data = json_decode(file_get_contents('php://input'), true);
    
    if (!$data) {
        echo json_encode(['error' => 'Invalid data']);
        exit;
    }

    $room_id = $data['room_id'];
    $check_in = $data['check_in'];
    $check_out = $data['check_out'];
    $total_price = $data['total_price'];

    // Overlap check
    $stmt = $pdo->prepare("SELECT COUNT(*) FROM bookings WHERE room_id = ? AND status != 'Cancelled' AND (
        (check_in <= ? AND check_out >= ?) OR
        (check_in <= ? AND check_out >= ?) OR
        (? <= check_in AND ? >= check_out)
    )");
    $stmt->execute([$room_id, $check_in, $check_in, $check_out, $check_out, $check_in, $check_out]);
    
    if ($stmt->fetchColumn() > 0) {
        echo json_encode(['error' => 'Room is already booked for these dates']);
        exit;
    }

    $stmt = $pdo->prepare("INSERT INTO bookings (room_id, user_id, check_in, check_out, total_price) VALUES (?, ?, ?, ?, ?)");
    $stmt->execute([$room_id, $user_id, $check_in, $check_out, $total_price]);
    
    echo json_encode(['success' => 'Booking confirmed!', 'id' => $pdo->lastInsertId()]);
}

elseif ($_SERVER['REQUEST_METHOD'] === 'DELETE') {
    $data = json_decode(file_get_contents('php://input'), true);
    $id = $data['id'] ?? null;
    if (!$id) {
        echo json_encode(['error' => 'Booking ID required']);
        exit;
    }

    $stmt = $pdo->prepare("UPDATE bookings SET status = 'Cancelled' WHERE id = ? AND user_id = ?");
    $stmt->execute([$id, $user_id]);
    
    echo json_encode(['success' => 'Booking cancelled']);
}
?>
