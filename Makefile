adc = gnatmake -gnatwa -gnata -g

pagerank:
	gnatclean pagerank
	$(adc) pagerank

test:
	make testC
	make testP

testC: 
	$(adc) test_creuse
	./test_creuse

testP:
	$(adc) test_pleine
	./test_pleine

clean:
	gnatclean pagerank
	gnatclean test_creuse
	gnatclean test_pleine