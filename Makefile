adc = gnatmake -gnatwa -gnata -g

pagerank: # clean puis compile projet
	gnatclean pagerank
	$(adc) pagerank

test: # tests modules de calcul
	make testC
	make testP

testC: # tests unitaires matrice creuse
	$(adc) test_creuse
	./test_creuse

testP: # tests unitaires matrice pleine
	$(adc) test_pleine
	./test_pleine

clean: # nettoie tout (lojik)
	gnatclean pagerank
	gnatclean matrice_creuse
	gnatclean matrice_pleine
	gnatclean pagerank_doc
	gnatclean pagerank_exceptions
	gnatclean test_creuse
	gnatclean test_pleine

	rm -f *.pr
	rm -f *.prw

presentation: # compile, lance l'exemple et affiche les résultats
	make pagerank
	./pagerank -P exemple-fichier.txt
	cat output.pr
	cat output.prw