# Guión de Explicación Práctica: App "Random Pokedex" con BLoC

*Nota para el expositor: Este guión está diseñado para explicar directamente el código y la implementación práctica de la aplicación durante la exposición, asumiendo que el marco teórico general del patrón BLoC ya fue discutido previamente.*

---

## 1. Demostración Rápida de la App
"Para mostrar cómo funciona BLoC en la vida real, hemos construido esta aplicación llamada **Random Pokedex**.
*(Mostrar la pantalla funcionando)*
Como pueden ver, la aplicación inicia con un mensaje. Al presionar el botón de búsqueda, la pantalla cambia a un estado de 'carga' y, finalmente, se conecta a la PokeAPI en internet para mostrarnos la imagen y los datos de un Pokémon aleatorio. 

Ahora vamos a ver el código detrás de esto y cómo organizamos la lógica usando `flutter_bloc` sin tocar un solo `setState`."

## 2. Los Eventos (`pokemon_event.dart`)
"Empecemos por lo que desencadena todo: los **Eventos**. 
*(Mostrar el archivo `pokemon_event.dart`)*
Aquí definimos todas las acciones que el usuario puede realizar. En nuestra app, creamos una clase abstracta `PokemonEvent` y de ella hereda nuestro único evento: `GetRandomPokemon`. Esto es simplemente la representación en código de 'presionar el botón buscar'."

## 3. Los Estados (`pokemon_state.dart`)
"El segundo pilar son los **Estados**, que definen qué debe mostrar la pantalla.
*(Mostrar el archivo `pokemon_state.dart`)*
Como estamos pidiendo datos a internet (una petición asíncrona), definimos cuatro estados fundamentales:
1.  **`PokemonInitial`**: Cuando la app recién se abre.
2.  **`PokemonLoading`**: Para mostrar la animación del círculo cargando.
3.  **`PokemonLoaded`**: Que contiene adentro la información del Pokémon listo para mostrarse.
4.  **`PokemonError`**: En caso de que falle la conexión a internet.

Usamos la librería `equatable` para que BLoC sepa diferenciar exactamente cuándo un estado cambia y cuándo debe repintar la pantalla."

## 4. El Cerebro: El BLoC (`pokemon_bloc.dart`)
"Ahora, ¿cómo pasamos del evento al estado? Ahí entra el **BLoC**.
*(Mostrar el archivo `pokemon_bloc.dart`)*
El `PokemonBloc` inicializa en el estado `PokemonInitial`. Luego, usamos la función `on<GetRandomPokemon>` para decirle: *'Cuando el usuario presione el botón, haz esto'*...
1. Primero, emite (`emit`) el estado `PokemonLoading`.
2. Luego, pide al repositorio (que se conecta a internet) un Pokémon aleatorio.
3. Si todo sale bien, emite (`emit`) el estado `PokemonLoaded` con la información.
4. Si hay un fallo de red, es capturado por el bloque `catch` y emite un `PokemonError`."

## 5. La Interfaz Conectada (`pokemon_page.dart` y `main.dart`)
"Finalmente, ¿cómo se entera la pantalla de estos cambios?
*(Mostrar el archivo `main.dart`)*
En la raíz de la app usamos un **`BlocProvider`**. Este widget es el encargado de inyectar e inicializar nuestro `PokemonBloc` para que toda la aplicación pueda acceder a él.

*(Mostrar el archivo `pokemon_page.dart`)*
Y en nuestra interfaz, usamos el widget mágico **`BlocBuilder`**. En lugar de refrescar toda la pantalla, el `BlocBuilder` escucha los cambios y pregunta:
- *¿El estado es Initial?* Muestro el texto de bienvenida.
- *¿El estado es Loading?* Muestro el indicador de carga.
- *¿El estado es Loaded?* Dibujo la tarjeta con el Pokémon.

Y para enviar el evento, en el `onPressed` de nuestro botón simplemente escribimos:
`context.read<PokemonBloc>().add(GetRandomPokemon());`"

## 6. Conclusión de la Implementación
"Como pueden ver en este ejemplo, la lógica de negocio (pedir el Pokémon y manejar errores) está 100% aislada en el archivo BLoC, y nuestra vista simplemente reacciona dibujando lo que el estado le ordene. Esto hace que nuestro código sea muy limpio, predecible y fácil de mantener."
