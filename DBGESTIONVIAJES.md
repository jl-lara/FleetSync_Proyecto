# DBGESTIONVIAJES

Reviewed: No

# Diagrama ER y Diseño de la Base de Datos

Se diseñó un esquema relacional normalizado de 5 tablas para el sistema FleetSync:

- **usuario:** Almacena la información de los clientes (con restricción `UNIQUE` en email).
- **rutas:** Contiene coordenadas de origen y destino almacenadas en formato `DECIMAL(10, 7)` para alta precisión geográfica.
- **vehiculo:** Registra la flota disponible. Se utiliza un `ENUM` para el estado ('activo', 'mantenimiento', 'baja') y optimizar el almacenamiento.
- **conductor:** Asigna un chofer a un vehículo mediante una llave foránea (`vehiculo_id`), la cual utiliza `ON DELETE SET NULL` para no perder el historial del conductor si el vehículo es dado de baja.
- **viaje:** Tabla transaccional que une al usuario, la ruta y el conductor. Utiliza `ON DELETE CASCADE` para las referencias, asegurando la integridad referencial.

# Implementacion practica

Iniciamos el contenedor.

![image.png](image.png)

Error

El error ocurrio debido a que el puerto ya estaba ocupado. Se soluciono cambiando el puerto en el .yml

![image.png](image%201.png)

Reiniciamos el contenedor

![image.png](image%202.png)

Instalamos dependencias

![image.png](image%203.png)

Cargamos los datos del script

![image.png](image%204.png)

Ahora creamos el respaldo 

![image.png](image%205.png)

Vamos a borrar una tabla. Primero entramos a la base de datos.

![image.png](image%206.png)

La borramos

![image.png](image%207.png)

Realizamos el backup.

![image.png](image%208.png)

![image.png](image%209.png)

# Conclusión Técnica y Escalabilidad

**¿Qué aprendí sobre la relación entre Docker, BD y Scripts?**
Comprendí que Docker proporciona un entorno aislado y reproducible. Los scripts (como Python) actúan como orquestadores externos que pueden interactuar con este entorno (vía puertos o comandos directos) para automatizar el ciclo de vida de los datos, desde la inyección masiva (para pruebas de estrés) hasta las políticas de retención.

**¿Cómo cambiaría el diseño o script si el sistema escalara a entornos profesionales?**
En un entorno de alta demanda real, no mantendría la base de datos en un contenedor local. Migraría a un servicio administrado en la nube (como AWS RDS o Google Cloud SQL) para delegar la alta disponibilidad y las réplicas de lectura. En cuanto al script de respaldo, en lugar de guardar los archivos `.sql` en el disco local (`./respaldos`), utilizaría una librería como `boto3` para comprimir el archivo y enviarlo directamente a un almacenamiento de objetos (como Amazon S3), aplicando allí las políticas del ciclo de vida (Glacier) para retención a largo plazo y verdadera prevención de pérdida de datos ante fallos físicos del servidor.