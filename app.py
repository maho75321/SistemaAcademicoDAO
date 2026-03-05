from flask import Flask, request

from vistas.generador_html import GeneradorHTML

from controladores.estudiante_controller import obtener_estudiante
from controladores.curso_controller import obtener_curso
from controladores.matricula_controller import obtener_matricula

from servicios.estudiante_service import EstudianteService
from servicios.curso_service import CursoService
from servicios.matricula_service import MatriculaService
from servicios.escuela_service import EscuelaService

app = Flask(__name__)


@app.route("/")
def inicio():

    generador = GeneradorHTML()

    return generador.menu_principal()


# ESTUDIANTES

@app.route("/estudiantes")
def estudiantes():

    service = EstudianteService()

    datos = service.listar_estudiantes()

    generador = GeneradorHTML()

    return generador.tabla_estudiantes(datos)


@app.route("/buscar_estudiante")
def buscar_estudiante():

    nombre = request.args.get("nombre")

    service = EstudianteService()

    estudiantes = service.listar_estudiantes()

    resultado = []

    for e in estudiantes:

        if nombre.lower() in e["nombres"].lower():

            resultado.append(e)

    generador = GeneradorHTML()

    return generador.tabla_estudiantes(resultado)


@app.route("/estudiante/<int:id>")
def estudiante(id):

    return obtener_estudiante(id)


# CURSOS

@app.route("/cursos")
def cursos():

    service = CursoService()

    datos = service.listar_cursos()

    generador = GeneradorHTML()

    return generador.tabla_cursos(datos)


@app.route("/curso/<int:id>")
def curso(id):

    return obtener_curso(id)


# ESCUELAS

@app.route("/escuelas")
def escuelas():

    service = EscuelaService()

    datos = service.listar_escuelas()

    generador = GeneradorHTML()

    return generador.tabla_escuelas(datos)


# MATRICULAS

@app.route("/matriculas")
def matriculas():

    service = MatriculaService()

    datos = service.listar_matriculas()

    generador = GeneradorHTML()

    return generador.tabla_matriculas(datos)


@app.route("/matricula/<int:id>")
def matricula(id):

    return obtener_matricula(id)


if __name__ == "__main__":
    app.run(debug=True)