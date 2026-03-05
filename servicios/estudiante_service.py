from dao.estudiante_dao import EstudianteDAO


class EstudianteService:

    def __init__(self):
        self.dao = EstudianteDAO()

    def obtener_estudiante(self, id_estudiante):

        return self.dao.obtener_estudiante(id_estudiante)

    def listar_estudiantes(self):

        return self.dao.listar_estudiantes()