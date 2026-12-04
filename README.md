# Reto Gestion de Productos

En este repositorio deje el ejercicio de procedimientos almacenados en MySQL para manejar los productos de una tienda.

## Que hace el script

El archivo `reto_gestion_productos.sql` crea la base de datos `tienda_productos`, la tabla `productos` y tres procedimientos:

1. **insertar_producto**: guarda un producto nuevo con su nombre, precio y stock.
2. **actualizar_precio_producto**: cambia el precio de un producto buscando por su id.
3. **productos_bajo_stock**: muestra los productos que tienen menos unidades que el numero que uno le pase.

Al final del archivo tambien deje los `CALL` de ejemplo para probarlos.

## Diagrama

![Diagrama](diagrama.png)

## Como usarlo

1. Abrir `reto_gestion_productos.sql` en MySQL Workbench.
2. Ejecutar todo el archivo con el rayo para crear la base de datos, los procedimientos y ver las pruebas.
