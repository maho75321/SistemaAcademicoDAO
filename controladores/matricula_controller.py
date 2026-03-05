from servicios.matricula_service import MatriculaService
from vistas.generador_html import GeneradorHTML


def obtener_matricula(id):

    servicio = MatriculaService()

    datos = servicio.obtener_matricula(id)

    generador = GeneradorHTML()

    if datos:
        return generador.generar_matricula_html(datos)
    else:
        return {"mensaje": "Matricula no encontrada"}