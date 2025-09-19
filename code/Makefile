
all: \
  helloworld.html \
  helloworld3.html \
  helloworld2.html \
  FibonacciBars.html \
  Calculator.html \
  Window.html \
  Mouse.html \
  EyesViewTest.html \
  Eyes.html \
  Circles.html

helloworld.html: src/HelloWorld.elm
	elm make src/HelloWorld.elm --output=helloworld.html

helloworld2.html: src/HelloWorld2.elm
	elm make src/HelloWorld2.elm --output=helloworld2.html

helloworld3.html: src/HelloWorld3.elm
	elm make src/HelloWorld3.elm --output=helloworld3.html

FibonacciBars.html: src/Fibonacci.elm src/FibonacciBars.elm
	elm make src/Fibonacci.elm
	elm make src/FibonacciBars.elm --output=$@

Calculator.html: src/Calculator.elm
	elm make src/Calculator.elm --output=$@

Window.html: src/Window.elm
	elm make src/Window.elm --output=$@

Mouse.html: src/Mouse.elm
	elm make src/Mouse.elm --output=$@

Eyes.html: src/EyesModel.elm src/EyesView.elm src/Eyes.elm
	elm make src/Eyes.elm --output=$@

EyesViewTest.html: src/EyesView.elm src/EyesViewTest.elm
	elm make src/EyesViewTest.elm --output=$@

Circles.html: src/CirclesModel.elm src/CirclesView.elm src/Circles.elm
	elm make src/Circles.elm --output=$@

clean:
	rm -f *.js *.html

cleanall: clean
	rm -rf elm-stuff
