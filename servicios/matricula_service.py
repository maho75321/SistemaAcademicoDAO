from dao.matricula_dao import MatriculaDAO


class MatriculaService:

    def __init__(self):
        self.dao = MatriculaDAO()


    def obtener_matricula(self, id_matricula):

        return self.dao.obtener_matricula(id_matricula)


    def listar_matriculas(self):

        return self.dao.listar_matriculas()