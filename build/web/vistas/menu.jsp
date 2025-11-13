<%-- 
    Document   : menu
    Created on : 11-04-2025, 06:20:37 PM
    Author     : danie
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sabor Salvadoreño - Menú</title>
    <link rel="stylesheet" href="<%= request.getContextPath()%>/css/menu.css">
    <link rel="stylesheet" href="<%= request.getContextPath()%>/css/home.css">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>


    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
    <!-- Google Fonts -->
    <link
        href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600;700&family=Poppins:wght@300;400;500&display=swap"
        rel="stylesheet">


</head>

<body>
    <style>
        html {
            overflow-y: scroll;
        }
    </style>
    <!-- PLACEHOLDER PARA LA NAVBAR -->
    <div id="navbar-placeholder"></div>

    <!-- HEADER DEL MENÚ -->
    <div class="menu-header">
        <div class="container">
            <h1 class="display-4 fw-bold">Nuestro Menú</h1>
            <p>Disfruta de los auténticos sabores de El Salvador, preparados con recetas tradicionales y
                los mejores ingredientes</p>
        </div>
    </div>


    <div class="container mb-5">

        <!-- Botones de filtro -->
        <div class="filter-container text-center mb-4">
            <button class="filter-btn active" data-filter="all">Todo</button>
            <button class="filter-btn" data-filter="platillos-tipicos">Platillos Típicos</button>
            <button class="filter-btn" data-filter="antojitos">Antojitos</button>
            <button class="filter-btn" data-filter="mariscos">Mariscos</button>
            <button class="filter-btn" data-filter="bebidas">Bebidas</button>
            <button class="filter-btn" data-filter="sopas">Sopas</button>
        </div>



        <div class="menu-container">
            <!-- Pupusas Revueltas -->
            <div class="menu-card position-relative menu-item" data-category="platillos-tipicos">
                <div class="card-front">
                    <img src="../imagenes/PupusasRevueltas.avif" alt="Pupusas">
                    <div class="card-body">
                        <h5 class="card-title">Pupusas Revueltas</h5>
                        <p class="description">Tortillas de maíz rellenas de queso, chicharrón y frijoles.</p>
                        <div class="d-flex justify-content-between align-items-center">
                            <span class="price">$3.50</span>
                        </div>
                        <button class="btn-details mt-2">Ver Detalles</button>
                    </div>
                </div>
                <div class="card-back">
                    <img src="../imagenes/PupusasRevueltas.avif" alt="Pupusas">
                    <div class="card-back-content">
                        <h5>Pupusas Revueltas</h5>
                        <div class="highlight-info">
                            <p><strong>Ingredientes:</strong> Masa de maíz, queso, chicharrón, frijoles refritos,
                                curtido
                                (repollo, zanahoria, cebolla).</p>
                        </div>
                        <p>Plato nacional de El Salvador, servido tradicionalmente con salsa de tomate y curtido.</p>
                        <p><strong>Preparación:</strong> Las pupusas se cocinan en un comal hasta quedar doradas por
                            ambos
                            lados.</p>
                    </div>
                    <div class="card-back-footer">
                        <button class="btn-back">Volver</button>
                    </div>
                </div>
            </div>

            <!-- Pasteles Salvadoreños -->
            <div class="menu-card position-relative menu-item" data-category="platillos-tipicos antojitos">
                <div class="card-front">
                    <img src="../imagenes/pastelesSalv.jpeg" alt="Pasteles">
                    <div class="card-body">
                        <h5 class="card-title">Pasteles Salvadoreños</h5>
                        <p class="description">Masa rellena de carne, pollo o verduras, frita hasta obtener una textura
                            dorada y crujiente</p>
                        <div class="d-flex justify-content-between align-items-center">
                            <span class="price">$3.50</span>
                        </div>
                        <button class="btn-details mt-2">Ver Detalles</button>
                    </div>
                </div>
                <div class="card-back">
                    <img src="../imagenes/pastelesSalv.jpeg" alt="Pasteles">
                    <div class="card-back-content">
                        <h5>Pasteles Salvadoreños</h5>
                        <div class="highlight-info">
                            <p><strong>Ingredientes:</strong> Masa de yuca o plátano, carne de res/pollo, papas,
                                arvejas,
                                especias, hojas de plátano.</p>
                        </div>
                        <p>Pastel típico envuelto en hojas de plátano y frito, con un sabor único y textura crujiente
                            por
                            fuera y suave por dentro.</p>
                        <p><strong>Acompañamiento:</strong> Se sirve tradicionalmente con salsa de tomate y ensalada.
                        </p>
                    </div>
                    <div class="card-back-footer">
                        <button class="btn-back">Volver</button>
                    </div>
                </div>
            </div>

            <!-- Elote -->
            <div class="menu-card position-relative menu-item" data-category="platillos-tipicos antojitos">
                <div class="card-front">
                    <img src="../imagenes/Elote.avif" alt="Elote">
                    <div class="card-body">
                        <h5 class="card-title">Elote</h5>
                        <p class="description">Elote tierno. Un clásico de la gastronomía salvadoreña.</p>
                        <div class="d-flex justify-content-between align-items-center">
                            <span class="price">$3.50</span>
                        </div>
                        <button class="btn-details mt-2">Ver Detalles</button>
                    </div>
                </div>
                <div class="card-back">
                    <img src="../imagenes/Elote.avif" alt="Elote">
                    <div class="card-back-content">
                        <h5>Elote</h5>
                        <div class="highlight-info">
                            <p><strong>Ingredientes:</strong> Maíz tierno, mantequilla, sal, queso, crema, chile en
                                polvo.
                            </p>
                        </div>
                        <p>Maíz tierno cocido, servido con mantequilla, sal, queso y crema. Un antojito popular en toda
                            Centroamérica.</p>
                        <p><strong>Variantes:</strong> También disponible en vaso (desgranado) con los mismos
                            ingredientes.
                        </p>
                    </div>
                    <div class="card-back-footer">
                        <button class="btn-back">Volver</button>
                    </div>
                </div>
            </div>

            <!-- Tamales de Elote -->
            <div class="menu-card position-relative menu-item" data-category="platillos-tipicos">
                <div class="card-front">
                    <img src="../imagenes/tamalesElote.jpeg" alt="Tamales">
                    <div class="card-body">
                        <h5 class="card-title">Tamales de Elote</h5>
                        <p class="description">Tamales dulces de maíz tierno, envueltos en hojas de plátano. Perfectos
                            para
                            el desayuno</p>
                        <div class="d-flex justify-content-between align-items-center">
                            <span class="price">$3.50</span>
                        </div>
                        <button class="btn-details mt-2">Ver Detalles</button>
                    </div>
                </div>
                <div class="card-back">
                    <img src="../imagenes/tamalesElote.jpeg" alt="Tamales">
                    <div class="card-back-content">
                        <h5>Tamales de Elote</h5>
                        <div class="highlight-info">
                            <p><strong>Ingredientes:</strong> Maíz tierno, mantequilla, azúcar, canela, leche, hojas de
                                plátano.</p>
                        </div>
                        <p>Tamales dulces típicos hechos con maíz fresco, con un sabor ligeramente dulce y textura
                            suave.
                        </p>
                        <p><strong>Origen:</strong> Tradición culinaria prehispánica que se mantiene viva en la
                            gastronomía
                            salvadoreña.</p>
                    </div>
                    <div class="card-back-footer">
                        <button class="btn-back">Volver</button>
                    </div>
                </div>
            </div>

            <!-- Yuca con Chicharrones -->
            <div class="menu-card position-relative menu-item" data-category="antojitos">
                <div class="card-front">
                    <img src="../imagenes/yucaChicharron.webp" alt="Yuca con Chicharrones">
                    <div class="card-body">
                        <h5 class="card-title">Yuca con Chicharrones</h5>
                        <p class="description">Yuca frita servida con chicharrón de cerdo, curtido y salsa de tomate. Un
                            plato tradicional salvadoreño.</p>
                        <div class="d-flex justify-content-between align-items-center">
                            <span class="price">$5.50</span>
                        </div>
                        <button class="btn-details mt-2">Ver Detalles</button>
                    </div>
                </div>
                <div class="card-back">
                    <img src="../imagenes/yucaChicharron.webp" alt="Yuca con Chicharrones">
                    <div class="card-back-content">
                        <h5>Yuca con Chicharrones</h5>
                        <div class="highlight-info">
                            <p><strong>Ingredientes:</strong> Yuca, chicharrón de cerdo, curtido, salsa de tomate,
                                limón.
                            </p>
                        </div>
                        <p>Plato típico que combina la suavidad de la yuca frita con la textura crujiente del
                            chicharrón.
                        </p>
                        <p><strong>Recomendación:</strong> Acompañar con salsa de tomate casera y un poco de limón.</p>
                    </div>
                    <div class="card-back-footer">
                        <button class="btn-back">Volver</button>
                    </div>
                </div>
            </div>

            <div class="menu-card position-relative menu-item" data-category="antojitos">
                <div class="card-front">
                    <img src="../imagenes/empanadas.jpeg" alt="Empanadas">
                    <div class="card-body">
                        <h5 class="card-title">Empanadas de Platano</h5>
                        <p class="description">Empanadas de plátano maduro rellenas de frijoles o leche poleada.
                            Espolvoreadas con azúcar</p>
                        <div class="d-flex justify-content-between align-items-center">
                            <span class="price">$2.50</span>
                        </div>
                        <button class="btn-details mt-2">Ver Detalles</button>
                    </div>
                </div>
                <div class="card-back">
                    <img src="../imagenes/yucaChicharron.webp" alt="Yuca con Chicharrones">
                    <div class="card-back-content">
                        <h5>Empanadas de Platano</h5>
                        <div class="highlight-info">
                            <p><strong>Ingredientes:</strong> Plátano maduro, frijoles refritos, azúcar, canela, aceite.
                            </p>
                        </div>
                        p>Delicioso postre típico hecho con plátano maduro frito, relleno de frijoles dulces y
                        espolvoreado con azúcar y canela.</p>
                        <p><strong>Variantes:</strong> También disponibles rellenas de leche poleada (dulce de leche).
                        </p>
                    </div>
                    <div class="card-back-footer">
                        <button class="btn-back">Volver</button>
                    </div>
                </div>
            </div>

            <!-- Tamales de Elote -->
            <div class="menu-card position-relative menu-item" data-category="antojitos">
                <div class="card-front">
                    <img src="../imagenes/tamalesElote.jpeg" alt="Tamales">
                    <div class="card-body">
                        <h5 class="card-title">Tamales de Elote</h5>
                        <p class="description">Tamales dulces de maíz tierno, envueltos en hojas de plátano. Perfectos
                            para
                            el desayuno</p>
                        <div class="d-flex justify-content-between align-items-center">
                            <span class="price">$3.50</span>
                        </div>
                        <button class="btn-details mt-2">Ver Detalles</button>
                    </div>
                </div>
                <div class="card-back">
                    <img src="../imagenes/tamalesElote.jpeg" alt="Tamales">
                    <div class="card-back-content">
                        <h5>Tamales de Elote</h5>
                        <div class="highlight-info">
                            <p><strong>Ingredientes:</strong> Maíz tierno, mantequilla, azúcar, canela, leche, hojas de
                                plátano.</p>
                        </div>
                        <p>Tamales dulces típicos hechos con maíz fresco, con un sabor ligeramente dulce y textura
                            suave.
                        </p>
                        <p><strong>Origen:</strong> Tradición culinaria prehispánica que se mantiene viva en la
                            gastronomía
                            salvadoreña.</p>
                    </div>
                    <div class="card-back-footer">
                        <button class="btn-back">Volver</button>
                    </div>
                </div>
            </div>

            <!-- Ceviche Salvadoreño -->
            <div class="menu-card position-relative menu-item" data-category="mariscos">
                <div class="card-front">
                    <img src="../imagenes/cevicheSalv.avif" alt="Ceviche">
                    <div class="card-body">
                        <h5 class="card-title">Ceviche Salvadoreño</h5>
                        <p class="description">Pescado y mariscos marinados en limón, con tomate, cebolla, cilantro y
                            chile.
                            Acompañado de tostadas</p>
                        <div class="d-flex justify-content-between align-items-center">
                            <span class="price">$8.50</span>
                        </div>
                        <button class="btn-details mt-2">Ver Detalles</button>
                    </div>
                </div>
                <div class="card-back">
                    <img src="../imagenes/cevicheSalv.avif" alt="Ceviche">
                    <div class="card-back-content">
                        <h5>Ceviche Salvadoreño</h5>
                        <div class="highlight-info">
                            <p><strong>Ingredientes:</strong> Pescado blanco, camarones, jugo de limón, cebolla morada,
                                tomate, cilantro, chile, aguacate.</p>
                        </div>
                        <p>Plato refrescante de mariscos marinados en cítricos, con el toque especial de la gastronomía
                            salvadoreña.</p>
                        <p><strong>Servicio:</strong> Se acompaña con tostadas de maíz y aguacate.</p>
                    </div>
                    <div class="card-back-footer">
                        <button class="btn-back">Volver</button>
                    </div>
                </div>
            </div>




            <!-- Camarones a la Plancha -->
            <div class="menu-card position-relative menu-item" data-category="mariscos">
                <div class="card-inner">
                    <div class="card-front">
                        <img src="../imagenes/camarones.webp" alt="Camarones a la Plancha">
                        <div class="card-body">
                            <h5 class="card-title">Camarones a la Plancha</h5>
                            <p class="description">Camarones frescos a la plancha con ajo y mantequilla. Servidos con
                                arroz y ensalada fresca.</p>
                            <div class="d-flex justify-content-between align-items-center">
                                <span class="price">$5.50</span>
                            </div>
                            <button class="btn-details mt-2">Ver Detalles</button>
                        </div>
                    </div>
                    <div class="card-back">
                        <img src="../imagenes/camarones.webp" alt="Camarones a la Plancha">
                        <div class="card-back-content">
                            <h5>Camarones a la Plancha</h5>
                            <div class="highlight-info">
                                <p><strong>Ingredientes:</strong> Camarones grandes, ajo, mantequilla, limón, perejil,
                                    arroz, ensalada verde.</p>
                            </div>
                            <p>Camarones frescos cocinados a la perfección con ajo y mantequilla, acompañados de arroz y
                                ensalada fresca.</p>
                            <p><strong>Preparación:</strong> Los camarones se cocinan a fuego medio para conservar su
                                jugosidad.</p>
                        </div>
                        <div class="card-back-footer">
                            <button class="btn-back">Volver</button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Pescado Frito -->
            <div class="menu-card position-relative menu-item" data-category="mariscos">
                <div class="card-inner">
                    <div class="card-front">
                        <img src="../imagenes/pescado.avif" alt="Pescado Frito">
                        <div class="card-body">
                            <h5 class="card-title">Pescado Frito</h5>
                            <p class="description">Pescado entero frito crujiente, servido con encurtido de cebolla y
                                chile, arroz y plátano frito.</p>
                            <div class="d-flex justify-content-between align-items-center">
                                <span class="price">$3.50</span>
                            </div>
                            <button class="btn-details mt-2">Ver Detalles</button>
                        </div>
                    </div>
                    <div class="card-back">
                        <img src="../imagenes/pescado.avif" alt="Pescado Frito">
                        <div class="card-back-content">
                            <h5>Pescado Frito</h5>
                            <div class="highlight-info">
                                <p><strong>Ingredientes:</strong> Pescado entero (pargo o mojarra), harina, aceite,
                                    cebolla, chile, plátano maduro, arroz.</p>
                            </div>
                            <p>Pescado entero frito hasta quedar dorado y crujiente, servido con los tradicionales
                                acompañamientos.</p>
                            <p><strong>Característica:</strong> La piel queda crujiente mientras la carne permanece
                                jugosa.</p>
                        </div>
                        <div class="card-back-footer">
                            <button class="btn-back">Volver</button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Ceviche Salvadoreño -->
            <div class="menu-card position-relative menu-item" data-category="mariscos">
                <div class="card-front">
                    <img src="../imagenes/cevicheSalv.avif" alt="Ceviche">
                    <div class="card-body">
                        <h5 class="card-title">Ceviche Salvadoreño</h5>
                        <p class="description">Pescado y mariscos marinados en limón, con tomate, cebolla, cilantro y
                            chile.
                            Acompañado de tostadas</p>
                        <div class="d-flex justify-content-between align-items-center">
                            <span class="price">$8.50</span>
                        </div>
                        <button class="btn-details mt-2">Ver Detalles</button>
                    </div>
                </div>
                <div class="card-back">
                    <img src="../imagenes/cevicheSalv.avif" alt="Ceviche">
                    <div class="card-back-content">
                        <h5>Ceviche Salvadoreño</h5>
                        <div class="highlight-info">
                            <p><strong>Ingredientes:</strong> Pescado blanco, camarones, jugo de limón, cebolla morada,
                                tomate, cilantro, chile, aguacate.</p>
                        </div>
                        <p>Plato refrescante de mariscos marinados en cítricos, con el toque especial de la gastronomía
                            salvadoreña.</p>
                        <p><strong>Servicio:</strong> Se acompaña con tostadas de maíz y aguacate.</p>
                    </div>
                    <div class="card-back-footer">
                        <button class="btn-back">Volver</button>
                    </div>
                </div>
            </div>
            <!-- Aros de Calamar -->
            <div class="menu-card position-relative menu-item" data-category="mariscos">
                <div class="card-inner">
                    <div class="card-front">
                        <img src="../imagenes/arosCalamar.avif" alt="Aros de Calamar">
                        <div class="card-body">
                            <h5 class="card-title">Aros de Calamar</h5>
                            <p class="description">Aros de calamar fresco empanizados y fritos, servidos con salsa
                                tártara y limón.</p>
                            <div class="d-flex justify-content-between align-items-center">
                                <span class="price">$8.50</span>
                            </div>
                            <button class="btn-details mt-2">Ver Detalles</button>
                        </div>
                    </div>
                    <div class="card-back">
                        <img src="../imagenes/arosCalamar.avif" alt="Aros de Calamar">
                        <div class="card-back-content">
                            <h5>Aros de Calamar</h5>
                            <div class="highlight-info">
                                <p><strong>Ingredientes:</strong> Calamar fresco, harina, huevo, pan molido, aceite,
                                    salsa tártara, limón.</p>
                            </div>
                            <p>Aros de calamar crujientes por fuera y tiernos por dentro, perfectos como aperitivo o
                                plato principal.</p>
                            <p><strong>Preparación:</strong> Se fríen rápidamente a alta temperatura para mantener su
                                textura.</p>
                        </div>
                        <div class="card-back-footer">
                            <button class="btn-back">Volver</button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- BEBIDAS -->

            <!-- Horchata -->
            <div class="menu-card position-relative menu-item" data-category="bebidas">
                <div class="card-inner">
                    <div class="card-front">
                        <img src="../imagenes/Horchata.jpeg" alt="Horchata">
                        <div class="card-body">
                            <h5 class="card-title">Horchata</h5>
                            <p class="description">Bebida refrescante a base de morro, arroz, semillas de morro y
                                canela. Endulzada con azúcar.</p>
                            <div class="d-flex justify-content-between align-items-center">
                                <span class="price">$2.50</span>
                            </div>
                            <button class="btn-details mt-2">Ver Detalles</button>
                        </div>
                    </div>
                    <div class="card-back">
                        <img src="../imagenes/Horchata.jpeg" alt="Horchata">
                        <div class="card-back-content">
                            <h5>Horchata Salvadoreña</h5>
                            <div class="highlight-info">
                                <p><strong>Ingredientes:</strong> Semillas de morro, arroz, canela, azúcar, agua.</p>
                            </div>
                            <p>Bebida tradicional refrescante con un sabor único gracias a las semillas de morro, típica
                                de El Salvador.</p>
                            <p><strong>Característica:</strong> Se distingue de otras horchatas por el uso de semillas
                                de morro.</p>
                        </div>
                        <div class="card-back-footer">
                            <button class="btn-back">Volver</button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Café Helado -->
            <div class="menu-card position-relative menu-item" data-category="bebidas">
                <div class="card-inner">
                    <div class="card-front">
                        <img src="../imagenes/cafeHelado.avif" alt="Café Helado">
                        <div class="card-body">
                            <h5 class="card-title">Café Helado</h5>
                            <p class="description">Bebida refrescante a base de café puro, hielo, chocolate y leche.</p>
                            <div class="d-flex justify-content-between align-items-center">
                                <span class="price">$3.50</span>
                            </div>
                            <button class="btn-details mt-2">Ver Detalles</button>
                        </div>
                    </div>
                    <div class="card-back">
                        <img src="../imagenes/cafeHelado.avif" alt="Café Helado">
                        <div class="card-back-content">
                            <h5>Café Helado</h5>
                            <div class="highlight-info">
                                <p><strong>Ingredientes:</strong> Café salvadoreño, hielo, leche, azúcar, sirope de
                                    chocolate.</p>
                            </div>
                            <p>Refrescante combinación de café salvadoreño de alta calidad con hielo y un toque de
                                chocolate.</p>
                            <p><strong>Preparación:</strong> Se utiliza café recién preparado y enfriado para conservar
                                su aroma.</p>
                        </div>
                        <div class="card-back-footer">
                            <button class="btn-back">Volver</button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Café Salvadoreño -->
            <div class="menu-card position-relative menu-item" data-category="bebidas">
                <div class="card-inner">
                    <div class="card-front">
                        <img src="../imagenes/cafeSalv.jpeg" alt="Café Salvadoreño">
                        <div class="card-body">
                            <h5 class="card-title">Café Salvadoreño</h5>
                            <p class="description">Café 100% salvadoreño, recién tostado y molido. Servido caliente.</p>
                            <div class="d-flex justify-content-between align-items-center">
                                <span class="price">$2.00</span>
                            </div>
                            <button class="btn-details mt-2">Ver Detalles</button>
                        </div>
                    </div>
                    <div class="card-back">
                        <img src="../imagenes/cafeSalv.jpeg" alt="Café Salvadoreño">
                        <div class="card-back-content">
                            <h5>Café Salvadoreño</h5>
                            <div class="highlight-info">
                                <p><strong>Ingredientes:</strong> Granos de café salvadoreño, agua.</p>
                            </div>
                            <p>El Salvador es reconocido por producir algunos de los mejores cafés del mundo. Disfruta
                                de su sabor único y aroma intenso.</p>
                            <p><strong>Origen:</strong> Granos cultivados en las montañas de Apaneca-Ilamatepec.</p>
                        </div>
                        <div class="card-back-footer">
                            <button class="btn-back">Volver</button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Atole de Elote -->
            <div class="menu-card position-relative menu-item" data-category="bebidas">
                <div class="card-inner">
                    <div class="card-front">
                        <img src="../imagenes/atolElote.jpeg" alt="Atole de Elote">
                        <div class="card-body">
                            <h5 class="card-title">Atole de Elote</h5>
                            <p class="description">Bebida caliente a base de maíz tierno, leche y canela. Un clásico de
                                la gastronomía salvadoreña.</p>
                            <div class="d-flex justify-content-between align-items-center">
                                <span class="price">$3.00</span>
                            </div>
                            <button class="btn-details mt-2">Ver Detalles</button>
                        </div>
                    </div>
                    <div class="card-back">
                        <img src="../imagenes/atolElote.jpeg" alt="Atole de Elote">
                        <div class="card-back-content">
                            <h5>Atole de Elote</h5>
                            <div class="highlight-info">
                                <p><strong>Ingredientes:</strong> Maíz tierno, leche, azúcar, canela, sal.</p>
                            </div>
                            <p>Bebida caliente y cremosa tradicional, perfecta para las mañanas frescas o como
                                acompañamiento de comidas.</p>
                            <p><strong>Tradición:</strong> Se consume especialmente durante la temporada de elotes
                                tiernos.</p>
                        </div>
                        <div class="card-back-footer">
                            <button class="btn-back">Volver</button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- POSTRES -->

            <!-- Pay de Limón -->
            <div class="menu-card position-relative menu-item" data-category="postres">
                <div class="card-inner">
                    <div class="card-front">
                        <img src="../imagenes/payLimon.avif" alt="Pay de Limón">
                        <div class="card-body">
                            <h5 class="card-title">Pay de Limón</h5>
                            <p class="description">Postre refrescante con base de galleta y relleno cremoso de limón,
                                coronado con merengue.</p>
                            <div class="d-flex justify-content-between align-items-center">
                                <span class="price">$4.00</span>
                            </div>
                            <button class="btn-details mt-2">Ver Detalles</button>
                        </div>
                    </div>
                    <div class="card-back">
                        <img src="../imagenes/payLimon.avif" alt="Pay de Limón">
                        <div class="card-back-content">
                            <h5>Pay de Limón</h5>
                            <div class="highlight-info">
                                <p><strong>Ingredientes:</strong> Galletas, mantequilla, leche condensada, jugo de
                                    limón, huevos, azúcar.</p>
                            </div>
                            <p>Postre clásico con el equilibrio perfecto entre lo dulce y lo ácido, ideal para terminar
                                cualquier comida.</p>
                            <p><strong>Preparación:</strong> El merengue se dora ligeramente para darle textura y sabor.
                            </p>
                        </div>
                        <div class="card-back-footer">
                            <button class="btn-back">Volver</button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Pay de Queso -->
            <div class="menu-card position-relative menu-item" data-category="postres">
                <div class="card-inner">
                    <div class="card-front">
                        <img src="../imagenes/payQueso.avif" alt="Pay de Queso">
                        <div class="card-body">
                            <h5 class="card-title">Pay de Queso</h5>
                            <p class="description">Delicioso pay con base de galleta y suave relleno de queso crema,
                                horneado a la perfección.</p>
                            <div class="d-flex justify-content-between align-items-center">
                                <span class="price">$4.50</span>
                            </div>
                            <button class="btn-details mt-2">Ver Detalles</button>
                        </div>
                    </div>
                    <div class="card-back">
                        <img src="../imagenes/payQueso.avif" alt="Pay de Queso">
                        <div class="card-back-content">
                            <h5>Pay de Queso</h5>
                            <div class="highlight-info">
                                <p><strong>Ingredientes:</strong> Galletas, mantequilla, queso crema, huevos, azúcar,
                                    vainilla, crema agria.</p>
                            </div>
                            <p>Postre clásico con textura cremosa y sabor intenso a queso, perfecto para los amantes de
                                los cheesecakes.</p>
                            <p><strong>Variante:</strong> Disponible con cobertura de frutos rojos o caramelo.</p>
                        </div>
                        <div class="card-back-footer">
                            <button class="btn-back">Volver</button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Tiramisú -->
            <div class="menu-card position-relative menu-item" data-category="postres">
                <div class="card-inner">
                    <div class="card-front">
                        <img src="../imagenes/tiramisu.avif" alt="Tiramisú">
                        <div class="card-body">
                            <h5 class="card-title">Tiramisú</h5>
                            <p class="description">Postre italiano con capas de bizcocho empapado en café y crema de
                                mascarpone, espolvoreado con cacao.</p>
                            <div class="d-flex justify-content-between align-items-center">
                                <span class="price">$5.90</span>
                            </div>
                            <button class="btn-details mt-2">Ver Detalles</button>
                        </div>
                    </div>
                    <div class="card-back">
                        <img src="../imagenes/tiramisu.avif" alt="Tiramisú">
                        <div class="card-back-content">
                            <h5>Tiramisú</h5>
                            <div class="highlight-info">
                                <p><strong>Ingredientes:</strong> Bizcochos de soletilla, café, queso mascarpone,
                                    huevos, azúcar, cacao en polvo.</p>
                            </div>
                            <p>Postre italiano clásico con capas de bizcocho empapado en café y crema de mascarpone, con
                                un toque de cacao.</p>
                            <p><strong>Origen:</strong> Aunque es italiano, se ha popularizado en todo el mundo por su
                                sabor único.</p>
                        </div>
                        <div class="card-back-footer">
                            <button class="btn-back">Volver</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- PLACEHOLDER PARA LA FOOTER -->
    <div id="footer-placeholder"></div>
    
    <script>
                        const contextPath = '<%= request.getContextPath()%>';
        </script>

    <!-- Script para filtros -->
    <script src="<%= request.getContextPath()%>/js/menu.js"></script>
    <script src="<%= request.getContextPath()%>/js/navbar-loader.js"></script>
    <script src="<%= request.getContextPath()%>/js/footer.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
        crossorigin="anonymous"></script>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">

</body>

</html>
