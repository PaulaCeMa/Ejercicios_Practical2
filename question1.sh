$ code question1.sh

## Primero voy a crear una carpeta para los ejercicios, para que sea más sencillo ubicarlo todo. 
$ mkdir ejercicios_fcb_1
## Luego he comprobado si efectivamente había creado la carpeta.
$ ls
## Me he bajado los documentos de la pagina y se me han guardado en Download. Comprobar si se ha descargado.
$ cd  Downloads
$ ls 
## Lo que quiero hacer ahora es pasar los documentos a la carpeta que he creado. Lo voy a hacer moviendo y renombrando el documento a la vez.
## Primero me muevo a la carpeta donde quiero mover los documentos.
$ cd ejercicios_fcb_1

## Ahora voy a mover los documentos descargados a la carpeta de ejercicios y al mismo tiempo voy a renombrarlos.
$ mv ../Download/Vigilància_microbiològica_sentinella_a_Atenció_Primària__mostres_analitzades_20240927.csv mostres_analitzades.csv
## Y ahora el otro documento.
 $ mv ../Downloads/Vigilància_microbiològica_sentinella_a_Atenció_Primària__virus_detectats_20240927.csv virus_detectats.csv
## Combruebo que efectivamente los he movido con el nuevo nombre en la carpeta de ejercicios. Como ya estoy dentro de esa carpeta no necesito poner nada más. 
$ ls
## Compruebo si tengo intalado el Git software.
$ git --version
## Ahora como que inicio sesión con mi identidad.
$ git config --global user.name "PaulaCeMa"
##
$ git config --global user.email "paula.cena01@estudiant.upf.edu"
##
$ git config --global credential.helper store
##
$ git config -l

## Inicio repositorio

$ git init
## Si pongo solo ls no me muestra lo que hay, pero si le pongo lo siguiente si que enseña todo.
$ ls -lhaF
##
$ git status
## Ahora quiero fijar los dos documentos que me ha salido que no están fijados.
$ git add .
## Para comprovar si efectivamente se han fijado.
$ git status 
##
$ git commit -m 'Archivos muestras y virus fijados'

## Con esto "tail -n +2 mostres_analitzades.csv" empieza desde la línea 2 hasya el final del archivo, esto lo he hecho para eliminar la cabezera (ya que quiero contar las semanas).
## Después con grep busco líneas que tengan un patrón y con la opción "-v" invierte la búsqueda (me devuelve las líneas que no contienen el patrón). 
## Por último, con "wc -l" cuenta líneas, cada línea representa una semana válida, por lo que he hecho antes.   
$ tail -n +2 mostres_analitzades.csv | grep -v "No disponible" | wc -l

## La respuesta que me ha dado es 23793 (este es el resultado del archivo de muestras analizadas, ahora tengo que repetir el mismo proceso con el otro archivo). 

$ tail -n +2 virus_detectats.csv | grep -v "No disponible" | wc -l
## La respuesta que me ha dado es 21394, que coincide con el resultado publicado en la practica 2.
## Esto es para que me enseñe el texto de este documento en la terminal. 
$ cat question1.sh
