-- ==============================================================================
-- 🌌 JARVIS-COSMIC-BRAIN - RELATIONAL-VECTOR HYBRID SCHEMA (v2026.11)
-- Implements: ADR-007 (Podded HNSW Indexing for Extreme FinOps Limits)
-- Target: PostgreSQL 16 + pgvector (768 Dimensions)
-- ==============================================================================

-- 1. Inicialización de Extensiones de Alta Dimensionalidad
CREATE EXTENSION IF NOT EXISTS vector;

-- 2. Enumeraciones Estructurales para el Análisis de Escalas
CREATE TYPE dataset_scale AS ENUM ('BIOLOGICAL_CONNECTOME', 'ASTROPHYSICAL_COSMIC_WEB');

-- 3. Tabla Maestra Relacional-Vectorial de Estructuras Topológicas
CREATE TABLE IF NOT EXISTS topological_nodes (
    id BIGSERIAL PRIMARY KEY,
    scale_type dataset_scale NOT NULL,
    coordinate_x DOUBLE PRECISION NOT NULL,
    coordinate_y DOUBLE PRECISION NOT NULL,
    coordinate_z DOUBLE PRECISION NOT NULL,
    sha256_integrity_hash CHAR(64) NOT NULL,
    hausdorff_dimension_local REAL,           
    semantic_embedding vector(768),          
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- 4. Optimización FinOps Extrema: Índice HNSW Podado (ADR-007)
CREATE INDEX IF NOT EXISTS idx_topological_nodes_hnsw_podded 
ON topological_nodes 
USING hnsw (semantic_embedding vector_cosine_ops) 
WITH (m = 8, ef_construction = 16);

-- 5. Índices Relacionales Complementarios B-Tree para Filtros Estáticos Rápidos
CREATE INDEX IF NOT EXISTS idx_nodes_scale_integrity 
ON topological_nodes (scale_type, sha256_integrity_hash);

