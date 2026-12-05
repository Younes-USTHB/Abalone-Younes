# Traduction fidele de Abalone.pde (Processing, 18 janvier 2019) en Python + Pygame.
# La logique, les noms et les bugs d'origine sont conserves tels quels.

import pygame
from Pion import Pion

table = [
    [3,3,3,3,0,3,0,3,0,3,0,3,0,3,3,3,3],
    [3,3,3,0,3,0,3,0,3,0,3,0,3,0,3,3,3],
    [3,3,0,3,0,3,0,3,0,3,0,3,0,3,0,3,3],
    [3,0,3,0,3,0,3,0,3,0,3,0,3,0,3,0,3],
    [0,3,0,3,0,3,0,3,0,3,0,3,0,3,0,3,0],
    [3,0,3,0,3,0,3,0,3,0,3,0,3,0,3,0,3],
    [3,3,0,3,0,3,0,3,0,3,0,3,0,3,0,3,3],
    [3,3,3,0,3,0,3,0,3,0,3,0,3,0,3,3,3],
    [3,3,3,3,0,3,0,3,0,3,0,3,0,3,3,3,3]]

map = [
    [3,3,3,3,1,3,1,3,1,3,1,3,1,3,3,3,3],
    [3,3,3,1,3,1,3,1,3,1,3,1,3,1,3,3,3],
    [3,3,0,3,0,3,1,3,1,3,1,3,0,3,0,3,3],
    [3,0,3,0,3,0,3,0,3,0,3,0,3,0,3,0,3],
    [0,3,0,3,0,3,0,3,0,3,0,3,0,3,0,3,0],
    [3,0,3,0,3,0,3,0,3,0,3,0,3,0,3,0,3],
    [3,3,0,3,0,3,2,3,2,3,2,3,0,3,0,3,3],
    [3,3,3,2,3,2,3,2,3,2,3,2,3,2,3,3,3],
    [3,3,3,3,2,3,2,3,2,3,2,3,2,3,3,3,3]]

w, h = 0, 0
r = 48
tour = 1
score_player_1 = 0
score_player_2 = 0

j1_pion = []
j2_pion = []
pions = []
selected = []
selected_temp = []
selected_par_ordre = []
selected_autre = []


# ---------------------------------------------------------------------------
# Mini-equivalent de Processing (fill, stroke, rect, ellipse, text...)
# pour garder le code de dessin identique a l'original.
# ---------------------------------------------------------------------------
LEFT, RIGHT, CENTER = 37, 39, 3
width, height = 0, 0
screen = None
mouseX, mouseY, mouseButton = 0, 0, LEFT
key = ''
_fill = (255, 255, 255)
_stroke = (0, 0, 0)
_text_size = 12
_fonts = {}


def _couleur(a, b=None, c=None):
    if b is None:
        return (a, a, a)
    return (a, b, c)


def size(wd, ht):
    global width, height, screen
    width, height = wd, ht
    screen = pygame.display.set_mode((wd, ht))
    pygame.display.set_caption("Abalone")


def fill(a, b=None, c=None):
    global _fill
    _fill = _couleur(a, b, c)


def stroke(a, b=None, c=None):
    global _stroke
    _stroke = _couleur(a, b, c)


def noStroke():
    global _stroke
    _stroke = None


def rect(x, y, wd, ht):
    pygame.draw.rect(screen, _fill, (x, y, wd, ht))
    if _stroke is not None:
        pygame.draw.rect(screen, _stroke, (x, y, wd + 1, ht + 1), 1)


def ellipse(cx, cy, wd, ht):
    box = (cx - wd // 2, cy - ht // 2, wd, ht)
    pygame.draw.ellipse(screen, _fill, box)
    if _stroke is not None:
        pygame.draw.ellipse(screen, _stroke, box, 1)


def textSize(s):
    global _text_size
    _text_size = s


def text(s, x, y):
    if _text_size not in _fonts:
        _fonts[_text_size] = pygame.font.SysFont("lucidasans,dejavusans,arial", _text_size)
    font = _fonts[_text_size]
    # Processing place le texte sur la ligne de base, Pygame par le coin haut-gauche
    screen.blit(font.render(s, True, _fill), (x, y - font.get_ascent()))


def println(s):
    print(s)


# ---------------------------------------------------------------------------
# Code du jeu
# ---------------------------------------------------------------------------

def init_pions():
    p1 = 0
    p2 = 0
    for i in range(9):
        for j in range(17):

            if map[i][j] == 1:
                j1_pion.append(Pion(i, j, p1, 1))
                pions.insert(p1, Pion(i, j, p1, 1))
                p1 += 1
            if map[i][j] == 2:
                j2_pion.append(Pion(i, j, p2, 2))
                pions.insert(14 + p2, Pion(i, j, p2, 2))
                p2 += 1


def distance_OK(i, j, x, y):

    if ((i == x) and ((j - 2) == y)
            or (i == x) and ((j + 2) == y)
            or ((i - 1) == x) and ((j - 1) == y)
            or ((i - 1) == x) and ((j + 1) == y)
            or ((i + 1) == x) and ((j - 1) == y)
            or ((i + 1) == x) and ((j + 1) == y)):
        return True

    else:
        return False


def fleche_distance_OK(i, j, x, y):

    if (((i - 1) == x) and ((j - 1) == y)
            or ((i - 1) == x) and ((j + 1) == y)
            or ((i + 1) == x) and ((j - 1) == y)
            or ((i + 1) == x) and ((j + 1) == y)):
        return True

    else:
        return False


def divide():
    for i in range(w):
        for j in range(h):
            if i % r == 0 and j % r == 0:
                if table[j // r][i // r] == 0 or table[j // r][i // r] == 1 or table[j // r][i // r] == 2:
                    fill(220); stroke(0)
                else:
                    fill(200); noStroke()

                rect(i, j, r, r)

    for i in range(17):
        for j in range(9):
            if map[j][i] == 1:
                fill(0, 0, 0)
                ellipse(i * r + r // 2, j * r + r // 2, r, r)

            if map[j][i] == 2:
                fill(255, 255, 255)
                ellipse(i * r + r // 2, j * r + r // 2, r, r)

    for i in range(len(selected)):
        fill(0, 255, 0)
        ellipse(selected[i].y * r + r // 2, selected[i].x * r + r // 2, r, r)


def select(x, y):

    p = None
    for i in range(len(pions)):
        if pions[i].equals(x, y):
            p = Pion(x, y, pions[i].id, pions[i].player)

    if (p is not None) and (p not in selected):

        selected.append(p)
        println(p.toString())


def deselect_all():
    selected.clear()
    selected_temp.clear()


def deplacement_Autorise(selected, x, y):

    selected_temp.clear()
    arrayList_cpy(selected_temp, selected)
    println("selected_temp : ___")
    for i in range(len(selected_temp)):
        println(selected_temp[i].toString())

    if len(selected) == 1:
        if distance_OK(selected[0].x, selected[0].y, x, y) and map[x][y] == 0:
            mise_a_jour_pions(selected, x, y, 0, 0)
            return True
        else:
            return False

    if len(selected) == 2:
        trier_selected(selected)
        x0 = selected[0].x
        x1 = selected[1].x
        y0 = selected[0].y
        y1 = selected[1].y
        if aligner(selected) == "H_2":
            if x0 == x and x1 == x:
                if (y0 - y) == 2:  # deplacement a gauche
                    mise_a_jour_pions(selected, x, y, 0, tour)
                    mise_a_jour_pions(selected, x0, y0, 1, 0)
                    return True
                if (y1 - y) == -2:  # deplacement a droite
                    mise_a_jour_pions(selected, x, y, 1, tour)
                    mise_a_jour_pions(selected, x1, y1, 0, 0)
                    return True

        if aligner(selected) == "DG_2":
            if (x0 - x == 1) and (y0 - y == 1):  # deplacement a gauche
                mise_a_jour_pions(selected, x, y, 0, tour)
                mise_a_jour_pions(selected, x0, y0, 1, 0)
                return True
            if (x1 - x == -1) and (y1 - y == -1):  # deplacement a droite
                mise_a_jour_pions(selected, x, y, 1, tour)
                mise_a_jour_pions(selected, x1, y1, 0, 0)
                return True

        if aligner(selected) == "DD_2":
            if (x0 - x == -1) and (y0 - y == 1):  # deplacement a gauche
                mise_a_jour_pions(selected, x, y, 0, tour)
                mise_a_jour_pions(selected, x0, y0, 1, 0)
                return True
            if (x1 - x == 1) and (y1 - y == -1):  # deplacement a droite
                mise_a_jour_pions(selected, x, y, 1, tour)
                mise_a_jour_pions(selected, x1, y1, 0, 0)
                return True

        # deplacement en fleches
        selected.clear()
        arrayList_cpy(selected, selected_par_ordre)
        x0 = selected[0].x
        x1 = selected[1].x
        y0 = selected[0].y
        y1 = selected[1].y
        diff_x = x - x1
        diff_y = y - y1
        if ((fleche_distance_OK(x1, y1, x, y) and map[x][y] == 0)
                and (fleche_distance_OK(x0, y0, x0 + diff_x, y0 + diff_y) and map[x0 + diff_x][y0 + diff_y] == 0)):

            println("fleche_2 ok")
            mise_a_jour_pions(selected, x, y, 1, 0)
            mise_a_jour_pions(selected, x0 + diff_x, y0 + diff_y, 0, 0)

            return True

    if len(selected) == 3:

        trier_selected(selected)
        x0 = selected[0].x
        x1 = selected[1].x
        x2 = selected[2].x
        y0 = selected[0].y
        y1 = selected[1].y
        y2 = selected[2].y
        if aligner(selected) == "H_3":
            if x0 == x and x1 == x and x2 == x:
                if (y0 - y) == 2:  # deplacement a gauche
                    mise_a_jour_pions(selected, x, y, 0, tour)
                    mise_a_jour_pions(selected, x0, y0, 1, tour)
                    mise_a_jour_pions(selected, x1, y1, 2, 0)
                    return True
                if (y2 - y) == -2:  # deplacement a droite
                    mise_a_jour_pions(selected, x, y, 2, tour)
                    mise_a_jour_pions(selected, x2, y2, 1, 0)
                    mise_a_jour_pions(selected, x1, y1, 0, 0)
                    return True

        if aligner(selected) == "DG_3":
            if (x0 - x == 1) and (y0 - y == 1):  # deplacement a gauche
                mise_a_jour_pions(selected, x, y, 0, tour)
                mise_a_jour_pions(selected, x0, y0, 1, tour)
                mise_a_jour_pions(selected, x1, y1, 2, 0)
                return True
            if (x2 - x == -1) and (y2 - y == -1):  # deplacement a droite
                mise_a_jour_pions(selected, x, y, 2, tour)
                mise_a_jour_pions(selected, x2, y2, 1, 0)
                mise_a_jour_pions(selected, x1, y1, 0, 0)
                return True

        if aligner(selected) == "DD_3":
            if (x0 - x == -1) and (y0 - y == 1):  # deplacement a gauche
                mise_a_jour_pions(selected, x, y, 0, tour)
                mise_a_jour_pions(selected, x0, y0, 1, tour)
                mise_a_jour_pions(selected, x1, y1, 2, 0)
                return True
            if (x2 - x == 1) and (y2 - y == -1):  # deplacement a droite
                mise_a_jour_pions(selected, x, y, 2, tour)
                mise_a_jour_pions(selected, x2, y2, 1, 0)
                mise_a_jour_pions(selected, x1, y1, 0, 0)
                return True

        # deplacement en fleches
        selected.clear()
        arrayList_cpy(selected, selected_par_ordre)
        x0 = selected[0].x
        x1 = selected[1].x
        x2 = selected[2].x
        y0 = selected[0].y
        y1 = selected[1].y
        y2 = selected[2].y
        diff_x = x - x2
        diff_y = y - y2
        if ((fleche_distance_OK(x2, y2, x, y) and map[x][y] == 0)
                and (fleche_distance_OK(x1, y1, x1 + diff_x, y1 + diff_y) and map[x1 + diff_x][y1 + diff_y] == 0)
                and (fleche_distance_OK(x0, y0, x0 + diff_x, y0 + diff_y) and map[x0 + diff_x][y0 + diff_y] == 0)):

            println("fleche_3 ok")
            mise_a_jour_pions(selected, x, y, 2, 0)
            mise_a_jour_pions(selected, x1 + diff_x, y1 + diff_y, 1, 0)
            mise_a_jour_pions(selected, x0 + diff_x, y0 + diff_y, 0, 0)

            return True

    println("non autorisé !!!")

    return False


def poussee_Autorisee(x, y):

    if len(selected) == 2:
        trier_selected(selected)
        x0 = selected[0].x
        x1 = selected[1].x
        y0 = selected[0].y
        y1 = selected[1].y
        if aligner(selected) == "H_2":

            if x0 == x and x1 == x:

                if (y0 - y == 2) and (map[x][y] == autre_tour()):  # pousser a gauche

                    selected_autre.clear()
                    selected_autre.append(Pion(x, y, trouver_id_dans_pions(x, y), autre_tour()))

                    if y >= 2:  # pour eviter index de map < 0

                        if map[x][y - 2] == 0:

                            deplacement_Autorise(selected_autre, x, y - 2)  # pousser le pion adverse
                            deplacement_Autorise(selected, x, y)
                            return True

                        if map[x][y - 2] == 3:  # sortir le pion adverse

                            mise_a_jour_pions(selected_autre, -1, -1, 0, 0)  # faire sortir le pion adverse
                            score_plus(tour)
                            deplacement_Autorise(selected, x, y)
                            return True

                    else:  # pion adverse est a la limite gauche de la map

                        mise_a_jour_pions(selected_autre, -1, -1, 0, 0)  # faire sortir le pion adverse
                        score_plus(tour)
                        deplacement_Autorise(selected, x, y)
                        return True

                if (y1 - y) == -2:  # pousser a droite

                    selected_autre.clear()
                    selected_autre.append(Pion(x, y, trouver_id_dans_pions(x, y), autre_tour()))

                    if y <= 14:  # pour eviter index de map > 16

                        if map[x][y + 2] == 0:

                            deplacement_Autorise(selected_autre, x, y + 2)  # pousser le pion adverse
                            deplacement_Autorise(selected, x, y)
                            return True

                        if map[x][y + 2] == 3:  # sortir le pion adverse

                            mise_a_jour_pions(selected_autre, -1, -1, 0, 0)  # faire sortir le pion adverse
                            score_plus(tour)
                            deplacement_Autorise(selected, x, y)
                            return True

                    else:  # pion adverse est a la limite droite de la map

                        mise_a_jour_pions(selected_autre, -1, -1, 0, 0)  # faire sortir le pion adverse
                        score_plus(tour)
                        deplacement_Autorise(selected, x, y)
                        return True

        if aligner(selected) == "DG_2":

            if (x0 - x == 1) and (y0 - y == 1) and (map[x][y] == autre_tour()):  # pousser a gauche

                selected_autre.clear()
                selected_autre.append(Pion(x, y, trouver_id_dans_pions(x, y), autre_tour()))

                if (x >= 1) and (y >= 1):  # pour eviter index de map < 0

                    if map[x - 1][y - 1] == 0:

                        deplacement_Autorise(selected_autre, x - 1, y - 1)  # pousser le pion adverse
                        deplacement_Autorise(selected, x, y)
                        return True

                    if map[x - 1][y - 1] == 3:  # sortir le pion adverse

                        mise_a_jour_pions(selected_autre, -1, -1, 0, 0)  # faire sortir le pion adverse
                        score_plus(tour)
                        deplacement_Autorise(selected, x, y)
                        return True

                else:  # pion adverse est a la limite haute de la map ou bien map[4][0]

                    mise_a_jour_pions(selected_autre, -1, -1, 0, 0)  # faire sortir le pion adverse
                    score_plus(tour)
                    deplacement_Autorise(selected, x, y)
                    return True

            if (x1 - x == -1) and (y1 - y == -1):  # pousser a droite

                selected_autre.clear()
                selected_autre.append(Pion(x, y, trouver_id_dans_pions(x, y), autre_tour()))

                if (x <= 7) and (y <= 15):  # pour eviter index de map > 16 ou > 8

                    if map[x + 1][y + 1] == 0:

                        deplacement_Autorise(selected_autre, x + 1, y + 1)  # pousser le pion adverse
                        deplacement_Autorise(selected, x, y)
                        return True

                    if map[x + 1][y + 1] == 3:  # sortir le pion adverse

                        mise_a_jour_pions(selected_autre, -1, -1, 0, 0)  # faire sortir le pion adverse
                        score_plus(tour)
                        deplacement_Autorise(selected, x, y)
                        return True

                else:  # pion adverse est a la limite basse de la map ou bien map[4][16]

                    mise_a_jour_pions(selected_autre, -1, -1, 0, 0)  # faire sortir le pion adverse
                    score_plus(tour)
                    deplacement_Autorise(selected, x, y)
                    return True

        if aligner(selected) == "DD_2":

            if (x0 - x == -1) and (y0 - y == 1) and (map[x][y] == autre_tour()):  # pousser a gauche

                selected_autre.clear()
                selected_autre.append(Pion(x, y, trouver_id_dans_pions(x, y), autre_tour()))

                if (x <= 7) and (y >= 1):  # pour eviter index de map > 8 ou < 0

                    if map[x + 1][y - 1] == 0:

                        deplacement_Autorise(selected_autre, x + 1, y - 1)  # pousser le pion adverse
                        deplacement_Autorise(selected, x, y)
                        return True

                    if map[x + 1][y - 1] == 3:  # sortir le pion adverse

                        mise_a_jour_pions(selected_autre, -1, -1, 0, 0)  # faire sortir le pion adverse
                        score_plus(tour)
                        deplacement_Autorise(selected, x, y)
                        return True

                else:  # pion adverse est a la limite haute de la map ou bien map[4][0]

                    mise_a_jour_pions(selected_autre, -1, -1, 0, 0)  # faire sortir le pion adverse
                    score_plus(tour)
                    deplacement_Autorise(selected, x, y)
                    return True

            if (x1 - x == 1) and (y1 - y == -1):  # pousser a droite

                selected_autre.clear()
                selected_autre.append(Pion(x, y, trouver_id_dans_pions(x, y), autre_tour()))

                if (x >= 1) and (y <= 15):  # pour eviter index de map > 16 ou > 8

                    if map[x - 1][y + 1] == 0:

                        deplacement_Autorise(selected_autre, x - 1, y + 1)  # pousser le pion adverse
                        deplacement_Autorise(selected, x, y)
                        return True

                    if map[x - 1][y + 1] == 3:  # sortir le pion adverse

                        mise_a_jour_pions(selected_autre, -1, -1, 0, 0)  # faire sortir le pion adverse
                        score_plus(tour)
                        deplacement_Autorise(selected, x, y)
                        return True

                else:  # pion adverse est a la limite basse de la map ou bien map[4][16]

                    mise_a_jour_pions(selected_autre, -1, -1, 0, 0)  # faire sortir le pion adverse
                    score_plus(tour)
                    deplacement_Autorise(selected, x, y)
                    return True

    if len(selected) == 3:
        trier_selected(selected)
        x0 = selected[0].x
        x1 = selected[1].x
        x2 = selected[2].x
        y0 = selected[0].y
        y1 = selected[1].y
        y2 = selected[2].y
        if aligner(selected) == "H_3":

            if x0 == x and x1 == x and x2 == x:

                if (y0 - y == 2) and (map[x][y] == autre_tour()):  # pousser a gauche

                    selected_autre.clear()
                    selected_autre.append(Pion(x, y, trouver_id_dans_pions(x, y), autre_tour()))

                    if y >= 2:  # pour eviter index de map < 0

                        if map[x][y - 2] == 0:

                            deplacement_Autorise(selected_autre, x, y - 2)  # pousser le pion adverse
                            deplacement_Autorise(selected, x, y)
                            return True

                        if map[x][y - 2] == 3:  # sortir le pion adverse

                            mise_a_jour_pions(selected_autre, -1, -1, 0, 0)  # faire sortir le pion adverse
                            score_plus(tour)
                            deplacement_Autorise(selected, x, y)
                            return True

                        ###########################################################################
                        if map[x][y - 2] == autre_tour():  ################  cas de 3 VS 2  ################

                            selected_autre.append(Pion(x, y - 2, trouver_id_dans_pions(x, y - 2), autre_tour()))

                            if y >= 4:  # pour eviter index de map < 0

                                if map[x][y - 4] == 0:
                                    println("if( map[x][y - 4]== 0 ")
                                    trier_selected(selected_autre)
                                    afficher_arrayList(selected_autre)
                                    deplacement_Autorise(selected_autre, x, y - 4)  # pousser les pions adverses
                                    deplacement_Autorise(selected, x, y)
                                    return True

                                if map[x][y - 4] == 3:  # sortir le pion adverse

                                    mise_a_jour_pions(selected_autre, -1, -1, 1, 0)  # faire sortir le 2eme pion adverse
                                    score_plus(tour)
                                    mise_a_jour_pions(selected_autre, x, y - 2, 0, 0)  # pousser le 1er pion adverse
                                    deplacement_Autorise(selected, x, y)
                                    return True

                            else:  # pion adverse est a la limite gauche de la map

                                mise_a_jour_pions(selected_autre, -1, -1, 1, 0)  # faire sortir le 2eme pion adverse
                                score_plus(tour)
                                mise_a_jour_pions(selected_autre, x, y - 2, 0, 0)  # pousser le 1er pion adverse
                                deplacement_Autorise(selected, x, y)
                                return True

                        ########################### fin du cas 3 vs 2 ##############################

                    else:  # pion adverse est a la limite gauche de la map  ######## 3 vs 1 continue

                        mise_a_jour_pions(selected_autre, -1, -1, 0, 0)  # faire sortir le pion adverse
                        score_plus(tour)
                        deplacement_Autorise(selected, x, y)
                        return True

                if (y2 - y) == -2:  # pousser a droite

                    selected_autre.clear()
                    selected_autre.append(Pion(x, y, trouver_id_dans_pions(x, y), autre_tour()))

                    if y <= 14:  # pour eviter index de map > 16

                        if map[x][y + 2] == 0:

                            deplacement_Autorise(selected_autre, x, y + 2)  # pousser le pion adverse
                            deplacement_Autorise(selected, x, y)
                            return True

                        if map[x][y + 2] == 3:  # sortir le pion adverse

                            mise_a_jour_pions(selected_autre, -1, -1, 0, 0)  # faire sortir le pion adverse
                            score_plus(tour)
                            deplacement_Autorise(selected, x, y)
                            return True

                        ###########################################################################
                        if map[x][y + 2] == autre_tour():  ################  cas de 3 VS 2  ################

                            selected_autre.append(Pion(x, y + 2, trouver_id_dans_pions(x, y + 2), autre_tour()))

                            if y <= 12:  # pour eviter index de map < 0

                                if map[x][y + 4] == 0:

                                    trier_selected(selected_autre)
                                    deplacement_Autorise(selected_autre, x, y + 4)  # pousser les pions adverses
                                    deplacement_Autorise(selected, x, y)
                                    return True

                                if map[x][y + 4] == 3:  # sortir le pion adverse

                                    mise_a_jour_pions(selected_autre, -1, -1, 1, 0)  # faire sortir le 2eme pion adverse
                                    score_plus(tour)
                                    mise_a_jour_pions(selected_autre, x, y + 2, 0, 0)  # pousser le 1er pion adverse
                                    deplacement_Autorise(selected, x, y)
                                    return True

                            else:  # pion adverse est a la limite gauche de la map

                                mise_a_jour_pions(selected_autre, -1, -1, 1, 0)  # faire sortir le 2eme pion adverse
                                score_plus(tour)
                                mise_a_jour_pions(selected_autre, x, y + 2, 0, 0)  # pousser le 1er pion adverse
                                deplacement_Autorise(selected, x, y)
                                return True

                        ########################### fin du cas 3 vs 2 ##############################

                    else:  # pion adverse est a la limite droite de la map

                        mise_a_jour_pions(selected_autre, -1, -1, 0, 0)  # faire sortir le pion adverse
                        score_plus(tour)
                        deplacement_Autorise(selected, x, y)
                        return True

        if aligner(selected) == "DG_3":

            if (x0 - x == 1) and (y0 - y == 1) and (map[x][y] == autre_tour()):  # pousser a gauche

                selected_autre.clear()
                selected_autre.append(Pion(x, y, trouver_id_dans_pions(x, y), autre_tour()))

                if (x >= 1) and (y >= 1):  # pour eviter index de map < 0

                    if map[x - 1][y - 1] == 0:

                        deplacement_Autorise(selected_autre, x - 1, y - 1)  # pousser le pion adverse
                        deplacement_Autorise(selected, x, y)
                        return True

                    if map[x - 1][y - 1] == 3:  # sortir le pion adverse

                        mise_a_jour_pions(selected_autre, -1, -1, 0, 0)  # faire sortir le pion adverse
                        score_plus(tour)
                        deplacement_Autorise(selected, x, y)
                        return True

                    ###########################################################################
                    if map[x - 1][y - 1] == autre_tour():  ################  cas de 3 VS 2  ################

                        selected_autre.append(Pion(x - 1, y - 1, trouver_id_dans_pions(x - 1, y - 1), autre_tour()))

                        if (x >= 2) and (y >= 2):  # pour eviter index de map < 0

                            if map[x - 2][y - 2] == 0:

                                trier_selected(selected_autre)
                                afficher_arrayList(selected_autre)
                                deplacement_Autorise(selected_autre, x - 2, y - 2)  # pousser les pions adverses
                                deplacement_Autorise(selected, x, y)
                                return True

                            if map[x - 2][y - 2] == 3:  # sortir le pion adverse

                                mise_a_jour_pions(selected_autre, -1, -1, 1, 0)  # faire sortir le 2eme pion adverse
                                score_plus(tour)
                                mise_a_jour_pions(selected_autre, x - 1, y - 1, 0, 0)  # pousser le 1er pion adverse
                                deplacement_Autorise(selected, x, y)
                                return True

                        else:  # pion adverse est a la limite gauche de la map

                            mise_a_jour_pions(selected_autre, -1, -1, 1, 0)  # faire sortir le 2eme pion adverse
                            score_plus(tour)
                            mise_a_jour_pions(selected_autre, x - 1, y - 1, 0, 0)  # pousser le 1er pion adverse
                            deplacement_Autorise(selected, x, y)
                            return True

                    ########################### fin du cas 3 vs 2 ##############################

                else:  # pion adverse est a la limite haute de la map ou bien map[4][0]

                    mise_a_jour_pions(selected_autre, -1, -1, 0, 0)  # faire sortir le pion adverse
                    score_plus(tour)
                    deplacement_Autorise(selected, x, y)
                    return True

            if (x2 - x == -1) and (y2 - y == -1):  # pousser a droite

                selected_autre.clear()
                selected_autre.append(Pion(x, y, trouver_id_dans_pions(x, y), autre_tour()))

                if (x <= 7) and (y <= 15):  # pour eviter index de map > 16 ou > 8

                    if map[x + 1][y + 1] == 0:

                        deplacement_Autorise(selected_autre, x + 1, y + 1)  # pousser le pion adverse
                        deplacement_Autorise(selected, x, y)
                        return True

                    if map[x + 1][y + 1] == 3:  # sortir le pion adverse

                        mise_a_jour_pions(selected_autre, -1, -1, 0, 0)  # faire sortir le pion adverse
                        score_plus(tour)
                        deplacement_Autorise(selected, x, y)
                        return True

                    ###########################################################################
                    if map[x + 1][y + 1] == autre_tour():  ################  cas de 3 VS 2  ################

                        selected_autre.append(Pion(x + 1, y + 1, trouver_id_dans_pions(x + 1, y + 1), autre_tour()))

                        if (x <= 6) and (y <= 14):  # pour eviter index de map < 0

                            if map[x + 2][y + 2] == 0:

                                trier_selected(selected_autre)
                                afficher_arrayList(selected_autre)
                                deplacement_Autorise(selected_autre, x + 2, y + 2)  # pousser les pions adverses
                                deplacement_Autorise(selected, x, y)
                                return True

                            if map[x + 2][y + 2] == 3:  # sortir le pion adverse

                                mise_a_jour_pions(selected_autre, -1, -1, 1, 0)  # faire sortir le 2eme pion adverse
                                score_plus(tour)
                                mise_a_jour_pions(selected_autre, x + 1, y + 1, 0, 0)  # pousser le 1er pion adverse
                                deplacement_Autorise(selected, x, y)
                                return True

                        else:  # pion adverse est a la limite gauche de la map

                            mise_a_jour_pions(selected_autre, -1, -1, 1, 0)  # faire sortir le 2eme pion adverse
                            score_plus(tour)
                            mise_a_jour_pions(selected_autre, x + 1, y + 1, 0, 0)  # pousser le 1er pion adverse
                            deplacement_Autorise(selected, x, y)
                            return True

                    ########################### fin du cas 3 vs 2 ##############################

                else:  # pion adverse est a la limite basse de la map ou bien map[4][16]

                    mise_a_jour_pions(selected_autre, -1, -1, 0, 0)  # faire sortir le pion adverse
                    score_plus(tour)
                    deplacement_Autorise(selected, x, y)
                    return True

        if aligner(selected) == "DD_3":

            if (x0 - x == -1) and (y0 - y == 1) and (map[x][y] == autre_tour()):  # pousser a gauche

                selected_autre.clear()
                selected_autre.append(Pion(x, y, trouver_id_dans_pions(x, y), autre_tour()))

                if (x <= 7) and (y >= 1):  # pour eviter index de map > 8 ou < 0

                    if map[x + 1][y - 1] == 0:

                        deplacement_Autorise(selected_autre, x + 1, y - 1)  # pousser le pion adverse
                        deplacement_Autorise(selected, x, y)
                        return True

                    if map[x + 1][y - 1] == 3:  # sortir le pion adverse

                        mise_a_jour_pions(selected_autre, -1, -1, 0, 0)  # faire sortir le pion adverse
                        score_plus(tour)
                        deplacement_Autorise(selected, x, y)
                        return True

                    ###########################################################################
                    if map[x + 1][y - 1] == autre_tour():  ################  cas de 3 VS 2  ################

                        selected_autre.append(Pion(x + 1, y - 1, trouver_id_dans_pions(x + 1, y - 1), autre_tour()))

                        if (x <= 6) and (y >= 2):  # pour eviter index de map < 0 ou > 8

                            if map[x + 2][y - 2] == 0:

                                trier_selected(selected_autre)
                                afficher_arrayList(selected_autre)
                                deplacement_Autorise(selected_autre, x - 2, y - 2)  # pousser les pions adverses
                                deplacement_Autorise(selected, x, y)
                                return True

                            if map[x + 2][y - 2] == 3:  # sortir le pion adverse

                                mise_a_jour_pions(selected_autre, -1, -1, 1, 0)  # faire sortir le 2eme pion adverse
                                score_plus(tour)
                                mise_a_jour_pions(selected_autre, x + 1, y - 1, 0, 0)  # pousser le 1er pion adverse
                                deplacement_Autorise(selected, x, y)
                                return True

                        else:  # pion adverse est a la limite gauche de la map

                            mise_a_jour_pions(selected_autre, -1, -1, 1, 0)  # faire sortir le 2eme pion adverse
                            score_plus(tour)
                            mise_a_jour_pions(selected_autre, x + 1, y - 1, 0, 0)  # pousser le 1er pion adverse
                            deplacement_Autorise(selected, x, y)
                            return True

                    ########################### fin du cas 3 vs 2 ##############################

                else:  # pion adverse est a la limite haute de la map ou bien map[4][0]

                    mise_a_jour_pions(selected_autre, -1, -1, 0, 0)  # faire sortir le pion adverse
                    score_plus(tour)
                    deplacement_Autorise(selected, x, y)
                    return True

            if (x2 - x == 1) and (y2 - y == -1):  # pousser a droite

                selected_autre.clear()
                selected_autre.append(Pion(x, y, trouver_id_dans_pions(x, y), autre_tour()))

                if (x >= 2) and (y <= 14):  # pour eviter index de map < 0 ou > 16

                    if map[x - 1][y + 1] == 0:

                        deplacement_Autorise(selected_autre, x - 1, y + 1)  # pousser le pion adverse
                        deplacement_Autorise(selected, x, y)
                        return True

                    if map[x - 1][y + 1] == 3:  # sortir le pion adverse

                        mise_a_jour_pions(selected_autre, -1, -1, 0, 0)  # faire sortir le pion adverse
                        score_plus(tour)
                        deplacement_Autorise(selected, x, y)
                        return True

                    ###########################################################################
                    if map[x - 1][y + 1] == autre_tour():  ################  cas de 3 VS 2  ################

                        selected_autre.append(Pion(x - 1, y + 1, trouver_id_dans_pions(x - 1, y + 1), autre_tour()))

                        if (x >= 2) and (y <= 14):  # pour eviter index de map < 0 ou > 16

                            if map[x - 2][y + 2] == 0:

                                trier_selected(selected_autre)
                                afficher_arrayList(selected_autre)
                                deplacement_Autorise(selected_autre, x - 2, y + 2)  # pousser les pions adverses
                                deplacement_Autorise(selected, x, y)
                                return True

                            if map[x - 2][y + 2] == 3:  # sortir le pion adverse

                                mise_a_jour_pions(selected_autre, -1, -1, 1, 0)  # faire sortir le 2eme pion adverse
                                score_plus(tour)
                                mise_a_jour_pions(selected_autre, x - 1, y + 1, 0, 0)  # pousser le 1er pion adverse
                                deplacement_Autorise(selected, x, y)
                                return True

                        else:  # pion adverse est a la limite gauche de la map

                            mise_a_jour_pions(selected_autre, -1, -1, 1, 0)  # faire sortir le 2eme pion adverse
                            score_plus(tour)
                            mise_a_jour_pions(selected_autre, x - 1, y + 1, 0, 0)  # pousser le 1er pion adverse
                            deplacement_Autorise(selected, x, y)
                            return True

                    ########################### fin du cas 3 vs 2 ##############################

                else:  # pion adverse est a la limite basse de la map ou bien map[4][16]

                    mise_a_jour_pions(selected_autre, -1, -1, 0, 0)  # faire sortir le pion adverse
                    score_plus(tour)
                    deplacement_Autorise(selected, x, y)
                    return True

    return False


def mise_a_jour_pions(selected, x, y, i, val_case_initiale_du_deplacement):  # i==position du pion a deplacer dans selected

    for p1 in range(len(j1_pion)):
        if selected[i].equals(j1_pion[p1].x, j1_pion[p1].y):
            j1_pion[p1].x = x
            j1_pion[p1].y = y

    for p2 in range(len(j2_pion)):
        if selected[i].equals(j2_pion[p2].x, j2_pion[p2].y):
            j2_pion[p2].x = x
            j2_pion[p2].y = y

    indice_pion = -1

    for p in range(len(pions)):
        if selected[i].equals(pions[p].x, pions[p].y):
            pions[p].x = x
            pions[p].y = y
            indice_pion = p

    map[selected[i].x][selected[i].y] = val_case_initiale_du_deplacement

    if x >= 0 and y >= 0:
        map[x][y] = selected[i].player

    else:  # cas de sorti du pion
        println("mise à jour pions sorti " + pions[indice_pion].toString())


def trouver_id_dans_pions(x, y):

    for p in range(len(pions)):
        if pions[p].equals(x, y):

            return pions[p].id

    return -1


def tour_suivant():
    global tour

    if tour == 1:
        tour = 2
    else:
        tour = 1


def autre_tour():

    if tour == 1:
        return 2

    return 1


def arrayList_cpy(destination, source):

    for i in range(len(source)):
        destination.append(source[i])


def afficher_arrayList(a):

    for i in range(len(a)):
        println(a[i].toString())


def trier_selected(selected):
    min_y = 20
    indice_min = 0

    selected_trie = []
    while len(selected) != 0:

        min_y = 20
        for i in range(len(selected)):

            if selected[i].y < min_y:
                min_y = selected[i].y
                indice_min = i

        selected_trie.append(selected[indice_min])
        selected.pop(indice_min)

    arrayList_cpy(selected, selected_trie)


def aligner(selected):
    trier_selected(selected)
    if len(selected) == 2:
        x0 = selected[0].x
        x1 = selected[1].x

        if (x1 - x0) == 0: return "H_2"
        if (x1 - x0) == 1: return "DG_2"
        if (x1 - x0) == -1: return "DD_2"

    if len(selected) == 3:
        x0 = selected[0].x
        x1 = selected[1].x
        x2 = selected[2].x

        if ((x1 - x0) == 0) and (x2 - x1) == 0: return "H_3"
        if ((x1 - x0) == 1) and (x2 - x1) == 1: return "DG_3"
        if ((x1 - x0) == -1) and (x2 - x1) == -1: return "DD_3"

    return "FAUX"


def mouseClicked():

    if map[mouseY // r][mouseX // r] == tour:
        if mouseButton == LEFT:

            if len(selected) == 0:
                select(mouseY // r, mouseX // r)

            if len(selected) == 1:

                if distance_OK(selected[0].x, selected[0].y, mouseY // r, mouseX // r):
                    select(mouseY // r, mouseX // r)
                    selected_par_ordre.clear()
                    arrayList_cpy(selected_par_ordre, selected)
                    println(aligner(selected))

            if len(selected) == 2:
                selected_temp.clear()
                if (selected[0].y != mouseX // r) and (selected[1].y != mouseX // r):
                    arrayList_cpy(selected_temp, selected)  # pour restaurer au cas ou alignement FAUX

                    select(mouseY // r, mouseX // r)

                    if not aligner(selected) == "FAUX":
                        println(aligner(selected))

                        for i in range(len(pions)):  # pour ajouter le dernier pion aligne dans selected_par_ordre et chercher son id
                            if pions[i].equals(mouseY // r, mouseX // r):
                                selected_par_ordre.append(Pion(mouseY // r, mouseX // r, pions[i].id, pions[i].player))
                    else:
                        println("FAUX")
                        selected.clear()
                        arrayList_cpy(selected, selected_temp)  # restaurer selected a 2 elements
                        for i in range(len(selected)):
                            println("selected " + selected[i].toString())

    if map[mouseY // r][mouseX // r] == 0:  ########################### deplacement

        if len(selected) == 1:
            if deplacement_Autorise(selected, mouseY // r, mouseX // r):
                println("TRUE")
                deselect_all()
                tour_suivant()

        if len(selected) == 2:
            if deplacement_Autorise(selected, mouseY // r, mouseX // r):
                println("TRUE")
                deselect_all()
                tour_suivant()

        if len(selected) == 3:
            if deplacement_Autorise(selected, mouseY // r, mouseX // r):
                println("TRUE")
                deselect_all()
                tour_suivant()

    if map[mouseY // r][mouseX // r] == autre_tour():  ########################### pousser le pion adverse

        if len(selected) == 2:
            if poussee_Autorisee(mouseY // r, mouseX // r):
                println("TRUE")
                deselect_all()
                tour_suivant()

        if len(selected) == 3:
            if poussee_Autorisee(mouseY // r, mouseX // r):
                println("TRUE")
                deselect_all()
                tour_suivant()

    if mouseButton == RIGHT:

        deselect_all()


def score_plus(tour):
    global score_player_1, score_player_2
    if tour == 1:
        score_player_1 += 1
    else:
        score_player_2 += 1


def texts():
    global w, h
    fill(150)
    rect(w, 0, width - w, h)
    w = 816; h = 432
    fill(0)
    textSize(20)
    text("Player 1", 816, 50)
    text("score: " + str(score_player_1), 816, 70)
    if tour == 2: fill(150, 0, 0)
    text("tour =" + str(tour), 816, 230)
    fill(150, 0, 0)
    text("Player 2", 816, 400)
    text("score: " + str(score_player_2), 816, 420)


def keyPressed():
    if key == 't':
        tour_suivant()


def matrice():
    divide()


def setup():
    global w, h
    w = 816; h = 432
    size(930, 432)
    init_pions()
    matrice()


def draw():
    matrice()
    texts()


# ---------------------------------------------------------------------------
# Boucle principale (ce que Processing fait automatiquement)
# ---------------------------------------------------------------------------
def main():
    global mouseX, mouseY, mouseButton, key
    pygame.init()
    setup()
    clock = pygame.time.Clock()
    glisse = False
    while True:
        for event in pygame.event.get():
            if event.type == pygame.QUIT:
                pygame.quit()
                return
            if event.type == pygame.MOUSEBUTTONDOWN:
                glisse = False
            if event.type == pygame.MOUSEMOTION and event.buttons != (0, 0, 0):
                glisse = True
            # mouseClicked() de Processing : appui + relachement sans glisser
            if event.type == pygame.MOUSEBUTTONUP and event.button in (1, 2, 3) and not glisse:
                mouseX, mouseY = event.pos
                mouseButton = {1: LEFT, 2: CENTER, 3: RIGHT}[event.button]
                mouseClicked()
            if event.type == pygame.KEYDOWN:
                key = event.unicode
                keyPressed()
        draw()
        pygame.display.flip()
        clock.tick(60)


if __name__ == "__main__":
    main()
