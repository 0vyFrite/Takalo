<?php
namespace app\controllers;

use Flight;
use flight\Engine;
use app\models\EchangeModel;
use PDO;

class EchangeController
{
    private EchangeModel $echangeModel;
    private Engine $app;

    public function __construct(Engine $app)
    {
        $this->echangeModel = new EchangeModel(Flight::db());
        $this->app = $app;
    }

    public function getAllEchanges()
    {
        $echanges = $this->echangeModel->getAllEchanges();
        return $this->app->json(
            ['status' => 'success', 'data' => $echanges]
        );
    }

    public function renderEchanges()
    {
        $userId = 1;
        $echanges = $this->echangeModel->getEchangesByUserId($userId);
        return $this->app->view()->render('echangeList', ['echanges' => $echanges]);
    }
}