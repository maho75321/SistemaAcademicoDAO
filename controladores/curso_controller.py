from servicios.curso_service import CursoService
from vistas.generador_html import GeneradorHTML


def obtener_curso(id):

    servicio = CursoService()

    datos = servicio.obtener_curso(id)

    generador = GeneradorHTML()

    if datos:
        return generador.generar_curso_html(datos)
    else:
        return {"mensaje": "Curso no encontrado"}