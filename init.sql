USE DBGESTIONVIAJES;

-- 1. Tabla de Usuarios (Clientes)
CREATE TABLE IF NOT EXISTS usuario (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telefono VARCHAR(20)
);

-- 2. Tabla de Rutas
CREATE TABLE IF NOT EXISTS rutas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    origen_lat DECIMAL(10, 7) NOT NULL,
    origen_lon DECIMAL(10, 7) NOT NULL,
    destino_lat DECIMAL(10, 7) NOT NULL,
    destino_lon DECIMAL(10, 7) NOT NULL
);

-- 3. Tabla de Vehículos (NUEVA)
CREATE TABLE IF NOT EXISTS vehiculo (
    id INT AUTO_INCREMENT PRIMARY KEY,
    placa VARCHAR(20) UNIQUE NOT NULL,
    marca VARCHAR(50) NOT NULL,
    modelo VARCHAR(50) NOT NULL,
    capacidad_kg DECIMAL(8, 2) NOT NULL,
    estado ENUM('activo', 'mantenimiento', 'baja') DEFAULT 'activo'
);

-- 4. Tabla de Conductores (NUEVA)
CREATE TABLE IF NOT EXISTS conductor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    licencia VARCHAR(50) UNIQUE NOT NULL,
    telefono VARCHAR(20),
    vehiculo_id INT,
    FOREIGN KEY (vehiculo_id) REFERENCES vehiculo(id) ON DELETE SET NULL
);

-- 5. Tabla de Viajes (MODIFICADA para incluir al conductor)
CREATE TABLE IF NOT EXISTS viaje (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    ruta_id INT NOT NULL,
    conductor_id INT NOT NULL, -- Nueva relación
    fecha_salida DATETIME NOT NULL,
    fecha_llegada DATETIME,
    estado ENUM('pendiente', 'en_curso', 'completado') DEFAULT 'pendiente',
    FOREIGN KEY (usuario_id) REFERENCES usuario(id) ON DELETE CASCADE,
    FOREIGN KEY (ruta_id) REFERENCES rutas(id) ON DELETE CASCADE,
    FOREIGN KEY (conductor_id) REFERENCES conductor(id) ON DELETE CASCADE
);