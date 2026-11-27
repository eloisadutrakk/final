
<!doctype html>
<html lang="pt-br">
    <head>
        <title>Postagens e Notícias</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <script src="assets/js/jquery-3.7.1.min.js" type="text/javascript"></script>
        <script src="assets/js/bootstrap.bundle.min.js" type="text/javascript"></script>

        <link href="assets/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
        <link rel="stylesheet" href="assets/css/estilos.css"/>
        <link rel="shortcut icon" href="assets/img/cursos.png" type="image/x-icon">
    </head>

    <body>

        <header>
            <div class="container">

                <nav class="navbar navbar-expand-lg bg-success-subtle">

                    <div class="container-fluid">

                        <!-- LOGO -->
                        <a class="navbar-brand" href="index">
                            <img src="assets/img/cursos.png"
                                 alt="Logo"
                                 width="80"
                                 height="55">
                        </a>

                        <!-- BOTÃO MOBILE -->
                        <button class="navbar-toggler"
                                type="button"
                                data-bs-toggle="collapse"
                                data-bs-target="#navbarNavDropdown"
                                aria-controls="navbarNavDropdown"
                                aria-expanded="false"
                                aria-label="Abrir menu">

                            <span class="navbar-toggler-icon"></span>

                        </button>

                        <div class="collapse navbar-collapse" id="navbarNavDropdown">

                            <ul class="navbar-nav">

                                <% 
                                    String paginaAtual = request.getRequestURI();
                                %>

                                <% if (session.getAttribute("usuarioLogado") == null) { %>

                                    <!-- INÍCIO -->
                                    <li class="nav-item">
                                        <a class="nav-link <%= paginaAtual.endsWith("/index") ? "active" : "" %>"
                                           href="index">
                                            Início
                                        </a>
                                    </li>

                                    <!-- HOME -->
                                    <li class="nav-item">
                                        <a class="nav-link <%= paginaAtual.endsWith("/home") ? "active" : "" %>"
                                           href="home">
                                            Home
                                        </a>
                                    </li>

                                    <!-- CONTATOS -->
                                    <li class="nav-item">
                                        <a class="nav-link <%= paginaAtual.endsWith("/contatos") ? "active" : "" %>"
                                           href="contatos">
                                            Contatos
                                        </a>
                                    </li>

                                <% } %>

                                <!-- NOTÍCIAS -->
                                <li class="nav-item">
                                    <a class="nav-link <%= paginaAtual.endsWith("/postagens") ? "active" : "" %>"
                                       href="postagens">
                                        Notícias e artigos
                                    </a>
                                </li>

                                <!-- OPÇÕES -->
                                <li class="nav-item dropdown">

                                    <a class="nav-link dropdown-toggle"
                                       href="#"
                                       role="button"
                                       data-bs-toggle="dropdown"
                                       aria-expanded="false">

                                        Opções

                                    </a>

                                    <ul class="dropdown-menu">

                                        <% if (session.getAttribute("usuarioLogado") != null) { %>

                                            <li>
                                                <a class="dropdown-item" href="cadastroProjeto">
                                                    Inserir Projetos
                                                </a>
                                            </li>

                                            <li>
                                                <a class="dropdown-item" href="listaProjeto">
                                                    Listar Projetos
                                                </a>
                                            </li>

                                            <li><hr class="dropdown-divider"></li>

                                        <% } %>

                                        <% if (session.getAttribute("usuarioLogado") != null) { %>

                                            <li>
                                                <a class="dropdown-item" href="minhasPostagens">
                                                    Minhas postagens
                                                </a>
                                            </li>

                                            <li>
                                                <a class="dropdown-item" href="logout">
                                                    Sair
                                                </a>
                                            </li>

                                        <% } else { %>

                                            <li>
                                                <a class="dropdown-item" href="login">
                                                    Iniciar Sessão
                                                </a>
                                            </li>

                                        <% } %>

         </ul>
 		</li>
         </ul>

      </div>

     </div>

    </nav>
   </div>
   
<script>
document.addEventListener("DOMContentLoaded", function () {

    const paginaAtual = window.location.pathname
        .replace(/\/+$/, "")
        .split("/")
        .pop();

    const links = document.querySelectorAll(
        ".navbar-nav .nav-link:not(.dropdown-toggle)"
    );

    links.forEach(function (link) {

        const destino = new URL(link.href).pathname
            .replace(/\/+$/, "")
            .split("/")
            .pop();

        link.classList.remove("active");
        link.removeAttribute("aria-current");

        if (destino === paginaAtual) {
            link.classList.add("active");
            link.setAttribute("aria-current", "page");
        }

    });

});
</script>
   
 </header>
