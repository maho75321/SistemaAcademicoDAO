from dao.curso_dao import CursoDAO


class CursoService:

    def __init__(self):
        self.dao = CursoDAO()


    def obtener_curso(self, id_curso):

        return self.dao.obtener_curso(id_curso)


    def listar_cursos(self):

        return self.dao.listar_cursos()