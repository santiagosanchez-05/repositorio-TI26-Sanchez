# Predicción de demanda de electricidad

**LI22 - Proyecto de Machine Learning · Universidad del Valle · Escenario 6**
**Autor:** Antonio Santiago Sánchez Angulo

Tres enfoques de Machine Learning sobre la demanda eléctrica horaria de España (2015-2018).

| Enfoque | Algoritmo | Resultado en 2018 | Referencia |
|---|---|---|---|
| Supervisado | Regresión lineal (24 h de anticipación) | MAE 1 849 MW · RMSE 2 579 MW · R² 0.689 | Repetir el día anterior: RMSE 3 607 MW |
| No supervisado | K-Means (K=3) | Demanda baja, subida y alta · silueta 0.423 | |
| Refuerzo | Q-Learning | 75.6 % del ahorro óptimo | Regla horaria fija: 64.1 % |

El pronóstico oficial del operador (RMSE 389 MW) es claramente mejor que la regresión lineal; se incluye como referencia.

## Dataset

[Hourly energy demand generation and weather](https://www.kaggle.com/datasets/nicholasjhana/energy-consumption-generation-prices-and-weather), N. Jhana, Kaggle. Fuentes originales indicadas en su ficha: ENTSO-E, Red Eléctrica de España y OpenWeather.

## Estructura

```
data/raw/          CSV originales
data/processed/    tabla limpia, grupos, predicciones y métricas
notebooks/         01 a 06, en orden de ejecución
docs/              informe_final.pdf, presentacion.pdf y figuras
requirements.txt   versiones de las librerías
Dockerfile         ejecución completa en un entorno limpio
```

## Cómo reproducir

Con Python 3.13:

```bash
python -m venv .venv
.venv\Scripts\activate          # Linux/Mac: source .venv/bin/activate
pip install -r requirements.txt
jupyter notebook notebooks/
```

Ejecutar los notebooks en orden del 01 al 06. El 05 (Q-Learning) tarda varios minutos.

Con Docker (ejecuta los seis notebooks):

```bash
docker build -t demanda-electrica .
docker run --rm demanda-electrica
```

## Decisiones principales

- **Separación temporal:** entrenamiento 2015-2016, validación 2017, prueba 2018.
- **Sin fuga de información:** para la hora *t* solo se usa demanda hasta *t − 24 h*; no se usan generación, precios ni el pronóstico oficial.
- **Clima observado:** se usa como si fuera un pronóstico; es una limitación declarada.
- **Entorno de refuerzo:** los costos, la capacidad de almacenamiento y la eficiencia son supuestos de simulación.
