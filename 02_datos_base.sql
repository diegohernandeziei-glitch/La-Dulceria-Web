SET search_path TO dulceria;

INSERT INTO categorias (nombre, slug) VALUES
    ('Gomas', 'gomas'),
    ('Bombones', 'bombones'),
    ('Snack (Paquetería)', 'snack-paqueteria'),
    ('Bebidas', 'bebidas'),
    ('Chocolates', 'chocolates'),
    ('Estuches', 'estuches'),
    ('Confites', 'confites')
ON CONFLICT (slug) DO NOTHING;

INSERT INTO tipos_cliente (nombre, requiere_tipo_negocio, requiere_evento_presupuesto) VALUES
    ('Mayorista', TRUE, FALSE),
    ('Anchetería', FALSE, TRUE),
    ('Fiestas', FALSE, TRUE),
    ('Reuniones', FALSE, TRUE),
    ('Souvenirs / Recordatorios', FALSE, TRUE),
    ('Detalles / Obsequios', FALSE, TRUE)
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO productos (id_categoria, nombre, presentacion)
SELECT c.id_categoria, v.nombre, v.presentacion
FROM (
    VALUES
        ('gomas', 'Gomitas Trululu Sabores Surtidos (Súper)', 'Display x 12 Unidades'),
        ('gomas', 'Gomitas Grissly Ositos Clásicos (Colombina)', 'Paquete x 24 Bolsitas'),
        ('bombones', 'Bon Bon Bum Rojo Fresa Clásico (Colombina)', 'Bolsa x 24 Unidades'),
        ('bombones', 'Bombón Pin Pop Surtido Frutas (Aldor)', 'Bolsa x 24 Unidades'),
        ('snack-paqueteria', 'De Todito BBQ (Frito Lay)', 'Paca x 12 Paquetes'),
        ('snack-paqueteria', 'Chocoramo Tradicional Individual (Ramo)', 'Paquete x 20 Unidades'),
        ('bebidas', 'Jugo Hit Caja 200 ml Mora (Postobón)', 'Paca x 24 Unidades'),
        ('bebidas', 'Pony Malta Personal 330 ml PET (Bavaria)', 'Paca x 24 Unidades'),
        ('chocolates', 'Chocolatina Jet Clásica 12g (Nacional de Chocolates)', 'Caja Display x 24 Unidades'),
        ('chocolates', 'Bombones Bianchi Surtidos (Colombina)', 'Bolsa x 30 Unidades'),
        ('estuches', 'Estuche Ferrero Rocher T16 (16 Bombones)', 'Estuche Acrílico Dorado'),
        ('estuches', 'Estuche Anchetero Ejecutivo (12 Productos + Bebida)', 'Canasta/Caja de Regalo'),
        ('confites', 'Caramelo Coffe Delight Clásico (Colombina)', 'Bolsa x 100 Unidades'),
        ('confites', 'Frunas Masticables Surtidas (Aldor)', 'Bolsa x 50 Unidades')
) AS v(slug_cat, nombre, presentacion)
JOIN categorias c ON c.slug = v.slug_cat
ON CONFLICT (id_categoria, nombre, presentacion) DO NOTHING;