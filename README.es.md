# 🌌 JARVIS-COSMIC-BRAIN (v2026.11)
### Framework de Ingesta Binaria, Machine Learning Geométrico y Optimización FinOps para el Análisis Comparativo Cerebro-Cosmos

[![Jarvis-CI](https://shields.io)](https://github.com)
[![License: MIT](https://shields.io)](https://opensource.org)
[![Bitwarden-Secured](https://shields.io)](https://bitwarden.com)

---

## 📌 1. Sinopsis de la Investigación (Tesis)
Este proyecto de Tesis de Grado en Ciencia de Datos desarrolla un modelo computacional, cuantitativo e híbrido diseñado para **demostrar y evaluar la correspondencia morfológica universal entre el Conectoma Humano Completo (Escala Biológica) y la Red Cósmica de Galaxias (Escala Astrofísica)**.

Expandiendo el hito espectral estático establecido por Vazza y Feletti (2020), este framework desplaza la estadística espacial clásica por el uso de **Redes Neuronales de Grafos (GNNs)** y análisis de **Dimensión Fractal de Hausdorff** en un espacio euclidiano 3D. Toda la infraestructura está diseñada bajo el estándar ético de **Soberanía de Datos** e implementa restricciones operativas extremas de eficiencia de hardware (**FinOps Edge Computing <1.5 GB de RAM Global** en entornos contenerizados locales sobre Ubuntu).

---

## 🛠️ 2. Arquitectura General del Sistema (Hybrid Data Pipeline)

El ecosistema opera mediante una línea de producción de datos desacoplada, políglota y orientada a eventos, organizada en un enfoque de **Embudo de Densidad Semántica** de alta resiliencia y aislamiento criptográfico:

```text
[Datasets Crudos (HCP / SDSS)]
│
▼
[CAPA 1: Ingesta Go (Arrow Streaming)] ──(Streaming Binario Zero-Copy)──> [CAPA 4: Spring Boot Backend]
│                                                                                 │
(Metadatos de Control)                                                    (Eventos Asíncronos)
▼                                                                                 ▼
[CAPA 2: PostgreSQL / pgvector (768d)] <──(Insert Embeddings)── [CAPA 3: Pipeline n8n]
```

### Resumen de la Infraestructura de Capas

| Capa | Componente Técnico | Rol en la Investigación | Restricción FinOps |
| :--- | :--- | :--- | :--- |
| **Capa 1** | Go 1.22 + Apache Arrow | Ingesta perimetral masiva de datasets (SDSS/HCP). Streaming binario *Zero-Copy* y firmado SHA-256. | **< 8 MB RAM** |
| **Capa 2** | PostgreSQL 16 + `pgvector` | Grafo de persistencia híbrida. Búsquedas de similitud mediante **Índice HNSW Podado** (768d). | **< 250 MB RAM** |
| **Capa 3** | n8n | Orquestador Lógico asíncrono de control de Jobs mediante JSON ligeros de metadatos. | **< 440 MB RAM** |
| **Capa 4** | Java Spring Boot 3.3 + Python | Core analítico de hilos acotados. Ejecución de scripts matemáticos fractales y entrenamiento de GNNs. | **< 700 MB RAM** |
| **Capa 5** | Gemini CLI + Obsidian | Asistencia autónoma mediante instrucciones `GEMINI.md` ejecutadas en la nube (`--code-execution`). | **0 MB (Cloud)** |

---

## 🔒 3. Gobernanza, Hardening y Gestión de Secretos (In-Memory)

Siguiendo las directrices internacionales de seguridad de la información (NIST SP 800-53 / OWASP ASVS) detalladas en los **ADRs 006 y 008**, el ecosistema implementa un blindaje de Conocimiento Cero (*Zero-Knowledge*):
* **Inyección Efímera de Secretos:** Se prohíbe la persistencia de credenciales en archivos de texto plano `.env` en el almacenamiento persistente. Las llaves se extraen en tiempo de ejecución vía **Bitwarden Secrets Manager (`bws`)**.
* **Aislamiento Volátil (ADR-006):** Los secretos residen únicamente en un sistema de archivos en memoria virtualizada **`tmpfs` (`/run/jarvis-secrets/`)** protegido con permisos `600`. Al leerse, el script de automatización ejecuta un borrado atómico inmediato (`rm -f`). Ante un reinicio del host, las credenciales se evaporan del hardware por diseño físico.

---

## 💻 4. Especificaciones de Monitoreo y Telemetría (ROI FinOps)

Para demostrar científicamente la viabilidad de la investigación bajo restricciones estrictas de hardware empresarial, el ecosistema integra una capa de observabilidad nativa:
* **Prometheus + cAdvisor:** Raspado de rendimiento en caliente cada 15 segundos leyendo directamente el vector del kernel `/sys/fs/cgroup` bajo cgroups v2.
* **Métrica de Éxito Auditada:** Consumo de hardware en reposo estable de **~1.1 GB de RAM Global**, manteniendo un margen seguro de contingencia por debajo del límite estricto de **<1.5 GB de RAM** establecido por las restricciones de la tesis.

---

## 📂 5. Estructura Recursiva del Repositorio

```text
jarvis-ecosystem/              📂 Raíz principal del proyecto (Tesis Doctoral)
├── .github/                   📂 Configuración de Gobierno y CI/CD
│   └── workflows/
│       └── deploy.yml         ⚙️ Pipeline automatizado de despliegue con inyección bws
├── backend-computacional/     📂 Capa de Control y Análisis (Java Spring Boot 3.3)
│   ├── src/                   ⚙️ ThreadPool y controladores reactivos WebClient
│   ├── fractal_analyzer.py    🐍 Algorítmica de Box-Counting lineal en Python
│   └── pom.xml
├── file-watcher-go/           📂 Demonio Perimeter-Edge en Go
│   ├── main.go                ⚙️ Streaming binario con Apache Arrow y FsNotify
│   └── go.mod
├── infraestructura/           📂 Scripts y Base de Datos Vectorial
│   ├── schema.sql             🏛️ Esquema relacional-vectorial (768d + Índice HNSW Podado)
│   └── docker-compose.yml     🐋 Orquestación de contenedores rígidos FinOps
├── telemetria/                📂 Configuración de Observabilidad y Métricas Activas
│   └── prometheus.yml         📊 Raspado de datos de cgroups v2 (cAdvisor, Spring, n8n)
├── deploy.sh                  🔒 Script híbrido de despliegue seguro (Lectura RAM tmpfs)
└── README.md                  📝 Documentación maestra institucional de la tesis
```

---

## 🚀 6. Instrucciones de Despliegue Seguro (Ubuntu Ready)

### Pasos Operativos Iniciales:

1. **Inicializar el entorno inyectando el token perimetral al búnker en RAM:**
   ```bash
   read -sp "Ingresá tu BWS_ACCESS_TOKEN: " MY_TOKEN && sudo mkdir -p /run/jarvis-secrets && echo "\$MY_TOKEN" | sudo tee /run/jarvis-secrets/.bws_token > /dev/null && sudo chmod 600 /run/jarvis-secrets/.bws_token && unset MY_TOKEN
   ```

2. **Ejecutar el script de orquestación automatizada:**
   ```bash
   sudo ./deploy.sh
   ```

3. **Inyectar el esquema relacional-vectorial en caliente (Hot-Mode):**
   ```bash
   docker exec -i jarvis-postgres psql -U jarvis_user -d jarvis_db < infraestructura/schema.sql
   ```
