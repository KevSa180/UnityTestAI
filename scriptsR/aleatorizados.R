# Cargar librerías necesarias
library(dplyr)

# Datos base de métodos
datos <- data.frame(
  ID = 1:27,
  Metodo = c(
    "SwitchActiveInputMethod-CrossPlatformInputManager",
    "Generate-TerrainGenerator",
    "DirectionFromStart,MovingPlatform",
    "SetupTile-Tile",
    "RunMainGameLoopAsync-StageManager",
    "ToColor(HsbColor hsbColor)  - HsbColor",
    "GetBoard(Point, IEnumerable<Node>, IEnumerable<Arc>, IEnumerable<Field>, IEnumerable<Field>)-BoardPrinter",
    "NextIndex(int start, int box)-DistanceScore",
    "ApplyMainPattern()-Chunk",
    "CreateMeshData()-Chunk",
    "Tick()-GameSystem",
    "Update(int ball),BallSystem",
    "CheckValidSettings()-GameSettings",
    "Update()-GameLogic",
    "OnGUI()-GameSettingsWindow",
    "Index(int X, int Y)-TileManager",
    "AILogic()-AI",
    "FindMatchesAndCollapse-ShapesManager",
    "GetPotentialMatches-Utilities",
    "OnUpdate(ref SystemState state)-GamePanelUIPresentationSystem ",
    "GetInputActions(int playerIndex, out Vector2 moveInput, out bool actionPressed),PaddleInputPollSystem",
    "toggleAudioSources()-ToggleSceneAudio",
    "changeScene(int numEscena)-UserGuidePlayer",
    "GetFormattedText-IntCounterTextUI",
    "Awake-SaveGameAuto",
    "UpdateOverlapEvents-EntityPhysics",
    "InitializeWaypoints(State st)-GhostMove"
  )
)

# -------------------------------------------------------------
# Si necesitas clasificar complejidad ciclomatica, aquí iría:
# datos$Complejidad <- ifelse(datos$CC <= 10, "Baja", "Moderada")
# -------------------------------------------------------------

# Modelos de lenguaje (LLMs)
llms <- c("ChatGPT", "Claude", "Ollama")

# Modelos de lenguaje (LLMs)
contexto <- c("optimizado", "full")

# Expandir por bloques de contexto
datos_bloques <- datos[rep(1:nrow(datos), each = length(contexto)), ]
datos_bloques$contexto <- rep(contexto, times = nrow(datos))

# Expandir por cada LLM (ahora hay Método × contexto × LLM)
tratamientos <- datos_bloques[rep(1:nrow(datos_bloques), each = length(llms)), c("Metodo", "contexto")]
tratamientos$LLM <- rep(llms, times = nrow(datos_bloques))


# Aleatorizar tratamientos
set.seed(123)   # opcional para reproducibilidad
tratamientos_random2 <- tratamientos %>% sample_frac()

# Mostrar resultado
print(tratamientos_random2)



# Previamente se instala y llama al paquete "xlsx"
install.packages("xlsx")
library(xlsx)

# Luego escribimos el siguiente comando:
setwd("C:/PERSONAL/CURSOS/2026/VIE/IAutoTest/EXPERIMENTO")
write.xlsx(tratamientos_random2, "tratamientos_random2.xlsx")

