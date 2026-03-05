from flask import jsonify
from servicios.estudiante_service import EstudianteService

service = EstudianteService()

def obtener_estudiante(id_estudiante):

    estudiante = service.obtener_estudiante(id_estudiante)

    if estudiante:
        return jsonify({
            "id": estudiante[0],
            "nombre": estudiante[1]
        })
    else:
        return jsonify({"mensaje": "Estudiante no encontrado"})