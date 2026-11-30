SET search_path TO dulceria;

CREATE INDEX IF NOT EXISTS idx_productos_categoria_disponible
    ON productos (id_categoria, disponible);

CREATE INDEX IF NOT EXISTS idx_productos_nombre_busqueda
    ON productos USING gin (to_tsvector('spanish', nombre || ' ' || presentacion));

CREATE INDEX IF NOT EXISTS idx_solicitudes_tipo_fecha
    ON solicitudes_cotizacion (id_tipo_cliente, creado_en DESC);

CREATE INDEX IF NOT EXISTS idx_detalle_solicitud
    ON detalle_cotizacion (id_solicitud);

CREATE INDEX IF NOT EXISTS idx_detalle_producto
    ON detalle_cotizacion (id_producto);

    SET search_path TO dulceria;

CREATE OR REPLACE VIEW vw_catalogo_por_categoria AS
SELECT
    p.id_producto,
    c.nombre AS categoria,
    c.slug AS categoria_slug,
    p.nombre AS producto,
    p.presentacion,
    p.disponible
FROM productos p
INNER JOIN categorias c ON c.id_categoria = p.id_categoria
WHERE p.disponible = TRUE AND c.activa = TRUE
ORDER BY c.id_categoria, p.nombre;

CREATE OR REPLACE VIEW vw_resumen_cotizaciones AS
SELECT
    s.id_solicitud,
    s.creado_en,
    s.nombre_cliente,
    s.telefono_cliente,
    s.ciudad,
    tc.nombre AS tipo_cliente,
    COALESCE(s.tipo_negocio, 'No aplica') AS tipo_negocio,
    COALESCE(s.presupuesto_estimado, 'Por definir') AS presupuesto_estimado,
    COALESCE(s.cantidad_referencia, 'Por definir') AS cantidad_referencia,
    COUNT(d.id_detalle) AS referencias_distintas,
    COALESCE(SUM(d.cantidad), 0) AS total_unidades_solicitadas,
    s.estado,
    s.telefono_destino
FROM solicitudes_cotizacion s
INNER JOIN tipos_cliente tc ON tc.id_tipo_cliente = s.id_tipo_cliente
LEFT JOIN detalle_cotizacion d ON d.id_solicitud = s.id_solicitud
GROUP BY
    s.id_solicitud,
    s.creado_en,
    s.nombre_cliente,
    s.telefono_cliente,
    s.ciudad,
    tc.nombre,
    s.tipo_negocio,
    s.presupuesto_estimado,
    s.cantidad_referencia,
    s.estado,
    s.telefono_destino
ORDER BY s.creado_en DESC;