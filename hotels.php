<?php
require_once 'db.php';
header('Content-Type: application/json');

$method = $_SERVER['REQUEST_METHOD'];

if ($method === 'GET') {
    if (isset($_GET['id'])) {
        $stmt = $pdo->prepare("SELECT * FROM hotels WHERE id = ?");
        $stmt->execute([$_GET['id']]);
        $hotel = $stmt->fetch();
        
        // Fetch reviews for this hotel
        $revStmt = $pdo->prepare("SELECT * FROM reviews WHERE hotel_id = ? ORDER BY created_at DESC");
        $revStmt->execute([$_GET['id']]);
        $hotel['reviews'] = $revStmt->fetchAll();
        
        echo json_encode($hotel);
    } else {
        $query = "SELECT * FROM hotels WHERE 1=1";
        $params = [];

        if (!empty($_GET['country'])) {
            $query .= " AND country = ?";
            $params[] = $_GET['country'];
        }
        if (!empty($_GET['stars'])) {
            $query .= " AND stars >= ?";
            $params[] = $_GET['stars'];
        }
        if (isset($_GET['pool']) && $_GET['pool'] == '1') {
            $query .= " AND has_pool = 1";
        }
        if (isset($_GET['gym']) && $_GET['gym'] == '1') {
            $query .= " AND has_gym = 1";
        }
        if (isset($_GET['sports']) && $_GET['sports'] == '1') {
            $query .= " AND has_sports = 1";
        }

        $stmt = $pdo->prepare($query);
        $stmt->execute($params);
        echo json_encode($stmt->fetchAll());
    }
}
?>
