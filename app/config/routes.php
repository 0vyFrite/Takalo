<?php

use app\controllers\ApiExampleController;
use app\controllers\AuthController;
use app\controllers\ConversationController;
use app\controllers\EchangeController;
use app\controllers\HomeController;
use app\controllers\MessageController;
use app\middlewares\SecurityHeadersMiddleware;
use flight\Engine;
use flight\net\Router;

/** 
 * @var Router $router 
 * @var Engine $app
 */

// Auth routes (public access)


// This wraps all routes in the group with the SecurityHeadersMiddleware
$router->group('', function (Router $router) use ($app) {
    $router->group('/api', function (Router $router) use ($app) {
        $router->get('/echanges', [EchangeController::class, 'getAllEchanges']);
    });

    $router->group('/echanges', function (Router $router) use ($app) {
        $router->get('/', [EchangeController::class, 'renderEchanges']);
    });
}, [SecurityHeadersMiddleware::class]);
