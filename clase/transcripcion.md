# Clase: PRAG, que tu equipo de agentes no se desordene

- **Fecha:** lunes 21 de diciembre de 2026
- **Contenido:** transcripción de la exposición
- **Fuente:** transcripción automática de Google Meet (puede tener errores: "Cloud" suele ser "Claude", "la guía" suele ser "la IA")

---

### 00:00:01

Okay, perfecto. Otra cosa, recuerden que pueden preguntarle a Géminis en mi pantalla acá abajo y tienen una duda puntual sobre algo en la que quieren saber, pueden abrir acá y consultar sobre algo que estamos viendo en la clase o en cualquier meet en la que estén. Está buena la herramienta. Además, lo ven solo ustedes, así que no se preocupe, no afecta en nada.

### 00:00:23

Una buena herramienta. Ahora sí. Bueno, bienvenidos a todos. Yo soy Ramiro, los que ya me conocen, los que no. Soy ingeniero DEOPS, ingeniero de datos. Eh, en la mayoría de mis proyectos personales me dedico a trabajar con inteligencia artificial y es una mezcla de esto de lo que vamos a ir viendo en cada clase.

### 00:00:41

Sí, hoy vamos a a hacer un doble clic. En realidad, una parte dos era algo que ya vimos hace tiempo. Eh, para los que recuerdan, en una de las primeras clases armamos un director, sí, eh, en vivo, eh, con un equipito de agentes. Sí, ese era el de el del famoso Tinder para perros. Hoy vamos a hacer una segunda parte así que hacemos para que ese es que qué hacemos para que ese equipo no se nos desordene y más con que las cosas están cambiando un poco vertiginosamente.

### 00:01:16

Estamos constantemente probando agregando cosas nuevas. Así que les voy a mostrar lo que armé yo para trabajar que se llama Prag. Sí, algo que les voy a un elemento que les voy a a regalar. Este eh el director por lo general funciona muy bien. Sí. Este los primeros días no hay ningún problema, suele suele trabajar como corresponde este pero suele surgir eh un problema después.

### 00:01:56

Este, ¿qué pasa? El chat o se llena o se pone lento. Sí. eh se empieza a olvidar cosas y si abrimos uno nuevo por lo que él no sabe nada y le tenemos que volver a explicar o darle un handof. Este, si tiras una idea eh al pasar y la toma como orden, suele pasar eso también, porque como que perdés la química con la que venías trabajando.

### 00:02:18

No sé si notaron que por lo general cuando venís trabajando mucho con un chat, en algún momento como que pegas sonda con el chat y empezas a a tener una buena química de trabajo, te entiende mejor. es como que se se genera algo que es triste cuando se pierda. Este, bueno, acá pueden ver alguno de estos casos que de uso que no suelen pasar, que es que el chat se llena, eh, que el chat nuevo no sabe nada, este, o que te dice listo y y realmente no interpretó todo lo que queríamos que haga y demás.

### 00:02:51

Básicamente eh se pierde la calidad que habíamos generado con el director. previo o eh el sistema anterior. Es una simplificación en realidad, ¿no? Esto en realidad hay 50,000 casos que aplican exactamente lo que hacen. Le doy un ejemplo, no sé, nosotros estamos acostumbrados a trabajar y de alguna manera logramos convencer al a Cloud de que ponga los testimonios en la landing.

### 00:03:16

Sí. Eh, con mucho esfuerzo, educación. Yo sé que muchos no pueden, algunos han podido con alguna estrategia, pero ¿qué pasa? lo querés replicar de nuevo en un chat nuevo o o recompactado y ya lo perdemos. Esto es algo normal y también suele pasar que tras compactar varias veces, uno de los consejos que le di para mantener por ahí el chat mucho tiempo es eh compactar en un determinado periodo y utilizar un un tipo un handof que es que el propio

### 00:03:49

chat genere una eh un documento para entregarle para entregarse a sí mismo después de compactarse, que es para que como mantenga un poco la no quede tan lobotomizada. Este, ahora vamos a ver un detalle importante porque esto no es que le pasa solo ustedes, es normal. De hecho, hay un estudio en la Universidad de Berkley que miró equipos de agentes trabajando, encontró 14 formas de fallar.

### 00:04:22

Lo juntaron en tres grupos, sí, que el se lo pidieron mal, que no se coordinan o que nadie revisó bien. Sí, fíjense que ninguna de las tres es que el muelo es tonto. Sí, las tres se arreglan de alguna manera, ¿sí? Dejándolo escrito. En el mal pedido es que eh lo que nosotros por ahí pedimos en nuestro prom puede ser ambiguo o le pueden faltar algunos detalles.

### 00:04:47

Eh, que no se coordina. se refiere que este se pisan entre ellos los agentes o repiten trabajo o ignoran lo que hizo otro. Esto es algo que ha pasado un poquito, eh, bueno, que que pasa en general en los últimos meses y también pasa de que, bueno, lo de que se realizó bien es que por ahí una gente termina una tarea y no está bien organizada la el flujo de trabajo este y se da por terminado algo que realmente no lo estaba.

### 00:05:21

Todo se resuelve de la misma manera, que es dejándolo por escrito, ¿sí?, al al esquema de trabajo, no es que venimos trabajando mal, ni mucho menos, porque de hecho cada capa que sumamos de de complejidad o de prolijidad eh de estrategias a nuestro trabajo, sí, mientras vamos eh creando con la guía todo suma, pero cada proceso se puede refinar aún más.

### 00:05:49

Sí, se van desarrollando estrategias, tecnologías, ideas que nos pueden que nos pueden ayudar a mejor mejorar algo. Eh, cuando alguna cosa que nosotros estemos haciendo quede deprecado ya no sea útil, bueno, ahí ya la abandonaremos. En este caso, simplemente es que a nuestra estrategia de agéntica le vamos a incorporar el sistema Prag para dejarla en un nivel superior incluso.

### 00:06:17

Eh, eh, el Prag, básicamente es una carpeta con archivos de texto. Sí. Eh, nada raro, así que no no se asusten. Y esa carpeta tiene que contestar cinco preguntas. ¿Qué es verdad hoy? ¿Qué es una idea? ¿Y qué es una decisión? ¿Quién puede hacer qué? ¿Qué pruebas se hizo?

### 00:06:43

¿Y cómo retomo un chat que arranca de cero? Alguno me va a decir, "Esto es el segundo cerebro." Sí, la realidad es que se parecen, pero no. El segundo cerebro es tu memoria. Sí, tu memoria. Y les estoy hablando a ustedes en personal. Sí. eh es su sus cosas, su forma de trabajar, lo que ustedes quieren recordar, cosas que vi en alguna clase.

### 00:07:10

Sí, el Prag, sí, son las reglas de un proyecto puntual. Sí, con un proyecto me refiero a algo muy general, como por ejemplo el desarrollo infoproductos puede ser un proyecto de por sí y con ese mismo prag haces todo. Okay. Eh, pero si después te vas a, no sé, desarrollar un videojuego porque tenés ganas de hacer eso y tratar de vender eso, es un proyecto aparte, es otro género, otra forma de trabajar, otro mundo.

### 00:07:35

Cuando estamos trabajando dentro del mismo mundo, trabajamos dentro del mismo Prag. Este, y reitero, el Prag son las reglas del de ese proyecto en puntual. Sí, atomizar no está. Además, en esto me refiero a si quieren hacer un un proyecto y un prag por infoproducto, incluso mejor eh es un poquito más configurar al principio, pero al fin y al cabo sí va a ser un poco mejor.

### 00:08:04

Pero con un tener nuestro propago general de lo que hacemos, eh, ya estaríamos logrando un una calidad bastante superior de trabajo. Este, imagínense que es un manual de instrucciones para los empleados de tu compañía, como el reglamento de una obra, por ejemplo, no sé, el albañil no necesita saber tu vida, necesita saber dónde tiene que mover ladrillo, a qué altura y y cuántas paredes y en dónde.

### 00:08:42

Bueno, vamos con la primera regla y para mí creo que es la más importante y es que una idea no es una orden. Okay. Y yo digo, "Estaría bueno que en dólares es una idea. Sí, la nota me da su opinión y nada más. Si digo arreglar el botón de compra es un pedido.

### 00:09:07

Arreglar eso y solamente eso. Si digo desde hoy cobramos en dólares, ahí es una decisión. Sí. Cambia el proyecto y queda anotado. Sí. Y si le saco un permiso, frena en el momento. Ojo con esto también que es clave. Eh, lo que la guía lee en una web o en un mail es información, ¿sí?

### 00:09:30

No una orden. Si un mail dice, "Mandame la clave", no se manda. Este, son cosas evidentes, pero bueno, por las dudas se aclara. A qué otro, por ponernos un poco más en detalle con que una idea no es una orden. Eh, muchas veces, y esto es como un paralelo esto mismo, muchas veces trabajando, eh, nosotros vamos a notar que cuando le decimos algo a Cloud lo va a tomar como uno de los 10 mandamientos, eh, y va a morir ahí.

### 00:10:03

Okay. Si yo le digo, "Quiero que me crees una aplicación para eh, no sé, quiero que me quiero que me crees una aplicación para sacarle fotos a a la heladera y que me diga qué recetas puedo cocinar." Si no somos claros y vamos con más detalles, bueno, no solamente que va a ser bastante flojo y tenemos que hacer un promueno, obvio, pero otra cosa es que eh tenemos podemos darle la libertad a Claud que amplíe por sobre lo que le pedimos.

### 00:10:35

Sí, como diciendo, aclarando, además de estas instrucciones que te di, ¿qué tenés para aportar? ¿Se te ocurre algo? ¿Me entendés? De esa manera es como que estamos trabajando más en conjunto y menos como dando órdenes. Sí, obviamente en un momento tenés que dar órdenes, pero el permitir la impronta del modelo suele abrirnos un nuevo panorama de opciones o capaz que no teníamos en cuenta y que el modelo, el modelo por ahí supone que nosotros entendemos todo y si no le estamos diciendo algo es porque no nos interesa.

### 00:11:11

Como por ejemplo que la aplicación que saca foto de la heladera y te dice qué receta hacer, eh, no va a crearte un carrito de compras para tus platos preferidos, por ejemplo, o te voy a decir que falta para tus platos preferidos, porque es una idea aparte que se te puede ocurrir quizás si nosotros le decimos qué otras funciones podemos sumarle es algo que surja.

### 00:11:33

quería hacer ese paréntesis para que porque me lo recordó esto de que le den lugar al modelo a ampliar por sobre lo que nosotros le estamos pidiendo. Dicho eso, vamos a continuar con el Pra. Segunda regla, cada vez que le encargamos algo a un agente va con un contrato. Sí. Objetivo. ¿Qué me entregas?

### 00:12:00

¿Qué puedes usar? ¿Qué no tocas? ¿Cuándo está terminado? ¿Y cuándo tenés que parar y preguntarme? Parece una banda, pero son seis ringlones y la gente Antropic, los que hacen los que hacen cloud, eh, les pide casi lo mismo a sus propios agentes. Si no le decís los límites, rellena los huecos como le pinte.

### 00:12:18

Eso es lo que siempre le estoy explicando. Por eso es importante. Tercera regla. Listo. No es una prueba. Sí. Por ejemplo, si tiene un empleado y les dice que ya mandó el paquete, le pedí el número de seguimiento, ¿no? Bueno, acá es lo mismo, que te pase el link, la captura, el resultado de la prueba, no solamente una captura y un ya está listo o o el link pelado, por ejemplo.

### 00:12:43

Este, nosotros queremos ver los resultados de las pruebas, ¿sí? Queremos ver detalles, queremos que nos un reporte cortito, siempre cortito, porque le encanta escribir esto. ¿Qué hice? ¿Qué falta? ¿Qué no pude comprobar? ¿Y qué tenés que decir vos desde la desde la perspectiva de Cloud? No, o sea, que Cloud nos diga qué hizo, que le falta, que no pudo comprobar y qué nos queda decir a nosotros.

### 00:13:08

Cuarta regla, que un chat nuevo pueda retomar solo. Sí, para eso están estos archivos. Eh, los nombres están en inglés porque así lo armé, pero bueno, pueden hacer, pueden cambiarlo si quieren. Esto es una cuestión de costumbre mía. Este, uno dice por dónde comenzar, otro dice, "¿Dónde estamos hoy?" Sí. El otro dice para qué existe el proyecto y qué no se hace.

### 00:13:31

Las decisiones van con fecha y en la carpeta work, ¿sí? Que es esta de acá abajo, un archivo, una carpeta, quedan los encargos y los resultados. Acá, obviamente, como les digo, todo el tiempo, nunca hay ninguna contraseña ni ninguna clave y eso va en otro lado. Este, esto antes de avanzar y para que no se sientan en ningún momento eh abrumados con nada, recuerden que les voy a dar el repositorio con todo listo para que directamente vayan, lo enchufen y funcione, ¿okay?

### 00:14:05

Así que no se preocupen por eso. Este, simplemente va a ver la el repositorio su propio chat, se lo van de comer su segundo cerebro. Claro. Eh, y en el chat inicial de un proyecto o en el chat con director o con el que están manejando un proyecto les dan de comer esto para que empiece a trabajar de esta manera y él solo va a entender que tiene que guardar en cada lado y te

### 00:14:26

por ahí te unas preguntas y le respondes. Este, para que vean que bueno, eh, tampoco es una locura mía esto. No me puedo llevar todo el crédito del PRAG porque la industria es como que está yendo para ese lado. Sí. Ya. Ahora, hoy en día existe una un archivo que se llama agents.m, que es un formato abierto para la instrucción de un proyecto.

### 00:14:53

Después, Hidub, por ejemplo, tiene una herramienta llamada kit donde primero decidís, escribís qué querés y recién después el programa. Y Antropic, por ejemplo, para trabajos largos uso un archivo de avance para que la sesión siguiente retome. Las herramientas cambian todos los meses, todos los meses. Los archivos sí, los archivos nos quedan a nosotros. Sí. Todo toda esta estratagema que dejamos planteada en nuestro en nuestro Prag nos queda.

### 00:15:23

Entonces simplemente es actualizarse. Ahora vamos directamente algo así como la práctica. Eh, no hace falta que armen los archivos a mano. Copien este, copian este pedido. Que bueno, yo acordo que les voy a dar la transcripción de esto y repositorio. Abren Cloud Code y e usen obviamente la carpeta desde el proyecto que estén trabajando y le pegan.

### 00:15:56

Esto les va a preguntar qué quieren que sea verdad al terminal. ¿Qué con? Perdón, disculpen, se me lenguó la traba. Les va a preguntar qué quieren que sea verdad al terminar y con eso se arma todo directamente. Sí, es bastante sencillo. Eh, todo esto se los voy a dar, pero me refiero que de nuevo entiendan, es una instrucción muy sencilla para empezar a trabajar este eh de manera cómoda.

### 00:16:21

Esto a ustedes no les va a sumar laburo en el día a día. de esto es algo que van a hacer una vez y ya queda. Y de nuevo, muy recomendado. Luego eh esto va a ser como una mini tarea. Quiero que peguen esto y después hagan esto a modo prueba de fuego. Cierran todo el chat con el que están trabajando.

### 00:16:46

Sí. Eh, abren un chat nuevo y le preguntan en qué estamos, qué sigue y qué no puedes hacer sin que yo te dé el okay. Si contesta bien, ya no dependen de ningún chat y si adivina, no lo corrija en el chat, corrigen el archivo, pero bueno, eso no va a pasar. Cuando me refiero que abren un chat nuevo, me refiero que abran un chat nuevo en la carpeta del mismo proyecto en el que están porque si no no va a encontrar el start here este y no tiene sentido,

### 00:17:15

no me refiero que ha un chat nuevo en la misma carpeta y de esa manera van a notar que se retoma inmediatamente y tiene todo el contexto eh guardado. ¿Sí? Entonces, a modo de de tarea es armar el Prag en un proyecto y hacer la prueba del chat nuevo. Antes de terminar algunos detalles, uy, disculpen, tiré mi mouse.

### 00:17:48

Qué quilombo de cables que tengo quear, disculp. Ahí está. Bueno, este les estaba Endo de dise un segundo. Eh, vamos a entonces le voy a pasar un repositorio que tiene todo armado. Ustedes van a pegar este prompt que igual se lo voy a dar en el repositorio, van a tenerlo en la descripción. Este, se lo van a pegar al chat del que ya están trabajando en su chat de confianza, en el chat en el número uno de ese proyecto, eh, que se debería ser si están trabajando con la metodología que venimos desarrollando,

### 00:18:21

su director y le van a dar eh todo el sistema de Prag. Sí, este es básicamente una base de datos eh indexada, por eso llama PR, es un pseudo rag para los que entienden un poquito del tema. Eh, ¿qué es importante de del que la manera en la que van a estar guardadas las cosas en esa carpeta es está optimizado para que lo busque una propia inteligencia artificial?

### 00:18:53

igual que nuestro segundo cerebro que lo armamos para que lo pueda leer la guía y tenga el contexto de todo lo que a nosotros nos interesa, nuestra forma de trabajar y demás. Esto sería ideal que se lo pasen también al repo un cerebro y le digan, "Bueno, mira, hoy vamos a incorporar esto para trabajar eh porque no eh vamos a sumarlo a nuestras herramientas y metodologías y le dan el link del repo del segundo cerebro,

### 00:19:17

pero también van a pegarle el prompt al al chat principal de cada proyecto con el que están trabajando para que eh este tenga acceso a esta nueva eh base de datos, digamos. Es como que lo que vamos haciendo es e dándole las capacidades que todavía no tiene eh clot en general, que es esta memoria persistente. Esto es como si hiciéramos que un chat se propagara en la eternidad, digamos, y no tenemos que estar renegando con contexto y con algunas niedades.

### 00:19:53

También es interesante y creo que lo más importante de esto es que queda una de las carpetas, uno de los archivos más importantes que tiene el paraje es el de decisiones, porque este cada cosita que nosotros decidimos queda grabada en piedra. ¿Okay? Si nosotros estamos, le dijimos tres veces eh al modelo que eh nosotros ponemos los testimonios y que los testimonios que le estamos dando son reales, lo sacamos de tal lado, ta ta ta ta ta ta, y siempre tengo que estar convenciéndolo o lo que sea,

### 00:20:25

si ya está en el Praje es como que ya queda eh esa instrucción guardada. lo mismo con cualquier otra metodología de trabajo o correcciones constantes que suelen hacer sobre landing, por ejemplo, o no sé, la manera en la que le gusta testear los productos, un montón de cosas. Eh, es es darle una persistencia eh permanente a nuestro chat.

### 00:20:53

Es muy sencillo de aplicar. M. Y nada, es el el propio PR ya cuando queda guardado eh es como que se mantiene solo. Así que esto lo van a hacer una sola vez. Les va a tomar 5 minutos entre ir al repositorio, bajarlo y pegar lo que tienen que pegar y responder las preguntas que les va a hacer y ya está.

### 00:21:18

Así que recuerden de tarea es simplemente agarrar y armar el Prage en un proyecto y hacer la prueba en un chat nuevo para validar que continúa de la misma manera, es decir, de forma persistente. Bueno, hasta acá vamos a ver hoy porque también quiero tener las cosas concisas y no darles mucho relleno para que vayan y apliquen eh directamente esto.
