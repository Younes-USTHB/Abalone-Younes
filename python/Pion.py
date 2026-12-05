class Pion:

    def __init__(self, x=0, y=0, id=0, player=0):
        self.x = x
        self.y = y
        self.id = id
        self.player = player

    # Java : equals(Object o) et equals(int x, int y) -> une seule methode en Python
    def equals(self, o, y=None):
        if y is None:
            j = o
            if self.x == j.x and self.y == j.y:
                return True
            return False
        x = o
        if self.x == x and self.y == y:
            return True
        return False

    # utilise par "in" (equivalent de ArrayList.contains)
    def __eq__(self, o):
        return self.equals(o)

    def toString(self):
        return "Pion id= " + str(self.id) + " x=" + str(self.x) + " y=" + str(self.y) + " player" + str(self.player)

    def __str__(self):
        return self.toString()
