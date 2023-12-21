-- Définition des exceptions pour le calcul du Pagerank

package PageRank_Exceptions is

    Arg_Option_Exception : exception; -- l'option demandée n'est pas définie

    Arg_Type_Exception : exception; -- un argument entré n'est pas du bon type

    Fichier_Format_Exception : exception; -- le fichier entré n'est pas dand le bon format

    Afficher_Doc_Exception : exception; -- la documentation a été demandée (et affichée)

end PageRank_Exceptions;
