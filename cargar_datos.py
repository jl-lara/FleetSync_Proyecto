#!/usr/bin/env python3
"""Genera N registros aleatorios en DBGESTIONVIAJES usando Faker + Geopy"""

import mysql.connector
from faker import Faker
from geopy.geocoders import Nominatim
import random
import time
from datetime import timedelta

# 🔧 CONFIGURACIÓN
NUM_REGISTROS = 50  # ⬅️ CAMBIA ESTE VALOR PARA LA CANTIDAD DE VIAJES/RUTAS
DB_CONFIG = {
    "host": "localhost",
    "user": "admin",
    "password": "adminpass",
    "database": "DBGESTIONVIAJES",
    "port": 3307  # ⬅️ Agrega esta línea
}

fake = Faker('es_ES')
geolocator = Nominatim(user_agent="gestion_viajes_edu/1.0")

CIUDADES = [
    "Madrid, España", "Barcelona, España", "Valencia, España", "Sevilla, España",
    "Ciudad de México, México", "Guadalajara, México", "Buenos Aires, Argentina",
    "Lima, Perú", "Bogotá, Colombia", "Santiago, Chile"
]

# 🌍 Cache de coordenadas
coord_cache = {}
for ciudad in CIUDADES:
    try:
        loc = geolocator.geocode(ciudad)
        if loc:
            coord_cache[ciudad] = (loc.latitude, loc.longitude)
        time.sleep(1.2)  # Respetar límites de Nominatim
    except Exception as e:
        print(f"⚠️ No se pudo geocodificar {ciudad}: {e}")

print(f"🌍 Coordenadas obtenidas para {len(coord_cache)} ciudades únicas.")

conn = mysql.connector.connect(**DB_CONFIG)
cursor = conn.cursor()

try:
    # 🚗 1️⃣ Generar Vehículos (10 registros)
    vehiculos_ids = []
    for _ in range(10):
        placa = fake.bothify(text='???-####', letters='ABCDEFGHIJKLMNOPQRSTUVWXYZ')
        marca = random.choice(['Ford', 'Mercedes-Benz', 'Volvo', 'Scania', 'Volkswagen'])
        modelo = str(fake.year())
        capacidad = round(random.uniform(1000.0, 5000.0), 2)
        estado = random.choice(['activo', 'activo', 'activo', 'mantenimiento']) # Más prob. de que esté activo
        
        cursor.execute(
            "INSERT INTO vehiculo (placa, marca, modelo, capacidad_kg, estado) VALUES (%s, %s, %s, %s, %s)",
            (placa, marca, modelo, capacidad, estado)
        )
        vehiculos_ids.append(cursor.lastrowid)

    # 🧑‍✈️ 2️⃣ Generar Conductores (15 registros)
    conductores_ids = []
    for _ in range(15):
        nombre = fake.name()
        licencia = fake.bothify(text='LIC-########')
        telefono = fake.phone_number()
        # Asignar un vehículo aleatorio a la mayoría, algunos sin vehículo (None)
        vehiculo_id = random.choice(vehiculos_ids) if random.random() > 0.2 else None
        
        cursor.execute(
            "INSERT INTO conductor (nombre, licencia, telefono, vehiculo_id) VALUES (%s, %s, %s, %s)",
            (nombre, licencia, telefono, vehiculo_id)
        )
        conductores_ids.append(cursor.lastrowid)

    # 📦 3️⃣ Generar Usuarios, Rutas y Viajes
    for _ in range(NUM_REGISTROS):
        # Usuario
        cursor.execute(
            "INSERT INTO usuario (nombre, email, telefono) VALUES (%s, %s, %s)",
            (fake.name(), fake.email(), fake.phone_number())
        )
        usuario_id = cursor.lastrowid

        # Ruta
        c_origen = random.choice(list(coord_cache.keys()))
        c_destino = random.choice([c for c in coord_cache.keys() if c != c_origen])
        lat1, lon1 = coord_cache[c_origen]
        lat2, lon2 = coord_cache[c_destino]
        nombre_ruta = f"Ruta {c_origen.split(',')[0]} → {c_destino.split(',')[0]}"

        cursor.execute(
            "INSERT INTO rutas (nombre, origen_lat, origen_lon, destino_lat, destino_lon) VALUES (%s, %s, %s, %s, %s)",
            (nombre_ruta, lat1, lon1, lat2, lon2)
        )
        ruta_id = cursor.lastrowid

        # Viaje
        conductor_id = random.choice(conductores_ids)
        fecha_salida = fake.date_time_between(start_date='-6mo', end_date='now')
        fecha_llegada = fecha_salida + timedelta(days=random.randint(1, 7))
        estado_viaje = random.choice(['pendiente', 'en_curso', 'completado'])

        cursor.execute(
            "INSERT INTO viaje (usuario_id, ruta_id, conductor_id, fecha_salida, fecha_llegada, estado) VALUES (%s, %s, %s, %s, %s, %s)",
            (usuario_id, ruta_id, conductor_id, fecha_salida, fecha_llegada, estado_viaje)
        )

    conn.commit()
    print(f"✅ Se cargaron 10 vehículos, 15 conductores y {NUM_REGISTROS} viajes exitosamente en DBGESTIONVIAJES.")

except Exception as e:
    print(f"❌ Error al insertar: {e}")
    conn.rollback()
finally:
    cursor.close()
    conn.close()