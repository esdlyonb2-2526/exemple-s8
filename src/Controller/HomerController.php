<?php

namespace App\Controller;

use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;

final class HomerController extends AbstractController
{
    #[Route('/', name: 'app_homer')]
    public function index(): Response
    { //Hello I am Mr Comment
        return $this->render('homer/index.html.twig', [
            'controller_name' => 'HomerController',
        ]);
    }
}
