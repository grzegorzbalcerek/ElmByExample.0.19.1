# Chapter 1 Hello World

The first example will display the “Hello World” message. The program
— `HelloWorld1.elm` — is presented below.


    module HelloWorld exposing (main)
    
    import Html
    
    main = Html.text "Hello World"


The program begins with a module declaration. The declaration consists
of the ⒞module⒞ keyword followed by the module name and the ⒞exposing⒞
which is in turn followed by a list of items (in parentheses) that the module exposes to the outside world.
Elm requires the name of the module to match
the name of the file in which the module is defined. Since our file is called HelloWorld.elm,
our module needs to be called `HelloWorld`. 

The meaning of an Elm program is defined by the `main` function. Every
program needs to define one. To define a function, we provide its name
followed by the `=` character and the function body. Functions may
have parameters, which are declared between the function name and the
equals sign. The `main` function does not have parameters.

The body of our function contains a call to the
⒞Html.text⒞ function with one argument — the “Hello World”
string. The string is delimited with the quotation marks. The function
argument is separated from the function name by a single space (more
spaces would do as well). Elm does not require enclosing function
arguments in parentheses.

The second line imports the ⒞Html⒞ module, allowing us to
reference its functions in our program. We need the import, since our
program uses the ⒞text⒞ function that is defined in that module. We
reference a function by prefixing the function name with the module
name and the dot.


Before the program can be run, it needs to be compiled. You can use the
following command to compile it:

    $ elm make src/HelloWorld.elm
    Success!
    
        HelloWorld ───> index.html
    
    $


The compiler builds the ⒡index.html⒡ file. You can now open that
file using your favorite browser. Click on ⒰index.html⒰ to see
the program output.

