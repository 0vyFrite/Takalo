<?php
namespace app\models;

use flight\Engine;
use PDO;

class EchangeModel
{
    private $db;

    public function __construct($db)
    {
        $this->db = $db;
    }

    public function getAllEchanges()
    {
        $stmt = $this->db->query('SELECT * FROM echange_details');
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }

    public function getEchangesByUserId($userId)
    {
        $status = 2;
        $stmt = $this->db->prepare('SELECT * FROM echange_details WHERE idProprietaire1 = :user_id OR idProprietaire2 = :user_id AND idStatus = :idStatus');
        $stmt->execute(['user_id' => $userId, 'idStatus' => $status]);
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }
}