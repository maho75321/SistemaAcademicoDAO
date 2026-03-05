class GeneradorHTML:

    def estilo(self):

        return """
        <style>

        body{
            font-family: Arial;
            background:#f4f6f9;
            margin:40px;
        }

        h1{
            color:#2c3e50;
        }

        table{
            border-collapse:collapse;
            width:80%;
            background:white;
        }

        th,td{
            padding:10px;
            border:1px solid #ddd;
            text-align:left;
        }

        th{
            background:#3498db;
            color:white;
        }

        tr:nth-child(even){
            background:#f2f2f2;
        }

        input{
            padding:6px;
            margin:5px;
        }

        button{
            padding:6px 12px;
            background:#3498db;
            color:white;
            border:none;
            cursor:pointer;
        }

        a{
            text-decoration:none;
            color:#3498db;
        }

        .menu a{
            display:block;
            margin:8px 0;
            font-size:18px;
        }

        </style>
        """


# MENU PRINCIPAL

    def menu_principal(self):

        html = f"""
        <html>
        <head>

        <title>Sistema Académico</title>

        {self.estilo()}

        </head>

        <body>

        <h1>Sistema Académico</h1>

        <div class="menu">

        <a href="/estudiantes">Ver Estudiantes</a>

        <a href="/cursos">Ver Cursos</a>

        <a href="/escuelas">Ver Escuelas</a>

        <a href="/matriculas">Ver Matrículas</a>

        </div>

        </body>
        </html>
        """

        return html


# TABLA ESTUDIANTES

    def tabla_estudiantes(self, datos):

        html = f"""
        <html>
        <head>
        <title>Estudiantes</title>
        {self.estilo()}
        </head>

        <body>

        <h1>Lista de Estudiantes</h1>

        <form action="/buscar_estudiante">

        <input type="text" name="nombre" placeholder="Buscar estudiante">

        <button type="submit">Buscar</button>

        </form>

        <br>

        <table>

        <tr>
        <th>ID</th>
        <th>Nombres</th>
        <th>Apellidos</th>
        <th>Correo</th>
        <th>Escuela</th>
        </tr>
        """

        for e in datos:

            html += f"""

            <tr>

            <td>{e['id_estudiante']}</td>

            <td>{e['nombres']}</td>

            <td>{e['apellidos']}</td>

            <td>{e['correo']}</td>

            <td>{e['id_escuela']}</td>

            </tr>

            """

        html += """

        </table>

        <br>

        <a href="/">Volver al menú</a>

        </body>
        </html>

        """

        return html


# TABLA CURSOS

    def tabla_cursos(self, datos):

        html = f"""
        <html>
        <head>
        <title>Cursos</title>
        {self.estilo()}
        </head>

        <body>

        <h1>Lista de Cursos</h1>

        <table>

        <tr>
        <th>ID</th>
        <th>Nombre</th>
        <th>Créditos</th>
        </tr>
        """

        for c in datos:

            html += f"""

            <tr>

            <td>{c['id_curso']}</td>

            <td>{c['nombre']}</td>

            <td>{c['creditos']}</td>

            </tr>

            """

        html += """

        </table>

        <br>

        <a href="/">Volver al menú</a>

        </body>
        </html>

        """

        return html


# TABLA ESCUELAS

    def tabla_escuelas(self, datos):

        html = f"""
        <html>
        <head>
        <title>Escuelas</title>
        {self.estilo()}
        </head>

        <body>

        <h1>Escuelas Profesionales</h1>

        <table>

        <tr>
        <th>ID</th>
        <th>Nombre</th>
        </tr>
        """

        for e in datos:

            html += f"""

            <tr>

            <td>{e['id_escuela']}</td>

            <td>{e['nombre']}</td>

            </tr>

            """

        html += """

        </table>

        <br>

        <a href="/">Volver al menú</a>

        </body>
        </html>

        """

        return html


# TABLA MATRICULAS

    def tabla_matriculas(self, datos):

        html = f"""
        <html>
        <head>
        <title>Matriculas</title>
        {self.estilo()}
        </head>

        <body>

        <h1>Matrículas</h1>

        <table>

        <tr>
        <th>ID</th>
        <th>Estudiante</th>
        <th>Curso</th>
        <th>Ciclo</th>
        </tr>
        """

        for m in datos:

            html += f"""

            <tr>

            <td>{m['id_matricula']}</td>

            <td>{m['id_estudiante']}</td>

            <td>{m['id_curso']}</td>

            <td>{m['ciclo']}</td>

            </tr>

            """

        html += """

        </table>

        <br>

        <a href="/">Volver al menú</a>

        </body>
        </html>

        """

        return html