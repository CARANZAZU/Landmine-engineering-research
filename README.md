# Landmine-engineering-research
This repository contains the data used in the code and in the experiments performed in the Classification Of Explosive Artifacts Using Multi-Agent Systems research. Each sensor modality – RGB, Infrared/Thermal (IR) and Ground Penetrating Radar (GPR) – is processed by a specialized agent.

## Sensor folders

All **8,838 original files** are organized in four browsable sensor folders. Each sensor preserves its three original dataset splits and all nested image, class, and annotation folders.

```text
GPR_IMAGES/
  test/
  train/
  valid/
IR_IMAGES/
  TEST.DATA/
  TRAIN.DATA/
  VAL.DATA/
RGB_IMAGES/
  TEST.DATA/
  TRAIN.DATA/
  VAL.DATA/
THERMAL_IMAGES/
  TEST.DATA/
  TRAIN.DATA/
  VAL.DATA/
```

| Sensor folder | Original files | Bytes |
|---|---:|---:|
| [GPR_IMAGES](GPR_IMAGES/) | 2,958 | 95,797,782 |
| [IR_IMAGES](IR_IMAGES/) | 1,960 | 244,278,306 |
| [RGB_IMAGES](RGB_IMAGES/) | 1,960 | 5,784,101,255 |
| [THERMAL_IMAGES](THERMAL_IMAGES/) | 1,960 | 5,482,491,137 |

## Download

Images, binary caches, and the large RGB and THERMAL JSON annotations are stored with Git LFS at their original paths. GPR text labels and IR JSON annotations are stored as ordinary Git files. To obtain the complete data:

```sh
git lfs install
git clone https://github.com/CARANZAZU/Landmine-engineering-research.git
cd Landmine-engineering-research
git lfs pull
```

No ZIP reconstruction or extraction is needed. GitHub's source archive download may contain LFS pointers, so use Git LFS to retrieve the full dataset. `DATASET_MANIFEST.json` records the relative path, original byte size, SHA-256 hash, and storage type of every file.

**Organizacion:** abre la carpeta de cada sensor para ver sus tres subconjuntos y sus archivos. Los nombres y el contenido original se conservaron. Para descargar los datos completos, utiliza los comandos de Git LFS anteriores.
