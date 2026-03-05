from dao.escuela_dao import EscuelaDAO


class EscuelaService:

    def __init__(self):
        self.dao = EscuelaDAO()


    def listar_escuelas(self):

        return self.dao.listar_escuelas()