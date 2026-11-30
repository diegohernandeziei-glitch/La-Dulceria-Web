create schema IF not exists dulceria;

set
  search_path to dulceria;

create table categorias (
  id_categoria SERIAL primary key,
  nombre VARCHAR(80) not null unique,
  slug VARCHAR(80) not null unique,
  activa BOOLEAN not null default true,
  creado_en TIMESTAMP not null default CURRENT_TIMESTAMP
);

create table tipos_cliente (
  id_tipo_cliente SERIAL primary key,
  nombre VARCHAR(80) not null unique,
  requiere_tipo_negocio BOOLEAN not null default false,
  requiere_evento_presupuesto BOOLEAN not null default false
);

create table productos (
  id_producto SERIAL primary key,
  id_categoria INT not null references categorias (id_categoria) on delete RESTRICT,
  nombre VARCHAR(180) not null,
  presentacion VARCHAR(120) not null,
  disponible BOOLEAN not null default true,
  creado_en TIMESTAMP not null default CURRENT_TIMESTAMP,
  constraint uq_producto_categoria unique (id_categoria, nombre, presentacion)
);

create table solicitudes_cotizacion (
  id_solicitud SERIAL primary key,
  id_tipo_cliente INT not null references tipos_cliente (id_tipo_cliente),
  nombre_cliente VARCHAR(140) not null,
  telefono_cliente VARCHAR(30) not null,
  correo_cliente VARCHAR(140),
  ciudad VARCHAR(100) not null,
  tipo_negocio VARCHAR(120),
  presupuesto_estimado VARCHAR(80),
  cantidad_referencia VARCHAR(80),
  observaciones TEXT,
  canal_destino VARCHAR(40) not null default 'WhatsApp',
  telefono_destino VARCHAR(20) not null default '3226459435',
  estado VARCHAR(30) not null default 'Generada',
  creado_en TIMESTAMP not null default CURRENT_TIMESTAMP
);

create table detalle_cotizacion (
  id_detalle SERIAL primary key,
  id_solicitud INT not null references solicitudes_cotizacion (id_solicitud) on delete CASCADE,
  id_producto INT not null references productos (id_producto) on delete RESTRICT,
  cantidad INT not null check (cantidad > 0)
);