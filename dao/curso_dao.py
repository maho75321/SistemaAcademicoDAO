from conexion import Conexion

class CursoDAO:

    def listar_cursos(self):

        conexion = Conexion()

        resultados = conexion.ejecutar(
            "sp_curso",
            ("LISTAR", None, None, None)
        )

        conexion.cerrar()

        return resultados


    def obtener_curso(self, id_curso):

        conexion = Conexion()

        resultados = conexion.ejecutar(
            "sp_curso",
            ("SELECT", id_curso, None, None)
        )

        conexion.cerrar()

        return resultados