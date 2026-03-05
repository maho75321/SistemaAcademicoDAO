from conexion import Conexion

class EscuelaDAO:

    def listar_escuelas(self):

        conexion = Conexion()

        resultados = conexion.ejecutar(
            "sp_escuela",
            ("LISTAR", None, None)
        )

        conexion.cerrar()

        return resultados