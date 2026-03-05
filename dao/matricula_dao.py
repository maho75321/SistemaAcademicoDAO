from conexion import Conexion

class MatriculaDAO:

    def listar_matriculas(self):

        conexion = Conexion()

        resultados = conexion.ejecutar(
            "sp_matricula",
            ("LISTAR", None, None, None)
        )

        conexion.cerrar()

        return resultados


    def obtener_matricula(self, id_matricula):

        conexion = Conexion()

        resultados = conexion.ejecutar(
            "sp_matricula",
            ("SELECT", id_matricula, None, None)
        )

        conexion.cerrar()

        return resultados