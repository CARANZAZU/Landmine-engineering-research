# Landmine-engineering-research
This repository contains the data used in the code and in the experiments performed in the Classification Of Explosive Artifacts Using Multi-Agent Systems research. Each sensor modality – RGB, Infrared/Thermal (IR) and Ground Penetrating Radar (GPR) – is processed by a specialized agent.

## Updated sensor datasets

The four datasets contain **8,838 files**. All images, annotations, caches, and original training/validation/test folders are preserved. Archives contain a top-level folder matching the sensor name.

| Sensor | Files | ZIP size (bytes) | Download files |
|---|---:|---:|---|
| GPR_IMAGES | 2,958 | 79,003,862 | `GPR_IMAGES.zip` |
| IR_IMAGES | 1,960 | 210,341,609 | `IR_IMAGES.zip` |
| RGB_IMAGES | 1,960 | 5,607,601,857 | `RGB_IMAGES.zip.001`, `RGB_IMAGES.zip.002`, `RGB_IMAGES.zip.003`, `RGB_IMAGES.zip.004` |
| THERMAL_IMAGES | 1,960 | 4,743,224,781 | `THERMAL_IMAGES.zip.001`, `THERMAL_IMAGES.zip.002`, `THERMAL_IMAGES.zip.003` |

### Download and extract

Install Git LFS, then clone this repository and retrieve its LFS data:

```sh
git lfs install
git clone https://github.com/CARANZAZU/Landmine-engineering-research.git
cd Landmine-engineering-research
git lfs pull
```

GPR and IR are ordinary ZIP files. RGB and THERMAL are split ZIP archives, with each part below 1.8 GB. Download **every part** of the required sensor. The `.001`, `.002`, etc. files must be joined in numerical order before extraction; they are not independent ZIP files.

**Windows:** double-click `reconstruir_zip.bat` after downloading all four datasets. It joins RGB and THERMAL, validates the SHA-256 hashes of all four ZIP files, and leaves the download parts in place. Then extract each resulting ZIP using Windows or a ZIP64-capable archive utility.

**Linux/macOS:** join the split files with:

```sh
cat RGB_IMAGES.zip.001 RGB_IMAGES.zip.002 RGB_IMAGES.zip.003 RGB_IMAGES.zip.004 > RGB_IMAGES.zip
cat THERMAL_IMAGES.zip.001 THERMAL_IMAGES.zip.002 THERMAL_IMAGES.zip.003 > THERMAL_IMAGES.zip
```

Use `DATASET_MANIFEST.json` to check the size and SHA-256 hash of each download and reconstructed ZIP. Do not rely on GitHub's **Download ZIP** button to include LFS content. Allow at least 35 GB of free disk space to keep the downloads, reconstruct both large ZIP files, and extract all four datasets.

**En Windows:** descarga todos los archivos, ejecuta `reconstruir_zip.bat` y extrae los cuatro ZIP resultantes. El programa comprueba su integridad y conserva las partes descargadas.
