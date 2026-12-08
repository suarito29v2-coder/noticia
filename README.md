UTEQ Noticias — Aplicación Android
Aplicación móvil nativa desarrollada en Kotlin para consultar noticias institucionales, videos de resúmenes semanales y revistas mensuales de la Universidad Técnica Estatal de Quevedo (UTEQ). Utiliza el SDK de Supabase para Kotlin, listas personalizadas e imágenes cargadas mediante Glide.
Capturas de referencia de las interfaces
Las siguientes imágenes muestran los diseños de referencia de las tres secciones.
Noticias institucionales	Resúmenes semanales	Revistas mensuales
<img src="docs/capturas/noticias.webp" width="260" alt="Pantalla de noticias institucionales">	<img src="docs/capturas/videos.webp" width="260" alt="Pantalla de videos de YouTube">	<img src="docs/capturas/revistas.webp" width="260" alt="Pantalla de revistas mensuales">


Funcionalidades
- Noticias: últimas diez publicaciones, con categoría, título, imagen, fecha y enlace al artículo.
- Videos: últimos diez resúmenes semanales, con título, portada, fecha y enlace a YouTube.
- Revistas: últimas diez ediciones mensuales, con portada, año, mes y enlace al PDF.
- Navegación mediante barra inferior; Noticias es la pantalla inicial.
- Apertura de enlaces externos mediante Intent.ACTION_VIEW.
- Mensajes de error, listas vacías y opción de reintentar la carga.
Tecnologías y requisitos
Componente	Versión o tecnología
Lenguaje	Kotlin 2.3.20
Android mínimo	Android 8.0 (API 26)
Android SDK Platform	36
Build-Tools	36.0.0
JDK para Gradle	21
Bytecode JVM	17
Gradle Wrapper	8.13
Android Gradle Plugin	8.13.2
Base de datos y API	Supabase / PostgREST
Interfaces	XML, ListView, BaseAdapter y ViewHolder
Imágenes	Glide
Consultas asíncronas	Corrutinas de Kotlin


Instalación y configuración
1. Abrir el proyecto
Abre en Android Studio la carpeta que contiene settings.gradle.kts. Selecciona JDK 21 para Gradle e instala Android SDK Platform 36 y Build-Tools 36.0.0.
2. Preparar Supabase
Para una instancia vacía, ejecuta en el SQL Editor de Supabase los siguientes archivos, en orden:
1. [01_schema.sql](supabase/01_schema.sql): estructura de las tablas.
2. [02_security.sql](supabase/02_security.sql): permisos y políticas de seguridad.
Mantén habilitada la Data API para el esquema public y carga publicaciones reales en las tres tablas. Si la instancia existente ya tiene el esquema y las políticas configurados, conserva su configuración.
3. Configurar la conexión
Conserva el archivo local.properties de tu instalación. Añade los valores reales de tu proyecto de Supabase, siguiendo local.properties.example:
SUPABASE_URL=https://TU_PROYECTO.supabase.co
SUPABASE_KEY=TU_CLAVE_PUBLICA
Utiliza únicamente una clave pública Publishable o anon. No uses claves secretas ni service_role. El archivo local está excluido mediante .gitignore. La clave pública se incluye en el APK; la protección de los datos depende de los permisos y políticas RLS de Supabase. El código Gradle rechaza las claves de servidor.
4. Compilar y ejecutar
Sincroniza Gradle y ejecuta el módulo app en un dispositivo o emulador con conexión a Internet.

Para generar el APK de depuración desde Windows PowerShell:
.\gradlew.bat :app:assembleDebug
En macOS o Linux:
./gradlew :app:assembleDebug
Ruta del APK generado:
app/build/outputs/apk/debug/app-debug.apk
Implementación y acceso a datos
Las tres secciones consultan hasta diez registros reales mediante el SDK de Supabase para Kotlin y PublicacionesRepository. PostgREST ordena las noticias y los videos por fecha descendente, y las revistas por año y mes descendentes. El ID descendente resuelve los empates. Las consultas se realizan mediante corrutinas fuera del hilo principal.

Cada sección utiliza un ListView con filas XML y adaptadores independientes basados en BaseAdapter y ViewHolder. Glide carga las imágenes y muestra un recurso local cuando la carga falla. Los artículos y PDF se abren en el navegador; los videos se abren desde su portada o enlace mediante un Intent.

La cabecera utiliza el logotipo publicado por la UTEQ.
Verificación manual
- Abrir las tres secciones y desplazar cada lista.
- Filtrar Logcat con tag:UTEQSupabase para comprobar el número de registros recuperados.
- Abrir un artículo, un video desde su portada y enlace, y una revista PDF.
- Volver con Atrás y comprobar la navegación.
- Desconectar Internet, cambiar de sección y verificar el mensaje de error.
- Restablecer Internet y pulsar Reintentar.
- Comprobar el mensaje de lista vacía cuando una consulta no devuelve filas visibles para la clave pública.
Validación de la entrega
Según las pruebas reportadas del proyecto, las tres secciones presentaron un ListView y recibieron diez registros de Supabase cada una. Se revisaron las portadas, la apertura de publicaciones externas y el mensaje sin Internet. Al restablecer la conexión, Reintentar volvió a cargar Noticias.

El APK de prueba se empaquetó con Gradle y JDK 21. Durante el proceso se reportó un error de acceso al cerrar archivos utilizados por Javac; Gradle reutilizó la clase BuildConfig generada para completar el empaquetado. Para actualizar la instalación del emulador se utilizó la firma de depuración habitual. Se recomienda comprobar también una compilación limpia antes de la entrega final.
