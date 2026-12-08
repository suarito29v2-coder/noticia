# UTEQ Noticias

Aplicación Android en Kotlin para consultar noticias institucionales, videos de YouTube y revistas mensuales de la Universidad Técnica Estatal de Quevedo. Al iniciar se abre Noticias. La barra inferior permite cambiar de sección.

## Abrir y compilar

1. Abre en Android Studio la carpeta que contiene `settings.gradle.kts`.
2. Selecciona JDK 21 para Gradle. Instala Android SDK Platform 36 y Build-Tools 36.0.0. La app requiere Android 8.0 (API 26) o superior.
3. Conserva el `local.properties` del proyecto configurado. En otra instalación, añade `SUPABASE_URL` y `SUPABASE_KEY` al archivo local con la URL del proyecto y su clave pública Publishable o anon. Usa `local.properties.example` como referencia. El archivo local está excluido en `.gitignore`.
4. Sincroniza Gradle y ejecuta `app` en un dispositivo con Internet. Para generar el APK de depuración desde PowerShell, ejecuta `.\gradlew.bat :app:assembleDebug`. En macOS o Linux usa `./gradlew :app:assembleDebug`. El APK queda en `app/build/outputs/apk/debug/app-debug.apk`.

Gradle Wrapper 8.13, AGP 8.13.2, Kotlin 2.3.20 y las dependencias de Supabase del proyecto se mantienen. Gradle puede ejecutarse con JDK 21 y la aplicación conserva el objetivo de bytecode JVM 17.

## Preparar Supabase

La app se conecta a una instancia existente o a una nueva. Para una instancia vacía, ejecuta [01_schema.sql](supabase/01_schema.sql) y después [02_security.sql](supabase/02_security.sql) en el editor SQL de Supabase. Mantén habilitada la Data API con el esquema `public` y carga publicaciones reales en las tres tablas. En una instancia existente con el esquema y las políticas ya instalados, conserva su configuración.

Usa la URL base HTTPS y una clave pública Publishable o anon. Android incluye esa clave pública en el APK, por lo que la lectura y la protección ante escrituras dependen de los permisos y políticas RLS de Supabase. El código Gradle rechaza las claves de servidor. Configura los valores reales únicamente en tu archivo local.

## Pantallas y datos

Cada sección muestra hasta diez registros reales mediante el SDK de Supabase para Kotlin y `PublicacionesRepository`. PostgREST ordena noticias y videos por fecha descendente y revistas por año y mes descendentes. El ID descendente resuelve empates. Las consultas se ejecutan en corrutinas fuera del hilo principal.

Los tres diseños XML usan filas de `ListView` con adaptadores independientes basados en `BaseAdapter` y `ViewHolder`. Glide carga las portadas y muestra un recurso local si falla. Las noticias y los PDF se abren en el navegador. Los videos se abren desde su portada o enlace con `Intent.ACTION_VIEW`. La cabecera usa el [logotipo publicado por la UTEQ](https://www.uteq.edu.ec/assets/img/logo-grd_.webp).

## Verificación manual

- Abre cada opción de la barra inferior y desplaza su lista. En Logcat, filtra por `tag:UTEQSupabase` para comprobar el número de registros recuperados por sección.
- Comprueba la apertura del artículo, del video desde la portada y el enlace, y del PDF. Vuelve con Atrás para revisar la lista.
- Desconecta Internet, cambia de sección y comprueba el mensaje. Restablece Internet y pulsa **Reintentar**.
- Si una consulta devuelve cero filas visibles para la clave pública, la app muestra un mensaje de lista vacía.

## Validación de la entrega

En el emulador se comprobó que las tres secciones presentan un ListView y reciben diez registros de Supabase cada una. Se revisaron las portadas, la apertura de publicaciones externas y el mensaje sin Internet. Al restablecer la conexión, Reintentar volvió a cargar Noticias.

El APK de prueba se empaquetó con Gradle y JDK 21. El sandbox devolvió un error de acceso al cerrar archivos usados por Javac. Gradle reutilizó la clase BuildConfig generada para completar el empaquetado. Para actualizar la instalación del emulador se utilizó su firma de depuración habitual.
