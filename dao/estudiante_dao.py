from conexion import Conexion

class EstudianteDAO:

    def listar_estudiantes(self):

        conexion = Conexion()

        resultados = conexion.ejecutar(
            "sp_estudiante",
            ("LISTAR", None, None, None, None, None)
        )

        conexion.cerrar()

        return resultados


    def obtener_estudiante(self, id_estudiante):

        conexion = Conexion()

        resultados = conexion.ejecutar(
            "sp_estudiante",
            ("SELECT", id_estudiante, None, None, None, None)
        )

        conexion.cerrar()

        return resultados