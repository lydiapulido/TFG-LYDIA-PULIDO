* Encoding: UTF-8.
* Encoding: .
***SINTAXIS COMPLETA***
    
*---------- MISSING VALUES ---------
  
  **Solo de las variables principales de estudio 
  
MISSING VALUES
    A4 
    S1 S2 S3
    I9_2
    K3_14a
    SEVERIDAD_DEPRESIVA CUADROS_DEPRESIVOS
    ('9').
EXECUTE.

MISSING VALUES
    EDADa INDICE_BIENESTAR (999).
EXECUTE.

MISSING VALUES
    A5 NIVEST ('99').
EXECUTE.

MISSING VALUES
    C5a_21 C5b_21 C5c_21
    C5a_22 C5b_22 C5c_22
    C5a_23 C5b_23 C5c_23
    CLASE_PR
    IMC
    SEVERIDAD_DEPRESIVA
    CUADROS_DEPRESIVOS
    ('9').
EXECUTE.

* ---------- DEFINICI�N MEDIDA VARIABLES ----------^

VARIABLE LEVEL
    CCAA (NOMINAL)
    IDENTHOGAR (NOMINAL)
    NORDENa (NOMINAL).

VARIABLE LEVEL
    SEXOa (NOMINAL)
    EDADa (SCALE)
    A4 (NOMINAL)
    A5 (NOMINAL)
    NIVEST (ORDINAL)
    CLASE_PR(NOMINAL).

VARIABLE LEVEL
    C5a_21 C5b_21 C5c_21
    C5a_22 C5b_22 C5c_22
    C5a_23 C5b_23 C5c_23
    (NOMINAL).

VARIABLE LEVEL
    I9_2 (NOMINAL).

VARIABLE LEVEL
     K3_14a (NOMINAL).

VARIABLE LEVEL
    S1 (ORDINAL)
    S2 (ORDINAL)
    S3 (ORDINAL).

VARIABLE LEVEL
    FACTORADULTO (SCALE)
    INDICE_BIENESTAR (SCALE).

VARIABLE LEVEL
    CLASE_PR (ORDINAL)
    SEVERIDAD_DEPRESIVA (ORDINAL)
    CUADROS_DEPRESIVOS (NOMINAL).
EXECUTE.

* ---------- ETIQUETAS DE VARIABLES ---------

VARIABLE LABELS
  CCAA "Comunidad Aut�noma de residencia"
  IDENTHOGAR "Identificador del hogar"
  NORDENa "N�mero de orden de la persona adulta en el hogar".

VARIABLE LABELS
  SEXOa "Sexo de la persona adulta seleccionada"
  EDADa "Edad de la persona adulta seleccionada (a�os)"
  A4 "Situaci�n de convivencia en pareja"
  A5 "Estado civil legal"
  NIVEST "Nivel m�ximo de estudios alcanzado".

VARIABLE LABELS
  C5a_21 "Depresi�n: la ha padecido alguna vez"
  C5b_21 "Depresi�n: la ha padecido en los �ltimos 12 meses"
  C5c_21 "Depresi�n: diagnosticada por un m�dico"
  C5a_22 "Ansiedad cr�nica: la ha padecido alguna vez"
  C5b_22 "Ansiedad cr�nica: la ha padecido en los �ltimos 12 meses"
  C5c_22 "Ansiedad cr�nica: diagnosticada por un m�dico"
  I9_2 "Consulta a psic�logo, psicoterapeuta o psiquiatra en los �ltimos 12 meses"
  K3_14a "Consumo de antidepresivos o estimulantes".

VARIABLE LABELS
  S1 "Personas cercanas con las que podr�a contar ante un problema personal grave"
  S2 "Inter�s de otras personas por lo que le pasa"
  S3 "Facilidad para obtener ayuda de los vecinos en caso de necesidad".

VARIABLE LABELS
  FACTORADULTO "Factor de ponderaci�n de la persona adulta"
  CLASE_PR "Clase social ocupacional"
  IMC "�ndice de masa corporal"
  INDICE_BIENESTAR "�ndice de bienestar emocional"
  SEVERIDAD_DEPRESIVA "Severidad de los s�ntomas depresivos"
  CUADROS_DEPRESIVOS "Presencia de cuadros depresivos".

EXECUTE.

* ---------- NUEVAS VARIABLES ---------

*GRUPOS DE EDAD*
 
RECODE EDADa
    (999 = 99)
    (15 THRU 24 = 1)
    (25 THRU 34 = 2)
    (35 THRU 44 = 3)
    (45 THRU 54 = 4)
    (55 THRU 64 = 5)
    (65 THRU 74 = 6)
    (75 THRU 84 = 7)
    (85 THRU HI = 8)
    (ELSE = SYSMIS)
    INTO EDAD_GRUPOS.

VARIABLE LABELS
    EDAD_GRUPOS "Edad de la persona adulta seleccionada (grupos de edad)".

FORMATS
    EDAD_GRUPOS (F2.0).

VALUE LABELS EDAD_GRUPOS
    1 '15-24 a�os'
    2 '25-34 a�os'
    3 '35-44 a�os'
    4 '45-54 a�os'
    5 '55-64 a�os'
    6 '65-74 a�os'
    7 '75-84 a�os'
    8 '85 a�os o m�s'
    99 'No contesta'.

MISSING VALUES EDAD_GRUPOS (99).

VARIABLE LEVEL EDAD_GRUPOS (ORDINAL).

EXECUTE.

* ---------- AN�LISIS EXPLORATORIO ---------

* Se activa el factor de ponderaci�n para que todos los
* resultados sean representativos de la poblacion adulta espa�ola

WEIGHT BY FACTORADULTO.

*SALUD MENTAL: TOTAL*

* ----------------------------------------------------------
* DEPRESI�N (C5a_21 / C5b_21 / C5c_21)
* Alguna vez / �ltimos 12 meses / diagn�stico m�dico
* ----------------------------------------------------------

FREQUENCIES VARIABLES=C5a_21 C5b_21 C5c_21
  /BARCHART PERCENT
  /ORDER=ANALYSIS.

* ----------------------------------------------------------
* ANSIEDAD (C5a_22 / C5b_22 / C5c_22)
* ----------------------------------------------------------

FREQUENCIES VARIABLES=C5a_22 C5b_22 C5c_22
  /BARCHART PERCENT
  /ORDER=ANALYSIS.

* ----------------------------------------------------------
* USO DE SERVICIOS SANITARIOS DE SALUD MENTAL
* I9_2: visita a psic�logo/psiquiatra �ltimos 12 meses
* K3_14a: consumo de antidepresivos
* ----------------------------------------------------------

FREQUENCIES VARIABLES=I9_2 K3_14a
  /BARCHART PERCENT
  /ORDER=ANALYSIS.

* ----------------------------------------------------------
* VARIABLES DERIVADAS DEL INE
* ----------------------------------------------------------

* �ndice de bienestar (SCALE): descriptivos + histograma

DESCRIPTIVES VARIABLES=INDICE_BIENESTAR
  /STATISTICS=MEAN STDDEV MIN MAX VARIANCE KURTOSIS SKEWNESS.

EXAMINE VARIABLES=INDICE_BIENESTAR
  /PLOT HISTOGRAM
  /STATISTICS DESCRIPTIVES
  /CINTERVAL 95.

* Severidad depresiva (ordinal): frecuencias + barras

FREQUENCIES VARIABLES=SEVERIDAD_DEPRESIVA
  /BARCHART PERCENT
  /ORDER=ANALYSIS.

* Cuadros depresivos (nominal): frecuencias + barras

FREQUENCIES VARIABLES=CUADROS_DEPRESIVOS
  /BARCHART PERCENT
  /ORDER=ANALYSIS.

*Representaci�n cuadros y severidad depresiva*

BEGIN PROGRAM Python3.

import matplotlib.pyplot as plt
import numpy as np

def pie_with_annotations(ax, sizes, labels, colors, threshold=5):

    wedges, _ = ax.pie(
        sizes,
        startangle=90,
        colors=colors,
        wedgeprops=dict(edgecolor='white', linewidth=2)
    )

    for i, w in enumerate(wedges):
        ang = (w.theta2 + w.theta1) / 2
        x = np.cos(np.deg2rad(ang))
        y = np.sin(np.deg2rad(ang))

        porcentaje = sizes[i]

        if porcentaje >= threshold:
            # TEXTO DENTRO (m�s grande)
            ax.text(x*0.6, y*0.6, f'{porcentaje:.1f}%',
                    ha='center', va='center',
                    fontsize=13, fontweight='bold')
        else:
            # TEXTO FUERA CON FLECHA (m�s grande)
            ax.annotate(f'{porcentaje:.1f}%',
                        xy=(x*0.9, y*0.9),
                        xytext=(x*1.35, y*1.35),
                        arrowprops=dict(arrowstyle='-',
                                        linewidth=1.2),
                        ha='center', va='center',
                        fontsize=12, fontweight='bold')

# =========================
# DATOS
# =========================

labels1 = ['Sin cuadro', 'Depresi�n mayor', 'Otros cuadros']
sizes1 = [85.4, 8.0, 6.6]

labels2 = ['Sin sintomatolog�a', 'Leve', 'Moderado',
           'Moderadamente grave', 'Grave']
sizes2 = [70.1, 16.5, 7.7, 4.1, 1.7]

colors1 = ['#8FA17A', '#C89A6F', '#B5A189']
colors2 = ['#9AA784', '#8599B3', '#D9B863', '#C59696', '#A6A89A']

# =========================
# GR�FICO
# =========================

fig, axs = plt.subplots(1, 2, figsize=(12, 6))

# --- Cuadros ---
pie_with_annotations(axs[0], sizes1, labels1, colors1)
axs[0].set_title('Cuadros depresivos', fontsize=14, pad=25)  # ? subido

axs[0].legend(labels1, loc='lower center', bbox_to_anchor=(0.5, -0.1))

# --- Severidad ---
pie_with_annotations(axs[1], sizes2, labels2, colors2)
axs[1].set_title('Severidad de los s�ntomas depresivos', fontsize=14, pad=25)  # ? subido

axs[1].legend(labels2, loc='lower center', bbox_to_anchor=(0.5, -0.1))

plt.suptitle('Distribuci�n de los cuadros y la severidad de los s�ntomas (%)',
             fontsize=16, fontweight='bold')

plt.tight_layout()
plt.show()

END PROGRAM.

RECODE INDICE_BIENESTAR
  (LO THRU 50 = 1)
  (50.01 THRU HI = 2)
  INTO BIENESTAR_RIESGO.

VARIABLE LABELS BIENESTAR_RIESGO
  "Riesgo de malestar emocional seg�n WHO-5 (punto de corte <= 50)".

VALUE LABELS BIENESTAR_RIESGO
  1 "Probable malestar emocional (<=50)"
  2 "Bienestar adecuado (>50)".

VARIABLE LEVEL BIENESTAR_RIESGO (NOMINAL).

EXECUTE.

FREQUENCIES VARIABLES=INDICE_BIENESTAR
  /FORMAT=NOTABLE
  /HISTOGRAM NORMAL
  /ORDER=ANALYSIS.

* Frecuencia del punto de corte

FREQUENCIES VARIABLES=BIENESTAR_RIESGO
  /BARCHART PERCENT
  /ORDER=ANALYSIS.

*Representaci�n �ndice de Bienestar, Riesgo*

BEGIN PROGRAM PYTHON3.
import spss
import spssdata
import matplotlib.pyplot as plt
import matplotlib.patches as mpatches
import numpy as np
import os
from scipy import stats

# ?? Extraer datos de SPSS ??????????????????????????????????????????????????
datos = spssdata.Spssdata(['INDICE_BIENESTAR'])
valores = [row[0] for row in datos if row[0] is not None]
datos.close()

valores = np.array(valores)

# ?? Figura ?????????????????????????????????????????????????????????????????
fig, ax = plt.subplots(figsize=(9, 5))

# Histograma con barras coloreadas
n_bins = 20
counts, bin_edges = np.histogram(valores, bins=n_bins, range=(0, 100))
for i in range(len(counts)):
    bin_mid = (bin_edges[i] + bin_edges[i+1]) / 2
    color = '#E24B4A' if bin_mid <= 50 else '#185FA5'
    ax.bar(bin_edges[i], counts[i],
           width=bin_edges[i+1] - bin_edges[i],
           color=color, alpha=0.75, edgecolor='white', linewidth=0.5)

# Curva normal superpuesta
mu, sigma = valores.mean(), valores.std()
x_norm = np.linspace(0, 100, 300)
bin_width = bin_edges[1] - bin_edges[0]
escala = len(valores) * bin_width
y_norm = stats.norm.pdf(x_norm, mu, sigma) * escala
ax.plot(x_norm, y_norm, color='#2C2C2A', linewidth=2, label='Curva normal')

# L�nea de corte en x = 50
ax.axvline(x=50, color='#A32D2D', linewidth=2,
           linestyle='--', label='Punto de corte (50)')

# Etiqueta sobre la l�nea
ax.text(51, ax.get_ylim()[1] * 0.92,
        'Corte = 50', color='#A32D2D', fontsize=10)

# Estad�sticos en el gr�fico
stats_txt = f'n = {len(valores)}\nMedia = {mu:.2f}\nDE = {sigma:.2f}'
ax.text(0.98, 0.97, stats_txt, transform=ax.transAxes,
        fontsize=9, verticalalignment='top', horizontalalignment='right',
        bbox=dict(boxstyle='round,pad=0.4', facecolor='white',
                  edgecolor='#B4B2A9', alpha=0.8))
# Leyenda
parche_riesgo = mpatches.Patch(color='#E24B4A', alpha=0.75,
                                label='Probable malestar (<=50)')
parche_bien   = mpatches.Patch(color='#185FA5', alpha=0.75,
                                label='Bienestar adecuado (>50)')
linea_normal  = plt.Line2D([0],[0], color='#2C2C2A', linewidth=2,
                            label='Curva normal')
linea_corte   = plt.Line2D([0],[0], color='#A32D2D', linewidth=2,
                            linestyle='--', label='Punto de corte (50)')
ax.legend(handles=[parche_riesgo, parche_bien, linea_normal, linea_corte],
          fontsize=9, loc='upper left', framealpha=0.9)

# Ejes y t�tulo
ax.set_xlabel('Indice de Bienestar WHO-5 (0-100)', fontsize=11)
ax.set_ylabel('Frecuencia', fontsize=11)
ax.set_title('Distribucion del Indice de Bienestar WHO-5', fontsize=13, fontweight='bold')
ax.set_xlim(0, 100)
ax.spines['top'].set_visible(False)
ax.spines['right'].set_visible(False)

plt.tight_layout()
ruta = os.path.join(os.path.expanduser('~'), 'Desktop', 'histograma_bienestar.png')
plt.savefig(ruta, dpi=150, bbox_inches='tight')
print(f"Grafico guardado en: {ruta}")
plt.show()

END PROGRAM.

BEGIN PROGRAM PYTHON3.
import spss
import spssdata
import matplotlib.pyplot as plt
import matplotlib.patches as mpatches
import numpy as np
import os
from scipy import stats

# Extraer datos de SPSS
datos = spssdata.Spssdata(['INDICE_BIENESTAR', 'FACTORADULTO'])
filas = [(row[0], row[1]) for row in datos if row[0] is not None and row[1] is not None]
datos.close()

valores = np.array([f[0] for f in filas])
pesos   = np.array([f[1] for f in filas])

# Figura con margen derecho extra para el recuadro de estadísticos
fig, ax = plt.subplots(figsize=(11, 5))
plt.subplots_adjust(right=0.72)  # deja espacio a la derecha del eje

# Histograma ponderado con corte exacto en 50
n_bins = 20
bin_edges = np.linspace(0, 100, n_bins + 1)

for i in range(len(bin_edges) - 1):
    low  = bin_edges[i]
    high = bin_edges[i + 1]

    if high <= 50:
        mask  = (valores >= low) & (valores < high)
        w_sum = pesos[mask].sum() if mask.any() else 0
        ax.bar(low, w_sum, width=high - low,
               color='#E24B4A', alpha=0.75, edgecolor='white', linewidth=0.5)

    elif low >= 50:
        mask  = (valores >= low) & (valores <= high)
        w_sum = pesos[mask].sum() if mask.any() else 0
        ax.bar(low, w_sum, width=high - low,
               color='#185FA5', alpha=0.75, edgecolor='white', linewidth=0.5)

    else:
        # Barra que cruza el corte → se parte en dos
        mask_L = (valores >= low) & (valores <  50)
        mask_R = (valores >= 50)  & (valores <= high)
        w_L = pesos[mask_L].sum() if mask_L.any() else 0
        w_R = pesos[mask_R].sum() if mask_R.any() else 0
        ax.bar(low, w_L, width=50 - low,
               color='#E24B4A', alpha=0.75, edgecolor='white', linewidth=0.5)
        ax.bar(50,  w_R, width=high - 50,
               color='#185FA5', alpha=0.75, edgecolor='white', linewidth=0.5)

# Curva normal ponderada
mu_w    = np.average(valores, weights=pesos)
var_w   = np.average((valores - mu_w)**2, weights=pesos)
sigma_w = np.sqrt(var_w)

x_norm    = np.linspace(0, 100, 300)
bin_width = bin_edges[1] - bin_edges[0]
escala    = pesos.sum() * bin_width
y_norm    = stats.norm.pdf(x_norm, mu_w, sigma_w) * escala

ax.plot(x_norm, y_norm, color='#2C2C2A', linewidth=2)

# Línea de corte exacta en 50
ax.axvline(x=50, color='#A32D2D', linewidth=2, linestyle='--')
ax.text(51, ax.get_ylim()[1] * 0.92,
        'Corte = 50', color='#A32D2D', fontsize=10)

# Estadísticos — fuera del área del gráfico, a la derecha en coordenadas de figura
stats_txt = (f'n = {len(valores)}\n'
             f'n ponderado = {pesos.sum():.0f}\n'
             f'Media pond. = {mu_w:.2f}\n'
             f'DE pond.    = {sigma_w:.2f}')
fig.text(0.74, 0.80, stats_txt,
         ha='left', va='top', fontsize=9,
         bbox=dict(boxstyle='round,pad=0.5', facecolor='white',
                   edgecolor='#B4B2A9', alpha=0.9))

# Leyenda
parche_riesgo = mpatches.Patch(color='#E24B4A', alpha=0.75, label='Probable malestar (<=50)')
parche_bien   = mpatches.Patch(color='#185FA5', alpha=0.75, label='Bienestar adecuado (>50)')
linea_normal  = plt.Line2D([0],[0], color='#2C2C2A', linewidth=2, label='Curva normal')
linea_corte   = plt.Line2D([0],[0], color='#A32D2D', linewidth=2,
                            linestyle='--', label='Punto de corte (50)')
ax.legend(handles=[parche_riesgo, parche_bien, linea_normal, linea_corte],
          fontsize=9, loc='upper left', framealpha=0.9)

# Ejes y título
ax.set_xlabel('Indice de Bienestar WHO-5 (0-100)', fontsize=11)
ax.set_ylabel('Frecuencia ponderada', fontsize=11)
ax.set_title('Distribucion ponderada del Indice de Bienestar WHO-5\n(FACTORADULTO)',
             fontsize=13, fontweight='bold')
ax.set_xlim(0, 100)
ax.spines['top'].set_visible(False)
ax.spines['right'].set_visible(False)

plt.tight_layout(rect=[0, 0, 0.72, 1])  # respeta el margen reservado
ruta = os.path.join(os.path.expanduser('~'), 'Desktop', 'histograma_bienestar.png')
plt.savefig(ruta, dpi=150, bbox_inches='tight')
print(f"Grafico guardado en: {ruta}")
plt.show()
END PROGRAM.

*SALUD MENTAL: CRUZADA CON SOCIODEMOGR�FICAS*

CTABLES
  /TABLE SEXOa [C][ROWPCT.VALIDN '% v�lido'] BY
    C5a_21 + C5b_21 + C5c_21 + CUADROS_DEPRESIVOS + SEVERIDAD_DEPRESIVA +
    C5a_22 + C5b_22 + C5c_22
  /CATEGORIES VARIABLES=SEXOa ORDER=A KEY=VALUE EMPTY=EXCLUDE
  /CATEGORIES VARIABLES=C5a_21 C5b_21 C5c_21 C5a_22 C5b_22 C5c_22
    ORDER=A KEY=VALUE EMPTY=EXCLUDE
  /CATEGORIES VARIABLES=CUADROS_DEPRESIVOS SEVERIDAD_DEPRESIVA
    ORDER=A KEY=VALUE EMPTY=EXCLUDE.

CROSSTABS /TABLES=SEXOa BY C5a_21
  /CELLS=COUNT ROW
  /STATISTICS=CHISQ PHI.

CROSSTABS /TABLES=SEXOa BY C5a_22
  /CELLS=COUNT ROW
  /STATISTICS=CHISQ PHI.

CROSSTABS /TABLES=SEXOa BY SEVERIDAD_DEPRESIVA
  /CELLS=COUNT ROW
  /STATISTICS=CHISQ PHI GAMMA.

*Representaci�n indicadores de salud mental seg�n sexo*

BEGIN PROGRAM Python.

import matplotlib.pyplot as plt
import numpy as np

# -----------------------------
# Datos ya calculados
# -----------------------------
indicadores = [
    "Depresión alguna vez",
    "Ansiedad alguna vez",
    "Sintomatología depresiva"
]

hombres = [7.8, 6.3, 24.4]
mujeres = [14.3, 12.4, 35.1]

x = np.arange(len(indicadores))
ancho = 0.35

# -----------------------------
# Gráfico
# -----------------------------
plt.figure(figsize=(8, 4.5))

plt.bar(x - ancho/2, hombres, width=ancho, label="Hombres")
plt.bar(x + ancho/2, mujeres, width=ancho, label="Mujeres")

plt.xticks(x, indicadores)
plt.ylabel("Porcentaje (%)")
plt.title("Indicadores de salud mental según sexo")
plt.legend()

# Etiquetas encima de barras MÁS GRANDES
for i, v in enumerate(hombres):
    plt.text(i - ancho/2, v + 0.5, f"{v}", ha='center', fontsize=14, fontweight='bold')

for i, v in enumerate(mujeres):
    plt.text(i + ancho/2, v + 0.5, f"{v}", ha='center', fontsize=14, fontweight='bold')

plt.ylim(0, 40)

plt.tight_layout()
plt.savefig(r"C:\Users\lydia\Desktop\figura_salud_mental_sexo.png", dpi=300)
plt.show()

END PROGRAM.

CTABLES
  /TABLE EDAD_GRUPOS [C][ROWPCT.VALIDN '% v?lido'] BY
    C5a_21 + C5b_21 + C5c_21 + CUADROS_DEPRESIVOS + SEVERIDAD_DEPRESIVA +
    C5a_22 + C5b_22 + C5c_22
  /CATEGORIES VARIABLES=EDAD_GRUPOS ORDER=A KEY=VALUE EMPTY=EXCLUDE
  /CATEGORIES VARIABLES=C5a_21 C5b_21 C5c_21 C5a_22 C5b_22 C5c_22
    ORDER=A KEY=VALUE EMPTY=EXCLUDE
  /CATEGORIES VARIABLES=CUADROS_DEPRESIVOS SEVERIDAD_DEPRESIVA
    ORDER=A KEY=VALUE EMPTY=EXCLUDE.

*Representaci�n Bienestar Emocional seg�n edad*

BEGIN PROGRAM Python.

import matplotlib.pyplot as plt

# -----------------------------
# Datos
# -----------------------------
edad = [
    "15-24", "25-34", "35-44", "45-54",
    "55-64", "65-74", "75-84", "85+"
]

bienestar = [79.78, 76.83, 73.85, 71.90, 72.34, 73.83, 68.36, 57.53]

# -----------------------------
# Gráfico
# -----------------------------
plt.figure(figsize=(8, 4.5))

plt.plot(edad, bienestar, marker='o')

# Etiquetas en cada punto MÁS GRANDES
for i, v in enumerate(bienestar):
    plt.text(i, v + 0.5, f"{v:.1f}", ha='center', fontsize=14, fontweight='bold')

plt.ylabel("Media índice WHO-5")
plt.xlabel("Grupo de edad")
plt.title("Nivel medio de bienestar emocional según grupo de edad")

plt.ylim(55, 82)

plt.grid(axis='y', linestyle='--', alpha=0.5)

plt.tight_layout()

# Guardar
plt.savefig(r"C:\Users\lydia\Desktop\bienestar_edad.png", dpi=300)

plt.show()

END PROGRAM.

CTABLES
  /TABLE NIVEST [C][ROWPCT.VALIDN '% v�lido'] BY
    C5a_21 + C5b_21 + C5c_21 + CUADROS_DEPRESIVOS + SEVERIDAD_DEPRESIVA +
    C5a_22 + C5b_22 + C5c_22
  /CATEGORIES VARIABLES=NIVEST ORDER=A KEY=VALUE EMPTY=EXCLUDE
  /CATEGORIES VARIABLES=C5a_21 C5b_21 C5c_21 C5a_22 C5b_22 C5c_22
    ORDER=A KEY=VALUE EMPTY=EXCLUDE
  /CATEGORIES VARIABLES=CUADROS_DEPRESIVOS SEVERIDAD_DEPRESIVA
    ORDER=A KEY=VALUE EMPTY=EXCLUDE.

MEANS
  TABLES=INDICE_BIENESTAR BY NIVEST
  /CELLS=MEAN STDDEV COUNT.

CROSSTABS /TABLES=NIVEST BY SEVERIDAD_DEPRESIVA
  /CELLS=COUNT ROW
  /STATISTICS=CHISQ PHI GAMMA.

* Tama?o del efecto.
GLM INDICE_BIENESTAR BY NIVEST
  /PRINT=DESCRIPTIVE ETASQ
  /CRITERIA=ALPHA(.05).

  
CTABLES
  /TABLE CLASE_PR [C][ROWPCT.VALIDN '% v?lido'] BY
    C5a_21 + C5b_21 + C5c_21 + CUADROS_DEPRESIVOS + SEVERIDAD_DEPRESIVA +
    C5a_22 + C5b_22 + C5c_22
  /CATEGORIES VARIABLES=CLASE_PR ORDER=A KEY=VALUE EMPTY=EXCLUDE
  /CATEGORIES VARIABLES=C5a_21 C5b_21 C5c_21 C5a_22 C5b_22 C5c_22
    ORDER=A KEY=VALUE EMPTY=EXCLUDE
  /CATEGORIES VARIABLES=CUADROS_DEPRESIVOS SEVERIDAD_DEPRESIVA
    ORDER=A KEY=VALUE EMPTY=EXCLUDE.

CROSSTABS /TABLES=CLASE_PR BY SEVERIDAD_DEPRESIVA
  /CELLS=COUNT ROW
  /STATISTICS=CHISQ PHI GAMMA.

CTABLES
  /TABLE A4 [C][ROWPCT.VALIDN '% v?lido'] BY
    C5a_21 + C5b_21 + C5c_21 + CUADROS_DEPRESIVOS + SEVERIDAD_DEPRESIVA +
    C5a_22 + C5b_22 + C5c_22
  /CATEGORIES VARIABLES=A4 ORDER=A KEY=VALUE EMPTY=EXCLUDE
  /CATEGORIES VARIABLES=C5a_21 C5b_21 C5c_21 C5a_22 C5b_22 C5c_22
    ORDER=A KEY=VALUE EMPTY=EXCLUDE
  /CATEGORIES VARIABLES=CUADROS_DEPRESIVOS SEVERIDAD_DEPRESIVA
    ORDER=A KEY=VALUE EMPTY=EXCLUDE.

CROSSTABS /TABLES=A4 BY C5a_21
  /CELLS=COUNT ROW
  /STATISTICS=CHISQ PHI GAMMA.

CROSSTABS /TABLES=A4 BY C5a_22
  /CELLS=COUNT ROW
  /STATISTICS=CHISQ PHI GAMMA.

CTABLES
  /TABLE A5 [C][ROWPCT.VALIDN '% v?lido'] BY
    C5a_21 + C5b_21 + C5c_21 + CUADROS_DEPRESIVOS + SEVERIDAD_DEPRESIVA +
    C5a_22 + C5b_22 + C5c_22
  /CATEGORIES VARIABLES=A5 ORDER=A KEY=VALUE EMPTY=EXCLUDE
  /CATEGORIES VARIABLES=C5a_21 C5b_21 C5c_21 C5a_22 C5b_22 C5c_22
    ORDER=A KEY=VALUE EMPTY=EXCLUDE
  /CATEGORIES VARIABLES=CUADROS_DEPRESIVOS SEVERIDAD_DEPRESIVA
    ORDER=A KEY=VALUE EMPTY=EXCLUDE.

CROSSTABS /TABLES=A5 BY C5a_21
  /CELLS=COUNT ROW
  /STATISTICS=CHISQ PHI GAMMA.

CROSSTABS /TABLES=A5 BY C5a_22
  /CELLS=COUNT ROW
  /STATISTICS=CHISQ PHI GAMMA.

*APOYO SOCIAL: TOTAL*

* ----------------------------------------------------------
* S1 - Red de apoyo personal (personas con las que contar)
* ----------------------------------------------------------

FREQUENCIES VARIABLES=S1
  /BARCHART PERCENT
  /ORDER=ANALYSIS.

* ----------------------------------------------------------
* S2 - Inter�s percibido de otras personas
* ----------------------------------------------------------

FREQUENCIES VARIABLES=S2
  /BARCHART PERCENT
  /ORDER=ANALYSIS.

* ----------------------------------------------------------
* S3 - Facilidad para obtener ayuda vecinal
* ----------------------------------------------------------

FREQUENCIES VARIABLES=S3
  /BARCHART PERCENT
  /ORDER=ANALYSIS.

*Representación Dimensiones Apoyo Social*.

BEGIN PROGRAM Python3.

import matplotlib.pyplot as plt

data = [
    [1.0, 21.4, 38.0, 39.6],
    [0.5, 1.9, 5.0, 22.4, 70.2],
    [3.9, 8.4, 23.0, 39.5, 25.2]
]
cat_labels = [
    ["Ninguna", "1-2", "3-5", "+5"],
    ["Nada", "Poco", "Ni mucho ni poco", "Algo", "Mucho"],
    ["Muy difícil", "Difícil", "Posible", "Fácil", "Muy fácil"]
]
xlabels = ["Red personal", "Apoyo emocional", "Apoyo comunitario"]
colors = ["#d73027", "#f46d43", "#fdae61", "#a6d96a", "#1a9850"]
x_pos = [0, 1.8, 3.6]
bar_width = 0.9
x_end_line = 0.55

fig, ax = plt.subplots(figsize=(13, 6))

for i, xi in enumerate(x_pos):
    bottom = 0
    # Calcular posiciones Y para etiquetas pequeñas escalonadas
    small_indices = [j for j, val in enumerate(data[i]) if val < 4]
    
    # Asignar posiciones Y escalonadas para etiquetas pequeñas
    small_y_positions = {}
    if small_indices:
        # Espaciado mínimo entre etiquetas pequeñas
        min_spacing = 5.5
        # Primera etiqueta pequeña: usar posición real o mínimo 2
        prev_y = None
        for k, j in enumerate(small_indices):
            mid_real = bottom if k == 0 else sum(data[i][:j]) + data[i][j] / 2
            # Recalcular mid real
            mid_real = sum(data[i][:j]) + data[i][j] / 2
            if prev_y is None:
                assigned_y = max(mid_real, 1.5)
            else:
                assigned_y = max(mid_real, prev_y + min_spacing)
            small_y_positions[j] = assigned_y
            prev_y = assigned_y

    bottom = 0
    for j, val in enumerate(data[i]):
        ax.bar(xi, val, bottom=bottom, color=colors[j], width=bar_width)
        mid = bottom + val / 2

        if val < 4:
            y_text = small_y_positions[j]
            x_start = xi + bar_width / 2
            x_text  = x_start + x_end_line
            # Línea desde el centro real de la barra hasta el texto
            ax.annotate("",
                xy=(x_start, mid),
                xytext=(x_text, y_text),
                arrowprops=dict(arrowstyle="-", lw=0.8, color="gray")
            )
            ax.text(x_text + 0.03, y_text + 1.6, cat_labels[i][j],
                    ha="left", va="center", fontsize=10)
            ax.text(x_text + 0.03, y_text - 1.6, f"{val:.1f}%",
                    ha="left", va="center", fontsize=16, fontweight='bold')
        else:
            ax.text(xi, mid + 3, cat_labels[i][j],
                    ha="center", va="center", fontsize=10)
            ax.text(xi, mid - 3, f"{val:.1f}%",
                    ha="center", va="center", fontsize=16, fontweight='bold')
        bottom += val

ax.set_xticks(x_pos)
ax.set_xticklabels(xlabels, fontsize=12)
ax.set_ylabel("Porcentaje (%)")
ax.set_title("Dimensiones del apoyo social")
ax.set_ylim(0, 108)
ax.set_xlim(-0.7, 5.0)
plt.tight_layout()
plt.savefig(r"C:\Users\lydia\Desktop\apoyo_social_labels.png", dpi=300)
plt.show()

END PROGRAM.
*APOYO SOCIAL: CRUCE CON SOCIODEMOGR�FICAS*

GRAPH /BAR(GROUPED)=COUNT BY S1 BY SEXOa.
CROSSTABS
  /TABLES=SEXOa BY S1
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI.

GRAPH /BAR(GROUPED)=COUNT BY S2 BY SEXOa.
CROSSTABS
  /TABLES=SEXOa BY S2
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI.

GRAPH /BAR(GROUPED)=COUNT BY S3 BY SEXOa.
CROSSTABS
  /TABLES=SEXOa BY S3
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI.

*Representaci�n Red de apoyo e inter�s percibido seg�n sexo*

BEGIN PROGRAM Python.

import matplotlib.pyplot as plt
import numpy as np

# Datos (% dentro de sexo)
sexos = ["Hombre", "Mujer"]

red_labels = ["Ninguna", "1-2 personas", "3-5 personas", "+5 personas"]
red_hombre = [1.1, 22.0, 37.6, 39.3]
red_mujer  = [0.9, 21.0, 38.4, 39.8]

interes_labels = ["Mucho", "Algo", "Ni mucho ni poco", "Poco", "Nada"]
interes_hombre = [69.6, 22.7, 5.3, 2.0, 0.5]
interes_mujer  = [70.8, 22.1, 4.7, 1.8, 0.6]

fig, axes = plt.subplots(1, 2, figsize=(11, 4.8))

# -----------------------------
# Gráfico 1: Red de apoyo personal
# -----------------------------
x = np.arange(len(red_labels))
ancho = 0.35

axes[0].bar(x - ancho/2, red_hombre, width=ancho, label="Hombre")
axes[0].bar(x + ancho/2, red_mujer, width=ancho, label="Mujer")

axes[0].set_title("Red de apoyo personal")
axes[0].set_ylabel("Porcentaje (%)")
axes[0].set_xticks(x)
axes[0].set_xticklabels(red_labels, rotation=20, ha="right")
axes[0].set_ylim(0, 80)

for i, v in enumerate(red_hombre):
    axes[0].text(
        i - ancho/2, v + 1, f"{v:.1f}%",
        ha="center", fontsize=9, fontweight="bold"
    )

for i, v in enumerate(red_mujer):
    axes[0].text(
        i + ancho/2, v + 1, f"{v:.1f}%",
        ha="center", fontsize=9, fontweight="bold"
    )

# -----------------------------
# Gráfico 2: Interés percibido
# -----------------------------
x2 = np.arange(len(interes_labels))

axes[1].bar(x2 - ancho/2, interes_hombre, width=ancho, label="Hombre")
axes[1].bar(x2 + ancho/2, interes_mujer, width=ancho, label="Mujer")

axes[1].set_title("Interés de otras personas")
axes[1].set_xticks(x2)
axes[1].set_xticklabels(interes_labels, rotation=20, ha="right")
axes[1].set_ylim(0, 80)

for i, v in enumerate(interes_hombre):
    axes[1].text(
        i - ancho/2, v + 1, f"{v:.1f}%",
        ha="center", fontsize=9, fontweight="bold"
    )

for i, v in enumerate(interes_mujer):
    axes[1].text(
        i + ancho/2, v + 1, f"{v:.1f}%",
        ha="center", fontsize=9, fontweight="bold"
    )

# Leyenda común
handles, labels = axes[0].get_legend_handles_labels()
fig.legend(handles, labels, loc="upper center", ncol=2, frameon=False)

fig.suptitle("Apoyo social según sexo (%)", y=1.03)

plt.tight_layout()

plt.savefig(r"C:\Users\lydia\Desktop\apoyo_social_sexo.png", dpi=300, bbox_inches="tight")
plt.show()

END PROGRAM.

GRAPH /BAR(GROUPED)=COUNT BY S1 BY EDAD_GRUPOS.
CROSSTABS
  /TABLES=EDAD_GRUPOS BY S1
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI GAMMA.

GRAPH /BAR(GROUPED)=COUNT BY S2 BY EDAD_GRUPOS.
CROSSTABS
  /TABLES=EDAD_GRUPOS BY S2
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI GAMMA.

CROSSTABS
  /TABLES=EDAD_GRUPOS BY S3
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI GAMMA.

*Representaci�n Red de apoyo e inter�s percibido seg�n edad*

BEGIN PROGRAM Python.

import matplotlib.pyplot as plt

# -----------------------------
# Datos
# -----------------------------
edades = ["15-24", "25-34", "35-44", "45-54", "55-64", "65-74", "75-84", "85+"]

# Red amplia (+5 personas)
red_amplia = [45.7, 43.3, 39.1, 39.5, 39.6, 35.7, 34.3, 32.0]

# Mucho interés
mucho_interes = [77.6, 68.8, 68.6, 68.3, 69.2, 69.3, 70.2, 73.9]

# -----------------------------
# Gráfico
# -----------------------------
plt.figure(figsize=(8,5))

plt.plot(edades, red_amplia, marker='o', label="Red amplia (+5 personas)")
plt.plot(edades, mucho_interes, marker='o', label="Mucho interés")

# Etiquetas de valores MÁS GRANDES
for i, v in enumerate(red_amplia):
    plt.text(i, v + 1, f"{v:.1f}", ha='center', fontsize=12, fontweight='bold')

for i, v in enumerate(mucho_interes):
    plt.text(i, v + 1, f"{v:.1f}", ha='center', fontsize=12, fontweight='bold')

# Configuración
plt.ylabel("Porcentaje (%)")
plt.xlabel("Grupo de edad")
plt.title("Apoyo social según grupo de edad (%)")

plt.ylim(30, 80)

plt.legend()
plt.grid(axis='y', linestyle='--', alpha=0.4)

plt.tight_layout()

plt.savefig(r"C:\Users\lydia\Desktop\apoyo_social_edad.png", dpi=300)

plt.show()

END PROGRAM.

GRAPH /BAR(GROUPED)=COUNT BY S1 BY A5.
CROSSTABS
  /TABLES=A5 BY S1
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI GAMMA.

GRAPH /BAR(GROUPED)=COUNT BY S2 BY A5.
CROSSTABS
  /TABLES=A5 BY S2
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI GAMMA.

GRAPH /BAR(GROUPED)=COUNT BY S3 BY A5.
CROSSTABS
  /TABLES=A5 BY S3
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI GAMMA.

GRAPH /BAR(GROUPED)=COUNT BY S1 BY CLASE_PR.
CROSSTABS
  /TABLES=CLASE_PR BY S1
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI GAMMA.

GRAPH /BAR(GROUPED)=COUNT BY S2 BY CLASE_PR.
CROSSTABS
  /TABLES=CLASE_PR BY S2
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI GAMMA.

GRAPH /BAR(GROUPED)=COUNT BY S3 BY CLASE_PR.
CROSSTABS
  /TABLES=CLASE_PR BY S3
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI GAMMA.

*Representaci�n apoyo social seg�n clase social ocupacional*

BEGIN PROGRAM Python.

import matplotlib.pyplot as plt
import numpy as np

# -----------------------------
# Datos (de tus tablas)
# -----------------------------
clases = [
    "Directivos",
    "Peq. empresa",
    "Intermedios",
    "Técnicos",
    "Cualificados",
    "No cualificados"
]

# Red amplia (+5 personas)
red = [45.7, 38.7, 39.7, 40.2, 38.8, 34.9]

# Mucho interés
interes = [72.6, 73.8, 71.5, 71.5, 69.2, 66.1]

# Apoyo vecinal (Muy fácil + Fácil)
vecinos = [61.7, 62.4, 63.4, 67.9, 65.8, 64.8]

x = np.arange(len(clases))
ancho = 0.25  # más pequeño para meter 3 barras

# -----------------------------
# Gráfico
# -----------------------------
plt.figure(figsize=(10,5))

plt.bar(x - ancho, red, width=ancho, label="Red amplia (+5 personas)")
plt.bar(x, interes, width=ancho, label="Mucho interés")
plt.bar(x + ancho, vecinos, width=ancho, label="Ayuda vecinal fácil/muy fácil")

# Etiquetas de valores MÁS GRANDES
for i, v in enumerate(red):
    plt.text(i - ancho, v + 0.8, f"{v:.1f}", ha='center', fontsize=12, fontweight='bold')

for i, v in enumerate(interes):
    plt.text(i, v + 0.8, f"{v:.1f}", ha='center', fontsize=12, fontweight='bold')

for i, v in enumerate(vecinos):
    plt.text(i + ancho, v + 0.8, f"{v:.1f}", ha='center', fontsize=12, fontweight='bold')

# Configuración
plt.xticks(x, clases, rotation=20)
plt.ylabel("Porcentaje (%)")
plt.title("Dimensiones del apoyo social según clase social ocupacional (%)")

plt.ylim(30, 80)

plt.legend()
plt.grid(axis='y', linestyle='--', alpha=0.4)

plt.tight_layout()

plt.savefig(r"C:\Users\lydia\Desktop\apoyo_social_clase.png", dpi=300)

plt.show()

END PROGRAM.

*SALUD MENTAL Y APOYO SOCIAL*

GRAPH /BAR(GROUPED)=COUNT BY C5a_21 BY S1.
CROSSTABS
  /TABLES=S1 BY C5a_21
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI GAMMA.

GRAPH /BAR(GROUPED)=COUNT BY C5b_21 BY S1.
CROSSTABS
  /TABLES=S1 BY C5b_21
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI GAMMA.

GRAPH /BAR(GROUPED)=COUNT BY C5c_21 BY S1.
CROSSTABS
  /TABLES=S1 BY C5c_21
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI GAMMA.

GRAPH /BAR(GROUPED)=COUNT BY CUADROS_DEPRESIVOS BY S1.
CROSSTABS
  /TABLES=S1 BY CUADROS_DEPRESIVOS
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI GAMMA.

GRAPH /BAR(GROUPED)=COUNT BY SEVERIDAD_DEPRESIVA BY S1.
CROSSTABS
  /TABLES=S1 BY SEVERIDAD_DEPRESIVA
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI GAMMA.

GRAPH /BAR(GROUPED)=COUNT BY C5a_22 BY S1.
CROSSTABS
  /TABLES=S1 BY C5a_22
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI GAMMA.

GRAPH /BAR(GROUPED)=COUNT BY C5b_22 BY S1.
CROSSTABS
  /TABLES=S1 BY C5b_22
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI GAMMA.

GRAPH /BAR(GROUPED)=COUNT BY C5c_22 BY S1.
CROSSTABS
  /TABLES=S1 BY C5c_22
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI GAMMA.

GRAPH /BAR(GROUPED)=COUNT BY CUADROS_DEPRESIVOS BY S2.
CROSSTABS
  /TABLES=S2 BY CUADROS_DEPRESIVOS
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI GAMMA.

GRAPH /BAR(GROUPED)=COUNT BY SEVERIDAD_DEPRESIVA BY S2.
CROSSTABS
  /TABLES=S2 BY SEVERIDAD_DEPRESIVA
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI GAMMA.

GRAPH /BAR(GROUPED)=COUNT BY C5a_22 BY S2.
CROSSTABS
  /TABLES=S2 BY C5a_22
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI GAMMA.

GRAPH /BAR(GROUPED)=COUNT BY C5b_22 BY S2.
CROSSTABS
  /TABLES=S2 BY C5b_22
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI GAMMA.

GRAPH /BAR(GROUPED)=COUNT BY C5c_22 BY S2.
CROSSTABS
  /TABLES=S2 BY C5c_22
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI GAMMA.

GRAPH /BAR(GROUPED)=COUNT BY CUADROS_DEPRESIVOS BY S3.
CROSSTABS
  /TABLES=S3 BY CUADROS_DEPRESIVOS
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI GAMMA.

GRAPH /BAR(GROUPED)=COUNT BY SEVERIDAD_DEPRESIVA BY S3.
CROSSTABS
  /TABLES=S3 BY SEVERIDAD_DEPRESIVA
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI GAMMA.

*Representaci�n severidad depresiva seg�n inter�s emocional percibido*

BEGIN PROGRAM Python.

import matplotlib.pyplot as plt
import numpy as np

# -----------------------------
# Datos (orden: Nada → Mucho)
# -----------------------------
interes = ["Nada", "Poco", "Ni mucho\nni poco", "Algo", "Mucho"]

sin_sintomas = [38.3, 29.5, 38.4, 63.9, 75.7]
leve = [13.8, 26.8, 23.9, 18.0, 15.2]
moderada = [21.4, 22.7, 21.5, 10.6, 5.3]
mod_grave = [16.1, 17.1, 13.3, 5.4, 2.5]
grave = [10.3, 4.0, 2.9, 2.2, 1.2]

x = np.arange(len(interes))

plt.figure(figsize=(12,6))

# Líneas
plt.plot(x, sin_sintomas, marker='o', label="Sin sintomatología")
plt.plot(x, leve, marker='o', label="Leve")
plt.plot(x, moderada, marker='o', label="Moderada")
plt.plot(x, mod_grave, marker='o', label="Moderadamente grave")
plt.plot(x, grave, marker='o', label="Grave")

# -----------------------------
# Desplazamientos manuales
# -----------------------------
off_sin = [1.8, 1.8, 1.8, 1.8, 1.8]
off_leve = [1.2, 1.8, 2.2, 1.4, 1.4]
off_moderada = [1.2, -1.8, -1.8, 1.2, 1.2]
off_mod_grave = [1.2, 1.2, 1.0, 1.0, 1.0]
off_grave = [1.0, 1.0, 1.0, 1.0, 1.0]

# -----------------------------
# Etiquetas en TODOS los puntos
# -----------------------------
for i, v in enumerate(sin_sintomas):
    plt.text(i, v + off_sin[i], f"{v:.1f}", ha='center', fontsize=10, fontweight='bold')

for i, v in enumerate(leve):
    plt.text(i, v + off_leve[i], f"{v:.1f}", ha='center', fontsize=10, fontweight='bold')

for i, v in enumerate(moderada):
    plt.text(i, v + off_moderada[i], f"{v:.1f}", ha='center', fontsize=10, fontweight='bold')

for i, v in enumerate(mod_grave):
    plt.text(i, v + off_mod_grave[i], f"{v:.1f}", ha='center', fontsize=10, fontweight='bold')

for i, v in enumerate(grave):
    plt.text(i, v + off_grave[i], f"{v:.1f}", ha='center', fontsize=10, fontweight='bold')

# -----------------------------
# Configuración
# -----------------------------
plt.xticks(x, interes)
plt.ylabel("Porcentaje (%)")
plt.xlabel("Interés percibido por parte de otras personas")
plt.title("Severidad depresiva según apoyo emocional percibido (%)")

plt.ylim(0, 85)
plt.legend()
plt.grid(axis="y", linestyle="--", alpha=0.4)

plt.tight_layout()
plt.show()

END PROGRAM.

GRAPH /BAR(GROUPED)=COUNT BY C5a_22 BY S3.
CROSSTABS
  /TABLES=S3 BY C5a_22
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI GAMMA.

GRAPH /BAR(GROUPED)=COUNT BY C5b_22 BY S3.
CROSSTABS
  /TABLES=S3 BY C5b_22
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI GAMMA.

GRAPH /BAR(GROUPED)=COUNT BY C5c_22 BY S3.
CROSSTABS
  /TABLES=S3 BY C5c_22
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED RESID
  /STATISTICS=CHISQ PHI GAMMA.

MEANS
  TABLES=INDICE_BIENESTAR BY S1 S2 S3
  /CELLS=MEAN STDDEV COUNT.

*Representaci�n Bienestar emocional | Red de apoyo, Apoyo Emocional, Vecinal*

BEGIN PROGRAM Python.

import matplotlib.pyplot as plt
import numpy as np

# -----------------------------
# DATOS
# -----------------------------

# 1. Red de apoyo
cat_red = ["Ninguna", "1-2", "3-5", "+5"]
val_red = [62.57, 68.77, 73.32, 76.62]

# 2. Interés percibido
cat_interes = ["Nada", "Poco", "Ni mucho ni poco", "Algo", "Mucho"]
val_interes = [54.44, 57.63, 65.86, 72.97, 74.90]

# 3. Apoyo vecinal
cat_vecinos = ["Muy difícil", "Difícil", "Es posible", "Fácil", "Muy fácil"]
val_vecinos = [61.79, 70.30, 70.28, 74.77, 77.80]

# -----------------------------
# FIGURA CON 3 SUBGRÁFICOS
# -----------------------------
fig, axes = plt.subplots(1, 3, figsize=(15,5), sharex=True)

# ---------- FUNCIÓN ----------
def lollipop(ax, categorias, valores, titulo):
    y = np.arange(len(categorias))
    
    ax.hlines(y, xmin=50, xmax=valores)
    ax.scatter(valores, y)
    
    for i, v in enumerate(valores):
        ax.text(v + 0.5, i, f"{v:.1f}", va='center', fontsize=10, fontweight='bold')
    
    ax.set_yticks(y)
    ax.set_yticklabels(categorias)
    ax.set_title(titulo)
    ax.grid(axis='x', linestyle='--', alpha=0.4)
    ax.set_xlim(50, 80)

# ---------- APLICAR ----------
lollipop(axes[0], cat_red, val_red, "Red de apoyo")
lollipop(axes[1], cat_interes, val_interes, "Apoyo emocional")
lollipop(axes[2], cat_vecinos, val_vecinos, "Apoyo vecinal")

# Etiqueta común
axes[0].set_ylabel("Nivel de apoyo")
fig.supxlabel("Bienestar emocional (media)")

plt.tight_layout()
plt.savefig(r"C:\Users\lydia\Desktop\bienestar_lollipop_triple.png", dpi=300)
plt.show()

END PROGRAM.
* =============================================
* AN�LISIS MULTIVARIANTES
* (sin ponderar: factorial y cluster)
* =============================================

WEIGHT OFF.


* ==========================================================
* AN�LISIS FACTORIAL - BLOQUE SALUD MENTAL 
*==========================================================

****
Previamente al an�lisis factorial, las variables de salud mental originalmente codificadas como cadenas
se transforman en variables num�ricas dicot�micas, recodificando la presencia del problema como 1 y su ausencia como 0, 
y tratando los valores no v�lidos como perdidos del sistema.
****

*Depresi�n

NUMERIC DEP_A_N DEP_12M_N DEP_DIAG_N (F1.0).

RECODE C5a_21 ("1"=1) ("2"=0) ("9"=SYSMIS) INTO DEP_A_N.
RECODE C5b_21 ("1"=1) ("2"=0) ("9"=SYSMIS) INTO DEP_12M_N.
RECODE C5c_21 ("1"=1) ("2"=0) ("9"=SYSMIS) INTO DEP_DIAG_N.

VARIABLE LABELS
 DEP_A_N "Depresi�n alguna vez (0=No,1=S�)"
 DEP_12M_N "Depresi�n �ltimos 12 meses (0=No,1=S�)"
 DEP_DIAG_N "Diagn�stico m�dico depresi�n (0=No,1=S�)".

VALUE LABELS DEP_A_N DEP_12M_N DEP_DIAG_N
 0 "No"
 1 "S�".

VARIABLE LEVEL DEP_A_N DEP_12M_N DEP_DIAG_N (ORDINAL).

EXECUTE.

*Ansiedad 

NUMERIC ANS_A_N ANS_12M_N ANS_DIAG_N (F1.0).

RECODE C5a_22 ("1"=1) ("2"=0) ("9"=SYSMIS) INTO ANS_A_N.
RECODE C5b_22 ("1"=1) ("2"=0) ("9"=SYSMIS) INTO ANS_12M_N.
RECODE C5c_22 ("1"=1) ("2"=0) ("9"=SYSMIS) INTO ANS_DIAG_N.

VARIABLE LABELS
 ANS_A_N "Ansiedad alguna vez (0=No,1=S�)"
 ANS_12M_N "Ansiedad �ltimos 12 meses (0=No,1=S�)"
 ANS_DIAG_N "Diagn�stico m�dico ansiedad (0=No,1=S�)".

VALUE LABELS ANS_A_N ANS_12M_N ANS_DIAG_N
 0 "No"
 1 "S�".

VARIABLE LEVEL ANS_A_N ANS_12M_N ANS_DIAG_N (ORDINAL).

EXECUTE.

*Uso sanitario

NUMERIC PSI_12M_N ANTI_N (F1.0).

RECODE I9_2 ("1"=1) ("2"=0) ("9"=SYSMIS) INTO PSI_12M_N.
RECODE K3_14a ("1"=1) ("2"=0) ("9"=SYSMIS) INTO ANTI_N.

VARIABLE LABELS
 PSI_12M_N "Visita psic�logo/psiquiatra �ltimos 12 meses (0=No,1=S�)"
 ANTI_N "Consumo antidepresivos (0=No,1=S�)".

VALUE LABELS PSI_12M_N ANTI_N
 0 "No"
 1 "S�".

VARIABLE LEVEL PSI_12M_N ANTI_N (ORDINAL).

EXECUTE.

* Severidad Depresiva: convertir de STRING a NUMERIC.

NUMERIC SEVERIDAD_N (F1.0).

RECODE SEVERIDAD_DEPRESIVA
  ("1"=1)
  ("2"=2)
  ("3"=3)
  ("4"=4)
  ("5"=5)
  ("9"=SYSMIS)
  INTO SEVERIDAD_N.

VARIABLE LABELS SEVERIDAD_N
  "Severidad depresiva (1=Ninguna, 5=Grave)".

VALUE LABELS SEVERIDAD_N
  1 "Ninguna"
  2 "Leve"
  3 "Moderada"
  4 "Moderadamente grave"
  5 "Grave".

VARIABLE LEVEL SEVERIDAD_N (ORDINAL).

EXECUTE.

* CUADROS DEPRESIVOS: cambio orden 

NUMERIC CUADROS_N2 (F1.0).

RECODE CUADROS_DEPRESIVOS
  ("3"=1)
  ("2"=2)
  ("1"=3)
  ("9"=SYSMIS)
  INTO CUADROS_N2.

VARIABLE LABELS CUADROS_N2
  "Cuadros depresivos (1=ninguno, 3=mayor)".

VALUE LABELS CUADROS_N2
  1 "Sin cuadro depresivo"
  2 "Otros cuadros depresivos"
  3 "Cuadro depresivo mayor".

VARIABLE LEVEL CUADROS_N2 (ORDINAL).

EXECUTE.

DESCRIPTIVES VARIABLES=
DEP_A_N DEP_12M_N DEP_DIAG_N
ANS_A_N ANS_12M_N ANS_DIAG_N
PSI_12M_N ANTI_N
SEVERIDAD_N CUADROS_N2.

***
En este an�lisis factorial se incluyen exclusivamente variables de salud mental 
* que comparten el mismo universo de referencia (toda la poblaci�n encuestada),
* evitando aquellas condicionadas a haber padecido previamente un trastorno 
* (como �ltimos 12 meses), ya que reducir�an 
* dr�sticamente el n�mero de casos v�lidos.

* Las variables incluidas son:
* - Depresi�n alguna vez (DEP_A_N)
* - Ansiedad alguna vez (ANS_A_N)
* - Visita a psic�logo/psiquiatra en los �ltimos 12 meses (PSI_12M_N)
* - Consumo de antidepresivos (ANTI_N)
* - Severidad depresiva (SEVERIDAD_N)
* - Cuadros depresivos activos (CUADROS_N2)

*Se prueban distintas rotaciones*

* ----------------------------------------------------------
* 1) VARIMAX
* ----------------------------------------------------------

FACTOR
  /VARIABLES=
    DEP_A_N
    ANS_A_N
    PSI_12M_N
    ANTI_N
    SEVERIDAD_N
    CUADROS_N2
  /MISSING=PAIRWISE
  /PRINT=KMO INITIAL EXTRACTION ROTATION
  /CRITERIA=MINEIGEN(1) ITERATE(25)
  /EXTRACTION=PC
  /ROTATION=VARIMAX
  /SAVE REG(ALL)
  /METHOD=CORRELATION.
 
* ----------------------------------------------------------
* 2) EQUAMAX
* ----------------------------------------------------------

FACTOR
  /VARIABLES= DEP_A_N ANS_A_N PSI_12M_N ANTI_N SEVERIDAD_N CUADROS_N2
  /MISSING=PAIRWISE
  /PRINT=KMO INITIAL EXTRACTION ROTATION FSCORE
  /CRITERIA=MINEIGEN(1) ITERATE(25)
  /EXTRACTION=PC
  /ROTATION=EQUAMAX
  /SAVE REG(ALL FAC_SM_EQUAMAX)
  /METHOD=CORRELATION.

* ----------------------------------------------------------
* 3) OBLIMIN (oblicua)
* ----------------------------------------------------------

FACTOR
  /VARIABLES= DEP_A_N ANS_A_N PSI_12M_N ANTI_N SEVERIDAD_N CUADROS_N2
  /MISSING=PAIRWISE
  /PRINT=KMO INITIAL EXTRACTION ROTATION FSCORE CORRELATION
  /CRITERIA=MINEIGEN(1) ITERATE(25)
  /EXTRACTION=PC
  /ROTATION=OBLIMIN
  /SAVE REG(ALL FAC_SM_OBLIMIN)
  /METHOD=CORRELATION.


* ----------------------------------------------------------
* 4) EJES PRINCIPALES (PAF) - VARIMAX
* Comparaci�n con Componentes Principales
* ----------------------------------------------------------.

FACTOR
  /VARIABLES=
    DEP_A_N
    ANS_A_N
    PSI_12M_N
    ANTI_N
    SEVERIDAD_N
    CUADROS_N2
  /MISSING=PAIRWISE
  /PRINT=KMO INITIAL EXTRACTION ROTATION FSCORE
  /CRITERIA=MINEIGEN(1) ITERATE(25)
  /EXTRACTION=PAF
  /ROTATION=VARIMAX
  /SAVE REG(ALL FAC_SM_PAF)
  /METHOD=CORRELATION.



* ==========================================================
* AN�LISIS FACTORIAL - APOYO SOCIAL (S1_N5, S2_N, S3_N)
* Se realizan dos extracciones para comparar resultados:
*   1) Componentes Principales (PC)
*   2) Ejes Principales (PAF)

* ==========================================================
*PREPARACI�N VARIABLES

*Recodificaci�n de S1, S2 y S3 a la misma direcci�n*
**Conseguir que en las tres variables se cumpla lo mismo:
*** Valores altos = m�s apoyo social
*** Valores bajos = menos apoyo social

STRING S1_REC (A1).
COMPUTE S1_REC = S1.
VARIABLE LABELS S1_REC "Rec. Apoyo social: personas con las que puede contar".
VALUE LABELS S1_REC
  1 "Ninguna"
  2 "Una o dos personas"
  3 "De 3 a 5 personas"
  4 "M�s de 5 personas".
VARIABLE LEVEL S1_REC (ORDINAL).
EXECUTE.

MISSING VALUES
        S1_REC
        ('9').
EXECUTE.

STRING S2_REC (A1).

RECODE S2 
     ("1"="5")
      ("2"="4")
      ("3"="3")
      ("4"="2")
      ("5"="1")
INTO S2_REC.

VARIABLE LABELS S2_REC "Rec. Apoyo social: inter?s percibido de los dem?s".
VALUE LABELS S2_REC
  1 "Nada"
  2 "Poco"
  3 "Ni mucho ni poco"
  4 "Algo"
  5 "Mucho".
VARIABLE LEVEL S2_REC (ORDINAL).
EXECUTE.

MISSING VALUES
        S2_REC
        ('9').
EXECUTE.

STRING S3_REC (A1).
RECODE S3
     ("1"="5")
      ("2"="4")
      ("3"="3")
      ("4"="2")
      ("5"="1")
INTO S3_REC.
VARIABLE LABELS S3_REC "Rec. Apoyo social: facilidad para obtener ayuda vecinal (recodificada)".
VALUE LABELS S3_REC
  1 "Muy dif�cil"
  2 "Dificil"
  3 "Es posible"
  4 "F�cil"
  5 "Muy f�cil".
VARIABLE LEVEL S3_REC (ORDINAL).
EXECUTE.

MISSING VALUES
        S3_REC
        ('9').
EXECUTE.

NUMERIC S1_N (F1.0) S2_N (F1.0) S3_N (F1.0).

IF (RTRIM(S1_REC) <> "") S1_N = NUMBER(S1_REC, F1.0).
IF (RTRIM(S2_REC) <> "") S2_N = NUMBER(S2_REC, F1.0).
IF (RTRIM(S3_REC) <> "") S3_N = NUMBER(S3_REC, F1.0).

EXECUTE.

RECODE S1_N S2_N S3_N (9=SYSMIS).
EXECUTE.

FREQUENCIES VARIABLES=S1_N S2_N S3_N.

COMPUTE S1_N5 = 1 + (S1_N - 1) * (4/3).
VARIABLE LABELS S1_N5 
  "Apoyo social: personas con las que puede contar (reescalada 1-5)".
VARIABLE LEVEL S1_N5 (SCALE).
EXECUTE.

DESCRIPTIVES VARIABLES=S1_N S1_N5.

*-----------------------------------------------------
* 1) EXTRACCI�N POR COMPONENTES PRINCIPALES (PC)
* ----------------------------------------------------------

FACTOR
  /VARIABLES = S1_N5 S2_N S3_N
  /MISSING = PAIRWISE
  /PRINT = KMO INITIAL EXTRACTION ROTATION FSCORE
  /CRITERIA = MINEIGEN(1) ITERATE(25)
  /EXTRACTION = PC
  /ROTATION = NOROTATE
  /SAVE REG(ALL FAC_APOYO_PC)
  /METHOD = CORRELATION.

* ----------------------------------------------------------
* 2) EXTRACCI�N POR EJES PRINCIPALES (PAF)
* ----------------------------------------------------------

FACTOR
  /VARIABLES = S1_N5 S2_N S3_N
  /MISSING = PAIRWISE
  /PRINT = KMO INITIAL EXTRACTION ROTATION FSCORE
  /CRITERIA = MINEIGEN(1) ITERATE(25)
  /EXTRACTION = PAF
  /ROTATION = NOROTATE
  /SAVE REG(ALL FAC_APOYO_PAF)
  /METHOD = CORRELATION.

*Representaci�n Factores en Python y shapefile para Geoda*

* ==========================================================
* AN�LISIS ESPACIAL POR COMUNIDAD AUTÓNOMA — ENSE 2023
*
* REQUISITOS PREVIOS (instalar una sola vez en terminal/cmd):
*   pip install geopandas mapclassify
*   (matplotlib, pandas, numpy ya los tienes instalados)
*
* OUTPUTS generados en C:\Users\lydia\Desktop\mapas_ccaa\:
*   - mapa_depresion.png
*   - mapa_ansiedad.png
*   - mapa_bienestar.png
*   - mapa_factor1_morbilidad.png
*   - mapa_factor2_gravedad.png
*   - mapa_cluster1_grave.png
*   - mapa_apoyo_social.png
*   - tabla_ccaa_agregada.csv
*   - ccaa_salud_mental.shp  (para GeoDa)
* ==========================================================

BEGIN PROGRAM PYTHON3.
import sys
sys.path.append(r'C:\Users\lydia\AppData\Roaming\Python\Python310\site-packages')

import os
import warnings
warnings.filterwarnings('ignore')

import spss
import spssdata
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
from matplotlib.colors import Normalize
from matplotlib.cm import ScalarMappable
from matplotlib.gridspec import GridSpec
from mpl_toolkits.axes_grid1.inset_locator import inset_axes

# ----------------------------------------------------------
# CONFIGURACI�N
# ----------------------------------------------------------

RUTA_SALIDA = r'C:\Users\lydia\Desktop\mapas_ccaa'
os.makedirs(RUTA_SALIDA, exist_ok=True)

CCAA_NOMBRES = {
    '01': 'Andaluc�a',    '02': 'Arag�n',
    '03': 'Asturias',     '04': 'Baleares',
    '05': 'Canarias',     '06': 'Cantabria',
    '07': 'Castilla y Le�n', '08': 'Castilla-La Mancha',
    '09': 'Catalu�a',     '10': 'C. Valenciana',
    '11': 'Extremadura',  '12': 'Galicia',
    '13': 'Madrid',       '14': 'Murcia',
    '15': 'Navarra',      '16': 'Pa�s Vasco',
    '17': 'La Rioja',     '18': 'Ceuta',
    '19': 'Melilla',
}

# ----------------------------------------------------------
# BLOQUE 1: EXTRAER DATOS DESDE SPSS
# ----------------------------------------------------------

VARS_SOLICITAR = [
    'CCAA',
    'DEP_A_N', 'ANS_A_N', 'PSI_12M_N', 'ANTI_N',
    'INDICE_BIENESTAR', 'SEVERIDAD_N',
    'FAC1_1', 'FAC2_1',
    'FAC_APOYO_PC1',
    'CLUS4'
]

n_vars = spss.GetVariableCount()
vars_existentes = [spss.GetVariableName(i).upper() for i in range(n_vars)]
vars_a_extraer = [v for v in VARS_SOLICITAR if v.upper() in vars_existentes]
vars_faltantes  = [v for v in VARS_SOLICITAR if v.upper() not in vars_existentes]

if vars_faltantes:
    print("AVISO � Variables no encontradas (se omiten):")
    print("  " + ", ".join(vars_faltantes))

print(f"Extrayendo {len(vars_a_extraer)} variables de SPSS...")
datos = spssdata.Spssdata(vars_a_extraer)
rows  = [r for r in datos]
datos.close()

df = pd.DataFrame(rows, columns=vars_a_extraer)
print(f"Casos totales extra�dos: {len(df):,}")

# ----------------------------------------------------------
# BLOQUE 2: LIMPIEZA
# ----------------------------------------------------------

def normalizar_ccaa(val):
    try:
        if val is None: return None
        v = str(val).strip().replace('.0', '').zfill(2)
        return v if v in CCAA_NOMBRES else None
    except:
        return None

df['CCAA_COD']    = df['CCAA'].apply(normalizar_ccaa)
df['CCAA_NOMBRE'] = df['CCAA_COD'].map(CCAA_NOMBRES)

n_validos = df['CCAA_COD'].notna().sum()
print(f"Casos con CCAA v�lida: {n_validos:,}")

if n_validos == 0:
    print("ATENCI�N: Ning�n caso tiene CCAA v�lida.")
    print("Valores �nicos de CCAA en el dataset:")
    print(df['CCAA'].value_counts().head(25))

vars_numericas = [v for v in vars_a_extraer if v != 'CCAA']
for v in vars_numericas:
    if v in df.columns:
        df[v] = pd.to_numeric(df[v], errors='coerce')
        df.loc[df[v].isin([9.0, 99.0, 999.0]), v] = np.nan

# ----------------------------------------------------------
# BLOQUE 3: AGREGACI�N POR CCAA
# ----------------------------------------------------------

def prevalencia(serie):
    n = serie.notna().sum()
    k = (serie == 1).sum()
    if n == 0:
        return pd.Series({'prev': np.nan, 'ic_low': np.nan,
                          'ic_high': np.nan, 'n': 0})
    p = k / n
    z = 1.96
    c = (p + z**2/(2*n)) / (1 + z**2/n)
    m = z * np.sqrt(p*(1-p)/n + z**2/(4*n**2)) / (1 + z**2/n)
    return pd.Series({
        'prev':    round(p * 100, 2),
        'ic_low':  round((c - m) * 100, 2),
        'ic_high': round((c + m) * 100, 2),
        'n':       int(n)
    })

df_ok = df[df['CCAA_COD'].notna()].copy()
resultados = []

VARS_PREV  = ['DEP_A_N', 'ANS_A_N', 'PSI_12M_N', 'ANTI_N']
VARS_MEDIA = ['INDICE_BIENESTAR', 'SEVERIDAD_N',
              'FAC1_1', 'FAC2_1', 'FAC_APOYO_PC1']

for cod, grupo in df_ok.groupby('CCAA_COD'):
    fila = {
        'CCAA_COD':    cod,
        'CCAA_NOMBRE': CCAA_NOMBRES.get(cod, cod),
        'N_TOTAL':     len(grupo)
    }
    for v in VARS_PREV:
        if v in grupo.columns:
            res = prevalencia(grupo[v])
            fila[f'{v}_prev']    = res['prev']
            fila[f'{v}_ic_low']  = res['ic_low']
            fila[f'{v}_ic_high'] = res['ic_high']
            fila[f'{v}_n']       = res['n']
    for v in VARS_MEDIA:
        if v in grupo.columns:
            fila[f'{v}_media'] = round(grupo[v].mean(), 4) \
                                 if grupo[v].notna().sum() > 0 else np.nan
            fila[f'{v}_n']     = int(grupo[v].notna().sum())
    if 'CLUS4' in grupo.columns:
        clus_ok = grupo['CLUS4'].dropna()
        n_clus  = len(clus_ok)
        for k in [1, 2, 3, 4]:
            fila[f'CLUS4_C{k}_n']   = int((clus_ok == k).sum())
            fila[f'CLUS4_C{k}_pct'] = round((clus_ok == k).sum() / n_clus * 100, 2) \
                                       if n_clus > 0 else np.nan
    resultados.append(fila)

df_ccaa = pd.DataFrame(resultados).sort_values('CCAA_COD').reset_index(drop=True)

ruta_csv = os.path.join(RUTA_SALIDA, 'tabla_ccaa_agregada.csv')
df_ccaa.to_csv(ruta_csv, index=False, encoding='utf-8-sig')
print(f"\nTabla agregada guardada: {ruta_csv}")
print(f"{len(df_ccaa.columns)} columnas, {len(df_ccaa)} CCAA")

# ----------------------------------------------------------
# BLOQUE 4: CARGAR ARCHIVO GEOESPACIAL
# ----------------------------------------------------------

import glob
import geopandas as gpd
from shapely.geometry import Point

RUTA_SHP_DIR = os.path.join(RUTA_SALIDA, 'shapefiles')
os.makedirs(RUTA_SHP_DIR, exist_ok=True)

archivos_geo = (
    glob.glob(os.path.join(RUTA_SHP_DIR, '*.json'))   +
    glob.glob(os.path.join(RUTA_SHP_DIR, '*.geojson')) +
    glob.glob(os.path.join(RUTA_SHP_DIR, '*.shp'))
)

if not archivos_geo:
    print("\n*** ARCHIVO GEOESPACIAL NO ENCONTRADO ***")
    raise FileNotFoundError("No se encontr� ning�n archivo geoespacial.")

ARCHIVO_GEO = archivos_geo[0]
print(f"\nArchivo encontrado: {os.path.basename(ARCHIVO_GEO)}")
gdf = gpd.read_file(ARCHIVO_GEO)
print(f"Filas: {len(gdf)} | Columnas: {list(gdf.columns)}")

# Mapeo HASC_1 ? c�digo ENSE
HASC_A_ENSE = {
    'ES.AN': '01', 'ES.AR': '02', 'ES.AS': '03',
    'ES.PM': '04', 'ES.CN': '05', 'ES.CB': '06',
    'ES.CL': '07', 'ES.CM': '08', 'ES.CT': '09',
    'ES.VC': '10', 'ES.EX': '11', 'ES.GA': '12',
    'ES.MD': '13', 'ES.MU': '14', 'ES.NA': '15',
    'ES.PV': '16', 'ES.LO': '17', 'ES.CE': '18',
    'ES.ML': '19',
}

gdf['CCAA_COD_GEO'] = gdf['HASC_1'].map(HASC_A_ENSE)

sin_mapear = gdf[gdf['CCAA_COD_GEO'].isna()]['HASC_1'].tolist()
if sin_mapear:
    print(f"Sin mapear en GeoJSON: {sin_mapear}")
else:
    print("Todas las CCAA del GeoJSON mapeadas correctamente.")

# ----------------------------------------------------------
# A�ADIR CEUTA MANUALMENTE SI NO EST� EN EL GEOJSON
# Ceuta: lon -5.31, lat 35.89
# ----------------------------------------------------------
if '18' not in gdf['CCAA_COD_GEO'].values:
    print("Ceuta no encontrada en GeoJSON � a�adiendo manualmente como punto.")
    from shapely.geometry import Point
    ceuta_geom = Point(-5.31, 35.89).buffer(0.08)  # c�rculo aproximado
    fila_ceuta = gpd.GeoDataFrame({
        'GID_1':        ['ESP.CE_1'],
        'GID_0':        ['ESP'],
        'COUNTRY':      ['Spain'],
        'NAME_1':       ['Ceuta'],
        'VARNAME_1':    [''],
        'NL_NAME_1':    [''],
        'TYPE_1':       ['Ciudad aut�noma'],
        'ENGTYPE_1':    ['Autonomous city'],
        'CC_1':         ['18'],
        'HASC_1':       ['ES.CE'],
        'ISO_1':        ['ES-CE'],
        'CCAA_COD_GEO': ['18'],
        'geometry':     [ceuta_geom]
    }, crs=gdf.crs)
    gdf = pd.concat([gdf, fila_ceuta], ignore_index=True)
    print("  Ceuta a�adida correctamente.")

gdf_merged = gdf.merge(df_ccaa, left_on='CCAA_COD_GEO',
                        right_on='CCAA_COD', how='left')

sin_datos = gdf_merged[gdf_merged['N_TOTAL'].isna()]['HASC_1'].tolist()
if sin_datos:
    print(f"AVISO � Sin datos en df_ccaa para: {sin_datos}")
else:
    print("Merge completado: todas las CCAA tienen datos.")

# ----------------------------------------------------------
# BLOQUE 5: FUNCI�N DE MAPA COROPL�TICO
# ----------------------------------------------------------

def mapa_coropletico(gdf_data, variable, titulo, etiqueta_color,
                     nombre_archivo, cmap='YlOrRd', fmt='{:.1f}%',
                     nota_fuente=True):

    vals = gdf_data[variable].dropna()
    if len(vals) == 0:
        print(f"  AVISO: No hay datos para '{variable}', se omite.")
        return

    vmin, vmax = vals.min(), vals.max()

    val_ceuta, val_melilla = None, None
    for _, row in gdf_data.iterrows():
        if pd.isna(row.get(variable)):
            continue
        cod = str(row.get('CCAA_COD_GEO', '')).zfill(2)
        if cod == '18':
            val_ceuta = row[variable]
        elif cod == '19':
            val_melilla = row[variable]

    if val_ceuta is None:
        fila = df_ccaa[df_ccaa['CCAA_COD'] == '18']
        if not fila.empty and variable in fila.columns:
            v = fila[variable].values[0]
            if not pd.isna(v):
                val_ceuta = v

    if val_melilla is None:
        fila = df_ccaa[df_ccaa['CCAA_COD'] == '19']
        if not fila.empty and variable in fila.columns:
            v = fila[variable].values[0]
            if not pd.isna(v):
                val_melilla = v

    print(f"  Ceuta: {fmt.format(val_ceuta) if val_ceuta is not None else 'sin dato'} | "
          f"Melilla: {fmt.format(val_melilla) if val_melilla is not None else 'sin dato'}")

    fig = plt.figure(figsize=(16, 11))
    # CAMBIO 1: fondo blanco puro igual que Word (#FFFFFF)
    fig.patch.set_facecolor('#FFFFFF')

    gs = GridSpec(
        2, 3,
        figure=fig,
        height_ratios=[3.5, 1],
        width_ratios=[1, 1, 1],
        hspace=0.05,
        wspace=0.05
    )

    ax = fig.add_subplot(gs[0, :])
    # CAMBIO 2: fondo del oc�ano tambi�n blanco
    ax.set_facecolor('#FFFFFF')

    gdf_data.plot(
        column=variable, ax=ax, cmap=cmap,
        vmin=vmin, vmax=vmax,
        linewidth=0.8, edgecolor='white',
        missing_kwds={'color': '#CCCCCC'}
    )
    ax.set_xlim(-9.5, 4.5)
    ax.set_ylim(36.0, 44.0)
    ax.set_axis_off()
    ax.set_title(titulo, fontsize=13, fontweight='bold',
                 pad=12, color='#1a1a1a')

    if nota_fuente:
        ax.annotate(
            'Fuente: ENSE 2023 � Ministerio de Sanidad / INE',
            xy=(0.01, -0.04), xycoords='axes fraction',
            fontsize=8, color='#555555', style='italic'
        )

    for _, row in gdf_data.iterrows():
        if pd.isna(row.get(variable)) or row.geometry is None:
            continue
        cod = str(row.get('CCAA_COD_GEO', '')).zfill(2)
        if cod in ['18', '19']:
            continue
        try:
            centroid = row.geometry.centroid
            x, y = centroid.x, centroid.y
            if -9.5 <= x <= 4.5 and 36.0 <= y <= 44.0:
                ax.annotate(
                    fmt.format(row[variable]),
                    xy=(x, y),
                    ha='center', va='center',
                    fontsize=6.5, fontweight='bold', color='#1a1a1a',
                    bbox=dict(boxstyle='round,pad=0.12', fc='white',
                              alpha=0.65, lw=0, zorder=4)
                )
        except:
            pass

    y_pos = -0.10

    if val_ceuta is not None:
        ax.annotate(
            f"Ceuta: {fmt.format(val_ceuta)}",
            xy=(0.28, y_pos),
            xycoords='axes fraction',
            ha='center', va='bottom',
            fontsize=8, fontweight='bold', color='#1a1a1a',
            bbox=dict(boxstyle='round,pad=0.35', fc='white',
                      alpha=0.95, lw=0.8, edgecolor='#999999')
        )

    if val_melilla is not None:
        ax.annotate(
            f"Melilla: {fmt.format(val_melilla)}",
            xy=(0.50, y_pos),
            xycoords='axes fraction',
            ha='center', va='bottom',
            fontsize=8, fontweight='bold', color='#1a1a1a',
            bbox=dict(boxstyle='round,pad=0.35', fc='white',
                      alpha=0.95, lw=0.8, edgecolor='#999999')
        )

    ax_can = fig.add_subplot(gs[1, 0])
    # CAMBIO 3: fondo Canarias tambi�n blanco
    ax_can.set_facecolor('#FFFFFF')

    gdf_data.plot(
        column=variable, ax=ax_can, cmap=cmap,
        vmin=vmin, vmax=vmax,
        linewidth=0.8, edgecolor='white',
        missing_kwds={'color': '#CCCCCC'}
    )
    ax_can.set_xlim(-18.2, -13.3)
    ax_can.set_ylim(27.6, 29.5)
    ax_can.set_axis_off()
    # CAMBIO 4: t�tulo de Canarias pegado abajo con pad=0
    ax_can.set_title('Canarias', fontsize=9, color='#333333', pad=0,
                     loc='center', y=-0.08)

    for spine in ax_can.spines.values():
        spine.set_edgecolor('#666666')
        spine.set_linewidth(1.2)
        spine.set_visible(True)

    for _, row in gdf_data.iterrows():
        if pd.isna(row.get(variable)) or row.geometry is None:
            continue
        cod = str(row.get('CCAA_COD_GEO', '')).zfill(2)
        if cod == '05':
            try:
                centroid = row.geometry.centroid
                x, y = centroid.x, centroid.y
                if -18.2 <= x <= -13.3 and 27.6 <= y <= 29.5:
                    ax_can.annotate(
                        fmt.format(row[variable]),
                        xy=(x, y),
                        ha='center', va='center',
                        fontsize=7, fontweight='bold', color='#1a1a1a',
                        bbox=dict(boxstyle='round,pad=0.12', fc='white',
                                  alpha=0.65, lw=0, zorder=4)
                    )
            except:
                pass

    for col in [1, 2]:
        ax_empty = fig.add_subplot(gs[1, col])
        ax_empty.set_axis_off()
        # CAMBIO 5: ejes vac�os tambi�n blancos
        ax_empty.set_facecolor('#FFFFFF')

    norm = Normalize(vmin=vmin, vmax=vmax)
    sm   = ScalarMappable(cmap=cmap, norm=norm)
    sm.set_array([])
    cbar = fig.colorbar(sm, ax=ax, fraction=0.025,
                        pad=0.02, shrink=0.7)
    cbar.set_label(etiqueta_color, fontsize=11)
    cbar.ax.tick_params(labelsize=9)

    ruta_png = os.path.join(RUTA_SALIDA, nombre_archivo)
    plt.savefig(ruta_png, dpi=200, bbox_inches='tight',
                # CAMBIO 6: guardar tambi�n con fondo blanco
                facecolor='white')
    plt.show()
    plt.close()
    print(f"  Mapa guardado: {ruta_png}")


# ----------------------------------------------------------
# BLOQUE 6: GENERAR LOS MAPAS
# ----------------------------------------------------------

print("\nGenerando mapas...")

if 'DEP_A_N_prev' in gdf_merged.columns:
    mapa_coropletico(
        gdf_merged, 'DEP_A_N_prev',
        titulo='Prevalencia de depresi�n por CCAA � ENSE 2023',
        etiqueta_color='Prevalencia (%)',
        nombre_archivo='mapa_depresion.png',
        cmap='YlOrRd', fmt='{:.1f}%'
    )

if 'ANS_A_N_prev' in gdf_merged.columns:
    mapa_coropletico(
        gdf_merged, 'ANS_A_N_prev',
        titulo='Prevalencia de ansiedad cr�nica por CCAA � ENSE 2023',
        etiqueta_color='Prevalencia (%)',
        nombre_archivo='mapa_ansiedad.png',
        cmap='YlOrRd', fmt='{:.1f}%'
    )

if 'INDICE_BIENESTAR_media' in gdf_merged.columns:
    mapa_coropletico(
        gdf_merged, 'INDICE_BIENESTAR_media',
        titulo='�ndice de bienestar emocional medio por CCAA � ENSE 2023',
        etiqueta_color='Puntuaci�n media',
        nombre_archivo='mapa_bienestar.png',
        cmap='RdYlGn', fmt='{:.2f}'
    )

if 'FAC1_1_media' in gdf_merged.columns:
    mapa_coropletico(
        gdf_merged, 'FAC1_1_media',
        titulo='Factor 1: Historial Cl�nico y Uso de Servicios Sanitarios � ENSE 2023',
        etiqueta_color='Puntuaci�n factorial media',
        nombre_archivo='mapa_factor1_morbilidad.png',
        cmap='YlOrRd', fmt='{:.3f}'
    )

if 'FAC2_1_media' in gdf_merged.columns:
    mapa_coropletico(
        gdf_merged, 'FAC2_1_media',
        titulo='Factor 2: Gravedad y Sintomatolog�a Aguda � ENSE 2023',
        etiqueta_color='Puntuaci�n factorial media',
        nombre_archivo='mapa_factor2_gravedad.png',
        cmap='YlOrRd', fmt='{:.3f}'
    )

if 'CLUS4_C1_pct' in gdf_merged.columns:
    mapa_coropletico(
        gdf_merged, 'CLUS4_C1_pct',
        titulo="% Cl�ster 1 'Alta morbilidad psiqui�trica' por CCAA � ENSE 2023",
        etiqueta_color='% de la CCAA en C1',
        nombre_archivo='mapa_cluster1.png',
        cmap='Reds', fmt='{:.1f}%'
    )

if 'CLUS4_C2_pct' in gdf_merged.columns:
    mapa_coropletico(
        gdf_merged, 'CLUS4_C2_pct',
        titulo="% Cl�ster 2 'Cuadro depresivo grave' por CCAA � ENSE 2023",
        etiqueta_color='% de la CCAA en C2',
        nombre_archivo='mapa_cluster2.png',
        cmap='Reds', fmt='{:.1f}%'
    )

if 'FAC_APOYO_PC1_media' in gdf_merged.columns:
    mapa_coropletico(
        gdf_merged, 'FAC_APOYO_PC1_media',
        titulo='Factor 3: Factor de apoyo social percibido � ENSE 2023',
        etiqueta_color='Puntuaci�n factorial media',
        nombre_archivo='mapa_apoyo_social.png',
        cmap='RdYlGn', fmt='{:.3f}'
    )
# ----------------------------------------------------------
# BLOQUE 7: EXPORTAR SHAPEFILE PARA GEODA
# ----------------------------------------------------------
print("\nExportando shapefile para GeoDa...")

rename_geoda = {
    'DEP_A_N_prev':           'DEP_prev',
    'ANS_A_N_prev':           'ANS_prev',
    'PSI_12M_N_prev':         'PSI_prev',
    'ANTI_N_prev':            'ANTI_prev',
    'INDICE_BIENESTAR_media': 'BIENEST_M',
    'SEVERIDAD_N_media':      'SEV_M',
    'FAC1_1_media':           'FAC1_M',
    'FAC2_1_media':           'FAC2_M',
    'FAC_APOYO_PC1_media':    'APOYO_M',
    'CLUS4_C1_pct':           'C1_PCT',
    'CLUS4_C2_pct':           'C2_PCT',
    'CLUS4_C3_pct':           'C3_PCT',
    'CLUS4_C4_pct':           'C4_PCT',
    'CCAA_COD':               'CCAA_COD',
    'CCAA_NOMBRE':            'CCAA_NOM',
    'N_TOTAL':                'N_TOTAL',
}

cols_querer = ['geometry', 'CCAA_NOMBRE'] + [
    c for c in rename_geoda.keys() if c in gdf_merged.columns
]
cols_sin_dup = []
vistos = set()
for c in cols_querer:
    if c not in vistos:
        cols_sin_dup.append(c)
        vistos.add(c)

gdf_geoda = gdf_merged[cols_sin_dup].copy()
gdf_geoda = gdf_geoda.loc[:, ~gdf_geoda.columns.duplicated()]
gdf_geoda = gdf_geoda.rename(columns=rename_geoda)
gdf_geoda.insert(0, 'ID', range(1, len(gdf_geoda) + 1))

ruta_shp = os.path.join(RUTA_SALIDA, 'ccaa_salud_mental.shp')
gdf_geoda.to_file(ruta_shp, encoding='utf-8')
print(f"  Shapefile guardado: {ruta_shp}")

ruta_csv_geoda = os.path.join(RUTA_SALIDA, 'ccaa_geoda.csv')
df_ccaa.to_csv(ruta_csv_geoda, index=False, encoding='utf-8-sig')
print(f"  CSV de respaldo guardado: {ruta_csv_geoda}")

print("\n" + "="*55)
print("PROCESO COMPLETADO")
print(f"Outputs en: {RUTA_SALIDA}")
print("="*55)
print("""
PR�XIMO PASO � GeoDa:
  1. File > Open Spatial Layer > ccaa_salud_mental.shp
  2. Tools > Weights Manager > Create > Queen
  3. Space > Univariate Moran's I
  4. Space > Univariate Local Moran's I (LISA)
  Variables clave: DEP_prev, ANS_prev, BIENEST_M, C1_PCT, APOYO_M
  Nota: usa 999 permutaciones con n=19 CCAA
""")

END PROGRAM.

**Aplicando factor de elevaci�n**
    
BEGIN PROGRAM PYTHON3.
import sys
sys.path.append(r'C:\Users\lydia\AppData\Roaming\Python\Python310\site-packages')

import os
import warnings
warnings.filterwarnings('ignore')

import spss
import spssdata
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
from matplotlib.colors import Normalize
from matplotlib.cm import ScalarMappable
from matplotlib.gridspec import GridSpec

# ----------------------------------------------------------
# CONFIGURACI�N
# ----------------------------------------------------------

RUTA_SALIDA = r'C:\Users\lydia\Desktop\mapas_ccaa'
os.makedirs(RUTA_SALIDA, exist_ok=True)

CCAA_NOMBRES = {
    '01': 'Andaluc�a',    '02': 'Arag�n',
    '03': 'Asturias',     '04': 'Baleares',
    '05': 'Canarias',     '06': 'Cantabria',
    '07': 'Castilla y Le�n', '08': 'Castilla-La Mancha',
    '09': 'Catalu�a',     '10': 'C. Valenciana',
    '11': 'Extremadura',  '12': 'Galicia',
    '13': 'Madrid',       '14': 'Murcia',
    '15': 'Navarra',      '16': 'Pa�s Vasco',
    '17': 'La Rioja',     '18': 'Ceuta',
    '19': 'Melilla',
}

# ----------------------------------------------------------
# BLOQUE 1: EXTRAER DATOS DESDE SPSS
# ----------------------------------------------------------

VARS_SOLICITAR = [
    'CCAA',
    'FACTORADULTO',
    'DEP_A_N', 'ANS_A_N', 'PSI_12M_N', 'ANTI_N',
    'INDICE_BIENESTAR', 'SEVERIDAD_N',
    'FAC1_1', 'FAC2_1',
    'FAC_APOYO_PC1',
    'CLUS4'
]

n_vars = spss.GetVariableCount()
vars_existentes = [spss.GetVariableName(i).upper() for i in range(n_vars)]
vars_a_extraer = [v for v in VARS_SOLICITAR if v.upper() in vars_existentes]
vars_faltantes = [v for v in VARS_SOLICITAR if v.upper() not in vars_existentes]

if vars_faltantes:
    print("AVISO � Variables no encontradas y se omiten:")
    print("  " + ", ".join(vars_faltantes))

print(f"Extrayendo {len(vars_a_extraer)} variables de SPSS...")
datos = spssdata.Spssdata(vars_a_extraer)
rows = [r for r in datos]
datos.close()

df = pd.DataFrame(rows, columns=vars_a_extraer)
print(f"Casos totales extra�dos: {len(df):,}")

# ----------------------------------------------------------
# BLOQUE 2: LIMPIEZA
# ----------------------------------------------------------

def normalizar_ccaa(val):
    try:
        if val is None:
            return None
        v = str(val).strip().replace('.0', '').zfill(2)
        return v if v in CCAA_NOMBRES else None
    except:
        return None

df['CCAA_COD'] = df['CCAA'].apply(normalizar_ccaa)
df['CCAA_NOMBRE'] = df['CCAA_COD'].map(CCAA_NOMBRES)

n_validos = df['CCAA_COD'].notna().sum()
print(f"Casos con CCAA v�lida: {n_validos:,}")

if n_validos == 0:
    print("ATENCI�N: Ning�n caso tiene CCAA v�lida.")
    print("Valores �nicos de CCAA en el dataset:")
    print(df['CCAA'].value_counts().head(25))

vars_numericas = [v for v in vars_a_extraer if v != 'CCAA']
for v in vars_numericas:
    if v in df.columns:
        df[v] = pd.to_numeric(df[v], errors='coerce')
        df.loc[df[v].isin([9.0, 99.0, 999.0]), v] = np.nan

# Asegurar que el factor de ponderaci�n sea num�rico y v�lido
if 'FACTORADULTO' not in df.columns:
    raise ValueError("No se encontr� FACTORADULTO. No se pueden calcular agregados ponderados.")

df['FACTORADULTO'] = pd.to_numeric(df['FACTORADULTO'], errors='coerce')
df.loc[df['FACTORADULTO'] <= 0, 'FACTORADULTO'] = np.nan

# ----------------------------------------------------------
# BLOQUE 3: FUNCIONES DE AGREGACI�N PONDERADA
# ----------------------------------------------------------

def media_ponderada(serie, pesos):
    mask = serie.notna() & pesos.notna()
    if mask.sum() == 0:
        return np.nan
    return np.average(serie[mask], weights=pesos[mask])

def prevalencia_ponderada(serie, pesos):
    """
    Para variables dicot�micas codificadas 0/1.
    Devuelve porcentaje ponderado de casos con valor 1.
    """
    mask = serie.notna() & pesos.notna()
    if mask.sum() == 0:
        return pd.Series({'prev': np.nan, 'n': 0, 'n_pond': np.nan})
    
    p = np.average(serie[mask], weights=pesos[mask])
    return pd.Series({
        'prev': round(p * 100, 2),
        'n': int(mask.sum()),
        'n_pond': round(pesos[mask].sum(), 0)
    })

# ----------------------------------------------------------
# BLOQUE 4: AGREGACI�N PONDERADA POR CCAA
# ----------------------------------------------------------

df_ok = df[df['CCAA_COD'].notna()].copy()
resultados = []

VARS_PREV = ['DEP_A_N', 'ANS_A_N', 'PSI_12M_N', 'ANTI_N']

VARS_MEDIA = [
    'INDICE_BIENESTAR',
    'SEVERIDAD_N',
    'FAC1_1',
    'FAC2_1',
    'FAC_APOYO_PC1'
]

for cod, grupo in df_ok.groupby('CCAA_COD'):
    w = grupo['FACTORADULTO']

    fila = {
        'CCAA_COD': cod,
        'CCAA_NOMBRE': CCAA_NOMBRES.get(cod, cod),
        'N_TOTAL': len(grupo),
        'N_POND': round(w.sum(), 0)
    }

    # Prevalencias ponderadas
    for v in VARS_PREV:
        if v in grupo.columns:
            res = prevalencia_ponderada(grupo[v], w)
            fila[f'{v}_prev'] = res['prev']
            fila[f'{v}_n'] = res['n']
            fila[f'{v}_n_pond'] = res['n_pond']

    # Medias ponderadas
    for v in VARS_MEDIA:
        if v in grupo.columns:
            fila[f'{v}_media'] = round(media_ponderada(grupo[v], w), 4)
            fila[f'{v}_n'] = int((grupo[v].notna() & w.notna()).sum())
            fila[f'{v}_n_pond'] = round(w[grupo[v].notna() & w.notna()].sum(), 0)

    # Porcentaje ponderado de cl�steres por CCAA
    if 'CLUS4' in grupo.columns:
        mask_clus = grupo['CLUS4'].notna() & w.notna()
        clus_ok = grupo.loc[mask_clus, 'CLUS4']
        w_clus = w[mask_clus]
        total_w = w_clus.sum()

        for k in [1, 2, 3, 4]:
            peso_k = w_clus[clus_ok == k].sum()
            fila[f'CLUS4_C{k}_n'] = int((clus_ok == k).sum())
            fila[f'CLUS4_C{k}_pct'] = round((peso_k / total_w) * 100, 2) if total_w > 0 else np.nan

    resultados.append(fila)

df_ccaa = pd.DataFrame(resultados).sort_values('CCAA_COD').reset_index(drop=True)

ruta_csv = os.path.join(RUTA_SALIDA, 'tabla_ccaa_agregada_factoradulto.csv')
df_ccaa.to_csv(ruta_csv, index=False, encoding='utf-8-sig')
print(f"\nTabla agregada ponderada guardada: {ruta_csv}")
print(f"{len(df_ccaa.columns)} columnas, {len(df_ccaa)} CCAA")

# ----------------------------------------------------------
# BLOQUE 5: CARGAR ARCHIVO GEOESPACIAL
# ----------------------------------------------------------

import glob
import geopandas as gpd
from shapely.geometry import Point

RUTA_SHP_DIR = os.path.join(RUTA_SALIDA, 'shapefiles')
os.makedirs(RUTA_SHP_DIR, exist_ok=True)

archivos_geo = (
    glob.glob(os.path.join(RUTA_SHP_DIR, '*.json')) +
    glob.glob(os.path.join(RUTA_SHP_DIR, '*.geojson')) +
    glob.glob(os.path.join(RUTA_SHP_DIR, '*.shp'))
)

if not archivos_geo:
    print("\n*** ARCHIVO GEOESPACIAL NO ENCONTRADO ***")
    raise FileNotFoundError("No se encontr� ning�n archivo geoespacial.")

ARCHIVO_GEO = archivos_geo[0]
print(f"\nArchivo geoespacial encontrado: {os.path.basename(ARCHIVO_GEO)}")
gdf = gpd.read_file(ARCHIVO_GEO)
print(f"Filas: {len(gdf)} | Columnas: {list(gdf.columns)}")

# Mapeo HASC_1 ? c�digo ENSE
HASC_A_ENSE = {
    'ES.AN': '01', 'ES.AR': '02', 'ES.AS': '03',
    'ES.PM': '04', 'ES.CN': '05', 'ES.CB': '06',
    'ES.CL': '07', 'ES.CM': '08', 'ES.CT': '09',
    'ES.VC': '10', 'ES.EX': '11', 'ES.GA': '12',
    'ES.MD': '13', 'ES.MU': '14', 'ES.NA': '15',
    'ES.PV': '16', 'ES.LO': '17', 'ES.CE': '18',
    'ES.ML': '19',
}

gdf['CCAA_COD_GEO'] = gdf['HASC_1'].map(HASC_A_ENSE)

sin_mapear = gdf[gdf['CCAA_COD_GEO'].isna()]['HASC_1'].tolist()
if sin_mapear:
    print(f"Sin mapear en GeoJSON: {sin_mapear}")
else:
    print("Todas las CCAA del GeoJSON mapeadas correctamente.")

# ----------------------------------------------------------
# A�ADIR CEUTA MANUALMENTE SI NO EST� EN EL GEOJSON
# ----------------------------------------------------------

if '18' not in gdf['CCAA_COD_GEO'].values:
    print("Ceuta no encontrada en GeoJSON � a�adiendo manualmente como geometr�a aproximada.")
    ceuta_geom = Point(-5.31, 35.89).buffer(0.08)

    fila_ceuta = gpd.GeoDataFrame({
        'GID_1': ['ESP.CE_1'],
        'GID_0': ['ESP'],
        'COUNTRY': ['Spain'],
        'NAME_1': ['Ceuta'],
        'VARNAME_1': [''],
        'NL_NAME_1': [''],
        'TYPE_1': ['Ciudad aut�noma'],
        'ENGTYPE_1': ['Autonomous city'],
        'CC_1': ['18'],
        'HASC_1': ['ES.CE'],
        'ISO_1': ['ES-CE'],
        'CCAA_COD_GEO': ['18'],
        'geometry': [ceuta_geom]
    }, crs=gdf.crs)

    gdf = pd.concat([gdf, fila_ceuta], ignore_index=True)
    print("Ceuta a�adida correctamente.")

# ----------------------------------------------------------
# MERGE GEOGR�FICO
# ----------------------------------------------------------

gdf_merged = gdf.merge(
    df_ccaa,
    left_on='CCAA_COD_GEO',
    right_on='CCAA_COD',
    how='left'
)

sin_datos = gdf_merged[gdf_merged['N_TOTAL'].isna()]['HASC_1'].tolist()
if sin_datos:
    print(f"AVISO � Sin datos en df_ccaa para: {sin_datos}")
else:
    print("Merge completado: todas las CCAA tienen datos.")

# ----------------------------------------------------------
# BLOQUE 6: FUNCI�N DE MAPA COROPL�TICO
# ----------------------------------------------------------

def mapa_coropletico(gdf_data, variable, titulo, etiqueta_color,
                     nombre_archivo, cmap='YlOrRd', fmt='{:.1f}%',
                     nota_fuente=True):

    vals = gdf_data[variable].dropna()
    if len(vals) == 0:
        print(f"AVISO: No hay datos para '{variable}', se omite.")
        return

    vmin, vmax = vals.min(), vals.max()

    val_ceuta, val_melilla = None, None
    for _, row in gdf_data.iterrows():
        if pd.isna(row.get(variable)):
            continue

        cod = str(row.get('CCAA_COD_GEO', '')).zfill(2)
        if cod == '18':
            val_ceuta = row[variable]
        elif cod == '19':
            val_melilla = row[variable]

    if val_ceuta is None:
        fila = df_ccaa[df_ccaa['CCAA_COD'] == '18']
        if not fila.empty and variable in fila.columns:
            v = fila[variable].values[0]
            if not pd.isna(v):
                val_ceuta = v

    if val_melilla is None:
        fila = df_ccaa[df_ccaa['CCAA_COD'] == '19']
        if not fila.empty and variable in fila.columns:
            v = fila[variable].values[0]
            if not pd.isna(v):
                val_melilla = v

    print(f"  Ceuta: {fmt.format(val_ceuta) if val_ceuta is not None else 'sin dato'} | "
          f"Melilla: {fmt.format(val_melilla) if val_melilla is not None else 'sin dato'}")

    fig = plt.figure(figsize=(16, 11))
    fig.patch.set_facecolor('#FFFFFF')

    gs = GridSpec(
        2, 3,
        figure=fig,
        height_ratios=[3.5, 1],
        width_ratios=[1, 1, 1],
        hspace=0.05,
        wspace=0.05
    )

    ax = fig.add_subplot(gs[0, :])
    ax.set_facecolor('#FFFFFF')

    gdf_data.plot(
        column=variable,
        ax=ax,
        cmap=cmap,
        vmin=vmin,
        vmax=vmax,
        linewidth=0.8,
        edgecolor='white',
        missing_kwds={'color': '#CCCCCC'}
    )

    ax.set_xlim(-9.5, 4.5)
    ax.set_ylim(36.0, 44.0)
    ax.set_axis_off()
    ax.set_title(titulo, fontsize=13, fontweight='bold',
                 pad=12, color='#1a1a1a')

    if nota_fuente:
        ax.annotate(
            'Fuente: ESdE 2023 - Ministerio de Sanidad / INE',
            xy=(0.01, -0.04),
            xycoords='axes fraction',
            fontsize=8,
            color='#555555',
            style='italic'
        )

    for _, row in gdf_data.iterrows():
        if pd.isna(row.get(variable)) or row.geometry is None:
            continue

        cod = str(row.get('CCAA_COD_GEO', '')).zfill(2)
        if cod in ['18', '19']:
            continue

        try:
            centroid = row.geometry.centroid
            x, y = centroid.x, centroid.y
            if -9.5 <= x <= 4.5 and 36.0 <= y <= 44.0:
                ax.annotate(
                    fmt.format(row[variable]),
                    xy=(x, y),
                    ha='center',
                    va='center',
                    fontsize=6.5,
                    fontweight='bold',
                    color='#1a1a1a',
                    bbox=dict(
                        boxstyle='round,pad=0.12',
                        fc='white',
                        alpha=0.65,
                        lw=0,
                        zorder=4
                    )
                )
        except:
            pass

    y_pos = -0.10

    if val_ceuta is not None:
        ax.annotate(
            f"Ceuta: {fmt.format(val_ceuta)}",
            xy=(0.28, y_pos),
            xycoords='axes fraction',
            ha='center',
            va='bottom',
            fontsize=8,
            fontweight='bold',
            color='#1a1a1a',
            bbox=dict(
                boxstyle='round,pad=0.35',
                fc='white',
                alpha=0.95,
                lw=0.8,
                edgecolor='#999999'
            )
        )

    if val_melilla is not None:
        ax.annotate(
            f"Melilla: {fmt.format(val_melilla)}",
            xy=(0.50, y_pos),
            xycoords='axes fraction',
            ha='center',
            va='bottom',
            fontsize=8,
            fontweight='bold',
            color='#1a1a1a',
            bbox=dict(
                boxstyle='round,pad=0.35',
                fc='white',
                alpha=0.95,
                lw=0.8,
                edgecolor='#999999'
            )
        )

    ax_can = fig.add_subplot(gs[1, 0])
    ax_can.set_facecolor('#FFFFFF')

    gdf_data.plot(
        column=variable,
        ax=ax_can,
        cmap=cmap,
        vmin=vmin,
        vmax=vmax,
        linewidth=0.8,
        edgecolor='white',
        missing_kwds={'color': '#CCCCCC'}
    )

    ax_can.set_xlim(-18.2, -13.3)
    ax_can.set_ylim(27.6, 29.5)
    ax_can.set_axis_off()
    ax_can.set_title('Canarias', fontsize=9, color='#333333',
                     pad=0, loc='center', y=-0.08)

    for spine in ax_can.spines.values():
        spine.set_edgecolor('#666666')
        spine.set_linewidth(1.2)
        spine.set_visible(True)

    for _, row in gdf_data.iterrows():
        if pd.isna(row.get(variable)) or row.geometry is None:
            continue

        cod = str(row.get('CCAA_COD_GEO', '')).zfill(2)
        if cod == '05':
            try:
                centroid = row.geometry.centroid
                x, y = centroid.x, centroid.y
                if -18.2 <= x <= -13.3 and 27.6 <= y <= 29.5:
                    ax_can.annotate(
                        fmt.format(row[variable]),
                        xy=(x, y),
                        ha='center',
                        va='center',
                        fontsize=7,
                        fontweight='bold',
                        color='#1a1a1a',
                        bbox=dict(
                            boxstyle='round,pad=0.12',
                            fc='white',
                            alpha=0.65,
                            lw=0,
                            zorder=4
                        )
                    )
            except:
                pass

    for col in [1, 2]:
        ax_empty = fig.add_subplot(gs[1, col])
        ax_empty.set_axis_off()
        ax_empty.set_facecolor('#FFFFFF')

    norm = Normalize(vmin=vmin, vmax=vmax)
    sm = ScalarMappable(cmap=cmap, norm=norm)
    sm.set_array([])

    cbar = fig.colorbar(sm, ax=ax, fraction=0.025,
                        pad=0.02, shrink=0.7)
    cbar.set_label(etiqueta_color, fontsize=11)
    cbar.ax.tick_params(labelsize=9)

    ruta_png = os.path.join(RUTA_SALIDA, nombre_archivo)
    plt.savefig(ruta_png, dpi=200, bbox_inches='tight',
                facecolor='white')
    plt.show()
    plt.close()

    print(f"Mapa guardado: {ruta_png}")

# ----------------------------------------------------------
# BLOQUE 7: GENERAR MAPAS PONDERADOS
# ----------------------------------------------------------

print("\nGenerando mapas ponderados...")

if 'DEP_A_N_prev' in gdf_merged.columns:
    mapa_coropletico(
        gdf_merged,
        'DEP_A_N_prev',
        titulo='Prevalencia ponderada de depresi�n por CCAA � ENSE 2023',
        etiqueta_color='Prevalencia (%)',
        nombre_archivo='mapa_depresion_factoradulto.png',
        cmap='YlOrRd',
        fmt='{:.1f}%'
    )

if 'ANS_A_N_prev' in gdf_merged.columns:
    mapa_coropletico(
        gdf_merged,
        'ANS_A_N_prev',
        titulo='Prevalencia ponderada de ansiedad cr�nica por CCAA � ENSE 2023',
        etiqueta_color='Prevalencia (%)',
        nombre_archivo='mapa_ansiedad_factoradulto.png',
        cmap='YlOrRd',
        fmt='{:.1f}%'
    )

if 'INDICE_BIENESTAR_media' in gdf_merged.columns:
    mapa_coropletico(
        gdf_merged,
        'INDICE_BIENESTAR_media',
        titulo='�ndice de bienestar emocional medio ponderado por CCAA � ENSE 2023',
        etiqueta_color='Puntuaci�n media',
        nombre_archivo='mapa_bienestar_factoradulto.png',
        cmap='RdYlGn',
        fmt='{:.2f}'
    )

if 'FAC1_1_media' in gdf_merged.columns:
    mapa_coropletico(
        gdf_merged,
        'FAC1_1_media',
        titulo='Factor 1: Historial clínico y uso de servicios sanitarios - ESdE 2023',
        etiqueta_color='Puntuación factorial media ponderada',
        nombre_archivo='mapa_factor1_morbilidad_factoradulto.png',
        cmap='YlOrRd',
        fmt='{:.3f}'
    )

if 'FAC2_1_media' in gdf_merged.columns:
    mapa_coropletico(
        gdf_merged,
        'FAC2_1_media',
        titulo='Factor 2: Gravedad y sintomatología aguda - ESdE 2023',
        etiqueta_color='Puntuación factorial media ponderada',
        nombre_archivo='mapa_factor2_gravedad_factoradulto.png',
        cmap='YlOrRd',
        fmt='{:.3f}'
    )

if 'FAC_APOYO_PC1_media' in gdf_merged.columns:
    mapa_coropletico(
        gdf_merged,
        'FAC_APOYO_PC1_media',
        titulo='Factor 3: Apoyo social percibido - ESdE 2023',
        etiqueta_color='Puntuación factorial media ponderada',
        nombre_archivo='mapa_apoyo_social_factoradulto.png',
        cmap='YlOrRd',
        fmt='{:.3f}'
    )

if 'CLUS4_C1_pct' in gdf_merged.columns:
    mapa_coropletico(
        gdf_merged,
        'CLUS4_C1_pct',
        titulo="% ponderado Cl�ster 1 por CCAA � ENSE 2023",
        etiqueta_color='% de la CCAA en C1',
        nombre_archivo='mapa_cluster1_factoradulto.png',
        cmap='Reds',
        fmt='{:.1f}%'
    )

if 'CLUS4_C2_pct' in gdf_merged.columns:
    mapa_coropletico(
        gdf_merged,
        'CLUS4_C2_pct',
        titulo="% ponderado Cl�ster 2 por CCAA � ENSE 2023",
        etiqueta_color='% de la CCAA en C2',
        nombre_archivo='mapa_cluster2_factoradulto.png',
        cmap='Reds',
        fmt='{:.1f}%'
    )

# ----------------------------------------------------------
# BLOQUE 8: EXPORTAR SHAPEFILE PARA GEODA
# ----------------------------------------------------------

print("\nExportando shapefile ponderado para GeoDa...")

rename_geoda = {
    'DEP_A_N_prev': 'DEP_prev',
    'ANS_A_N_prev': 'ANS_prev',
    'PSI_12M_N_prev': 'PSI_prev',
    'ANTI_N_prev': 'ANTI_prev',
    'INDICE_BIENESTAR_media': 'BIENEST_M',
    'SEVERIDAD_N_media': 'SEV_M',
    'FAC1_1_media': 'FAC1_M',
    'FAC2_1_media': 'FAC2_M',
    'FAC_APOYO_PC1_media': 'APOYO_M',
    'CLUS4_C1_pct': 'C1_PCT',
    'CLUS4_C2_pct': 'C2_PCT',
    'CLUS4_C3_pct': 'C3_PCT',
    'CLUS4_C4_pct': 'C4_PCT',
    'CCAA_COD': 'CCAA_COD',
    'CCAA_NOMBRE': 'CCAA_NOM',
    'N_TOTAL': 'N_TOTAL',
    'N_POND': 'N_POND',
}

cols_querer = ['geometry', 'CCAA_NOMBRE'] + [
    c for c in rename_geoda.keys() if c in gdf_merged.columns
]

cols_sin_dup = []
vistos = set()
for c in cols_querer:
    if c not in vistos:
        cols_sin_dup.append(c)
        vistos.add(c)

gdf_geoda = gdf_merged[cols_sin_dup].copy()
gdf_geoda = gdf_geoda.loc[:, ~gdf_geoda.columns.duplicated()]
gdf_geoda = gdf_geoda.rename(columns=rename_geoda)
gdf_geoda.insert(0, 'ID', range(1, len(gdf_geoda) + 1))

ruta_shp = os.path.join(RUTA_SALIDA, 'ccaa_salud_mental_factoradulto.shp')
gdf_geoda.to_file(ruta_shp, encoding='utf-8')
print(f"Shapefile guardado: {ruta_shp}")

ruta_csv_geoda = os.path.join(RUTA_SALIDA, 'ccaa_geoda_factoradulto.csv')
df_ccaa.to_csv(ruta_csv_geoda, index=False, encoding='utf-8-sig')
print(f"CSV de respaldo guardado: {ruta_csv_geoda}")

print("\n" + "="*60)
print("PROCESO COMPLETADO")
print(f"Outputs en: {RUTA_SALIDA}")
print("="*60)

print("""
PR�XIMO PASO � GeoDa:
  1. File > Open Spatial Layer > ccaa_salud_mental_factoradulto.shp
  2. Tools > Weights Manager > Create > Queen
  3. Space > Univariate Moran's I
  4. Space > Univariate Local Moran's I (LISA)

Variables clave:
  - FAC1_M
  - FAC2_M
  - APOYO_M
  - DEP_prev
  - ANS_prev
  - BIENEST_M
  - C1_PCT
  - C2_PCT

Nota:
  Las medias y porcentajes por CCAA se han calculado aplicando FACTORADULTO.
  Usa 999 permutaciones para Moran y LISA.
  Interpreta con cautela por el reducido n�mero de unidades territoriales
  y por las posibles unidades aisladas en la matriz Queen.
""")

END PROGRAM.

* Activar factor de ponderaci�n.
WEIGHT BY FACTORADULTO.

* Medias ponderadas de los factores por comunidad aut�noma.
MEANS TABLES=FAC1_1 FAC2_1 FAC_APOYO_PC1 BY CCAA
  /CELLS=MEAN COUNT STDDEV.

* Desactivar factor de ponderaci�n.
WEIGHT OFF.


* ---------- CLUSTER ---------
* ==========================================================
* CLUSTER - K-MEANS
* Variables de entrada:
*   - FAC1_1: Historial Cl�nico y Uso de Servicios Sanitarios
*   - FAC2_1: Gravedad y Sintomatolog�a Aguda
*   - FAC_APOYO_PC1: Apoyo social percibido (PC, 1 componente)
* Las tres variables son puntuaciones factoriales (media?0, dt?1)
* Verificado mediante DESCRIPTIVES: no es necesario estandarizar
* ninguna de las tres variables antes del an?lisis
* ==========================================================

* Comprobaci�n de las tres variables que entran al cluster

DESCRIPTIVES VARIABLES=FAC1_1 FAC2_1 FAC_APOYO_PC1
  /STATISTICS=MEAN STDDEV MIN MAX.

* ----------------------------------------------------------
* Cluster K=3
* ----------------------------------------------------------

QUICK CLUSTER FAC1_1 FAC2_1 FAC_APOYO_PC1
  /MISSING=LISTWISE
  /CRITERIA=CLUSTER(3) MXITER(20) CONVERGE(.0001)
  /PRINT INITIAL ANOVA CLUSTER DISTAN
  /SAVE CLUSTER(CLUS3) DISTANCE(DIST3).

* ----------------------------------------------------------
* Cluster K=4
* ----------------------------------------------------------

QUICK CLUSTER FAC1_1 FAC2_1 FAC_APOYO_PC1
  /MISSING=LISTWISE
  /CRITERIA=CLUSTER(4) MXITER(20) CONVERGE(.0001)
  /PRINT INITIAL ANOVA CLUSTER DISTAN
  /SAVE CLUSTER(CLUS4) DISTANCE(DIST4).

* ----------------------------------------------------------
* Cluster K=5
* ----------------------------------------------------------

QUICK CLUSTER FAC1_1 FAC2_1 FAC_APOYO_PC1
  /MISSING=LISTWISE
  /CRITERIA=CLUSTER(5) MXITER(20) CONVERGE(.0001)
  /PRINT INITIAL ANOVA CLUSTER DISTAN
  /SAVE CLUSTER(CLUS5) DISTANCE(DIST5).

FREQUENCIES VARIABLES=CLUS3 CLUS4 CLUS5.


* ----------------------------------------------------------.
* COEFICIENTE DE SILUETA PARA VALIDACI�N DEL CL�STER K=4.
* ----------------------------------------------------------.

BEGIN PROGRAM PYTHON3.

import spssdata
import pandas as pd
import numpy as np
from sklearn.metrics import silhouette_score, silhouette_samples

# Variables utilizadas en el an�lisis cl�ster
vars_cluster = ['FAC1_1', 'FAC2_1', 'FAC_APOYO_PC1', 'CLUS4']

# Extraer datos desde SPSS
data = spssdata.Spssdata(vars_cluster)
rows = [row for row in data]
data.close()

df = pd.DataFrame(rows, columns=vars_cluster)

# Convertir a num�rico y eliminar casos con valores perdidos
for v in vars_cluster:
    df[v] = pd.to_numeric(df[v], errors='coerce')

df = df.dropna()

# Matriz de variables del cl�ster y etiquetas asignadas
X = df[['FAC1_1', 'FAC2_1', 'FAC_APOYO_PC1']]
labels = df['CLUS4'].astype(int)

# Coeficiente de silueta medio
sil_media = silhouette_score(X, labels)

print("Coeficiente de silueta medio para la soluci�n K=4:")
print(round(sil_media, 4))

# Coeficiente de silueta medio por cl�ster
df['silhouette'] = silhouette_samples(X, labels)

print("\nCoeficiente de silueta medio por cl�ster:")
print(df.groupby('CLUS4')['silhouette'].mean().round(4))

print("\nN�mero de casos por cl�ster:")
print(df['CLUS4'].value_counts().sort_index())

END PROGRAM.
* ==========================================================
* PERFILADO DE CL�STERES K=4
* Factor de elevaci�n activado para representatividad poblacional
* ==========================================================

WEIGHT BY FACTORADULTO.

* Etiquetas de los cl�steres para facilitar interpretaci�n

VALUE LABELS CLUS4
  1 'C1: Alta afectaci�n SM\napoyo social limitado'
  2 'C2: Cuadro depresivo grave\nescaso apoyo social'
  3 'C3: Baja afectaci�n SM\nbuen apoyo social'
  4 'C4: Baja afectaci�n SM\napoyo social deficitario'.

* ==========================================================
* PERFIL SOCIODEMOGR�FICO
* ==========================================================
* ----------------------------------------------------------
* SEXO x CL�STER
* ----------------------------------------------------------

CROSSTABS
  /TABLES=CLUS4 BY SEXOa
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW
  /STATISTICS=CHISQ PHI.


* ----------------------------------------------------------
* GRUPOS DE EDAD x CL�STER
* ----------------------------------------------------------

CROSSTABS
  /TABLES=CLUS4 BY EDAD_GRUPOS
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW
  /STATISTICS=CHISQ PHI GAMMA.

* ----------------------------------------------------------
* NIVEL DE ESTUDIOS x CL�STER
* ----------------------------------------------------------

CROSSTABS
  /TABLES=CLUS4 BY NIVEST
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW
  /STATISTICS=CHISQ PHI GAMMA.

* ----------------------------------------------------------
* ESTADO CIVIL x CL�STER
* ----------------------------------------------------------

CROSSTABS
  /TABLES=CLUS4 BY A5
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW
  /STATISTICS=CHISQ PHI.

* ----------------------------------------------------------
* CLASE  x CL�STER
* ----------------------------------------------------------

CROSSTABS
  /TABLES=CLUS4 BY CLASE_PR
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW
  /STATISTICS=CHISQ PHI.

*Repressentaci�n: Distribuci�n porcentual de las vairables sociodemogr�ficas en cada cl�ster*

BEGIN PROGRAM Python3.

import sys
sys.path.append(r'C:\Users\lydia\AppData\Roaming\Python\Python310\site-packages')
import matplotlib.pyplot as plt
import matplotlib.patches as mpatches
import numpy as np

ruta = r'C:\Users\lydia\Desktop\\'

clusters = [
    'C1: Alta afectaci�n SM\napoyo social limitado',
    'C2: Cuadro depresivo grave\nescaso apoyo social',
    'C3: Baja afectaci�n SM\nbuen apoyo social',
    'C4: Baja afectaci�n SM\napoyo social deficitario'
]

# Paleta de azules para las categor�as (de claro a oscuro)
# Se asigna un tono por categor�a dentro de cada variable
PALETAS = {
    2:  ['#c6dbef', '#084594'],
    3:  ['#c6dbef', '#6baed6', '#084594'],
    4:  ['#c6dbef', '#6baed6', '#2171b5', '#084594'],
    5:  ['#eff3ff', '#bdd7e7', '#6baed6', '#2171b5', '#084594'],
    6:  ['#eff3ff', '#c6dbef', '#9ecae1', '#6baed6', '#2171b5', '#084594'],
    7:  ['#f7fbff', '#deebf7', '#c6dbef', '#9ecae1', '#6baed6', '#2171b5', '#084594'],
    8:  ['#f7fbff', '#deebf7', '#c6dbef', '#9ecae1',
         '#6baed6', '#4292c6', '#2171b5', '#084594'],
}


def barras_apiladas(categorias, datos, titulo, nombre_archivo,
                    figsize=(10, 5), fontsize_cat=8):
    """
    Gr�fico de barras apiladas al 100%.
    Cada barra es un cl�ster; cada segmento, una categor�a de la variable.
    El ancho de cada segmento = % real dentro del cl�ster.
    """
    datos = np.array(datos, dtype=float)
    n_clusters, n_cats = datos.shape

    # Invertir orden para que C1 quede arriba (matplotlib dibuja de abajo a arriba)
    datos = datos[::-1]
    clusters_orden = clusters[::-1]

    # Seleccionar paleta seg�n n�mero de categor�as
    n = min(n_cats, max(PALETAS.keys()))
    colores = PALETAS.get(n_cats, PALETAS[n])

    fig, ax = plt.subplots(figsize=figsize)

    acumulado = np.zeros(n_clusters)
    barras = []

    for j, (cat, color) in enumerate(zip(categorias, colores)):
        vals = datos[:, j]
        bars = ax.barh(range(n_clusters), vals, left=acumulado,
                       color=color, edgecolor='white', linewidth=0.8)
        barras.append(bars)

        # Etiqueta dentro del segmento si hay espacio suficiente
        for i, (val, left) in enumerate(zip(vals, acumulado)):
            if val >= 5.0:  # solo etiquetar si el segmento es visible
                ax.text(left + val / 2, i, f'{val:.1f}%',
                        ha='center', va='center',
                        fontsize=11, fontweight="bold",
                        color='white' if j >= len(colores) // 2 else 'black')
        acumulado += vals

    # Eje Y: nombres de cl�steres (en orden invertido)
    ax.set_yticks(range(n_clusters))
    ax.set_yticklabels(clusters_orden, fontsize=12)

    # Eje X: porcentaje
    ax.set_xlim(0, 100)
    ax.set_xlabel('% dentro del cl�ster', fontsize=12)
    ax.tick_params(axis='x', labelsize=11)
    ax.xaxis.set_major_formatter(plt.FuncFormatter(lambda x, _: f'{int(x)}%'))

    # L�nea vertical en 50% como referencia
    ax.axvline(50, color='grey', linewidth=0.7, linestyle='--', alpha=0.5)

    # Leyenda
    patches = [mpatches.Patch(color=colores[j], label=cat)
               for j, cat in enumerate(categorias)]
    ax.legend(handles=patches, bbox_to_anchor=(1.01, 1), loc='upper left',
              fontsize=11, frameon=False)

    # Separadores horizontales entre cl�steres
    for i in range(1, n_clusters):
        ax.axhline(i - 0.5, color='white', linewidth=1.5)

    ax.set_title(titulo, fontsize=14, fontweight="bold", pad=15)
    ax.spines['top'].set_visible(False)
    ax.spines['right'].set_visible(False)

    plt.tight_layout()
    plt.savefig(ruta + nombre_archivo, dpi=300, bbox_inches='tight',
                facecolor='white')
    print("Guardado: " + ruta + nombre_archivo)
    plt.show()
    plt.close()


# ===========================================================
# 1. SEXO
# ===========================================================
barras_apiladas(
    categorias=['Hombre', 'Mujer'],
    datos=[
        [31.0, 69.0],
        [34.8, 65.2],
        [45.8, 54.2],
        [47.7, 52.3],
    ],
    titulo='Distribuci�n por sexo seg�n cl�ster K=4\n(% dentro de cada cl�ster)',
    nombre_archivo='barras_sexo.png',
    figsize=(9, 4)
)

# ===========================================================
# 2. GRUPOS DE EDAD
# ===========================================================
barras_apiladas(
    categorias=['15-24 a�os', '25-34 a�os', '35-44 a�os', '45-54 a�os',
                '55-64 a�os', '65-74 a�os', '75-84 a�os', '85 o m�s'],
    datos=[
        [ 4.9,  9.6, 13.7, 23.5, 21.2, 13.6, 10.2,  3.3],
        [ 6.1,  7.0, 10.5, 16.1, 16.6, 13.3, 15.3, 15.2],
        [ 8.6,  7.6, 11.4, 17.0, 20.9, 17.1, 12.5,  4.7],
        [ 6.7,  8.0, 12.6, 19.4, 18.8, 18.7, 11.5,  4.3],
    ],
    titulo='Distribuci�n por grupos de edad seg�n cl�ster K=4\n(% dentro de cada cl�ster)',
    nombre_archivo='barras_edad.png',
    figsize=(11, 4)
)

# ===========================================================
# 3. NIVEL DE ESTUDIOS (sin 'No contesta')
# ===========================================================
barras_apiladas(
    categorias=['No sabe leer/escribir', 'Ed. Primaria completa',
                '1� etapa E. Sec.', 'Bachillerato',
                'FP grado medio', 'FP grado superior',
                'Estudios universitarios'],
    datos=[
        # Renormalizados al 100% excl. No contesta
        [ 1.0, 15.6, 24.2, 13.1, 10.7, 10.4, 25.1],
        [ 2.0, 28.5, 22.8, 13.6,  8.6,  7.3, 17.3],
        [ 0.8, 18.9, 24.8, 13.2,  8.3,  8.5, 25.6],
        [ 0.6, 18.5, 20.4, 16.9,  8.6,  8.0, 27.0],
    ],
    titulo='Distribuci�n por nivel de estudios seg�n cl�ster K=4\n(% dentro de cada cl�ster)',
    nombre_archivo='barras_estudios.png',
    figsize=(11, 4)
)

# ===========================================================
# 4. ESTADO CIVIL
# ===========================================================
barras_apiladas(
    categorias=['Soltero/a', 'Casado/a', 'Viudo/a',
                'Separado/a legalmente', 'Divorciado/a'],
    datos=[
        [28.7, 49.9,  8.9, 2.8,  9.6],
        [23.8, 49.9, 17.7, 3.7,  4.8],
        [21.7, 64.7,  8.7, 1.4,  3.6],
        [25.4, 56.9,  8.7, 2.0,  7.0],
    ],
    titulo='Distribuci�n por estado civil seg�n cl�ster K=4\n(% dentro de cada cl�ster)',
    nombre_archivo='barras_estado_civil.png',
    figsize=(10, 4)
)

# ===========================================================
# 5. PERCEPCI�N DE PENSI�N CONTRIBUTIVA
# ===========================================================
barras_apiladas(
    categorias=['S�, cotizaci�n propia',
                'S�, cotizaci�n de otra persona/viudedad',
                'S�, ambos tipos',
                'No'],
    datos=[
        [66.6, 22.7, 4.1, 4.7],
        [54.8, 31.3, 7.5, 4.2],
        [65.7, 27.8, 3.2, 2.3],
        [63.9, 28.4, 3.1, 3.3],
    ],
    titulo='Percepci�n de pensi�n contributiva seg�n cl�ster K=4\n(% dentro de cada cl�ster)',
    nombre_archivo='barras_pension.png',
    figsize=(10, 4)
)

# ===========================================================
# 6. CLASE SOCIAL
# ===========================================================
barras_apiladas(
    categorias=['Directivos estab. ?10',
                'Directivos estab. <10',
                'Ocup. intermedias y aut�nomos',
                'Supervisores y t�c. cualificados',
                'Trabajadores cualificados y primario',
                'Trabajadores no cualificados'],
    datos=[
        [12.0,  9.0, 21.1, 13.7, 28.6, 15.6],
        [ 9.0,  4.7, 20.0, 15.1, 34.5, 16.8],
        [15.4,  7.1, 19.5, 13.6, 32.5, 12.0],
        [14.7,  7.4, 21.1, 13.3, 30.2, 13.3],
    ],
    titulo='Distribuci�n por clase social seg�n cl�ster K=4\n(% dentro de cada cl�ster)',
    nombre_archivo='barras_clase_social.png',
    figsize=(11, 4)
)
END PROGRAM.


***Representaci�n Clusters: Desviaci�n respecto al total poblacional***

BEGIN PROGRAM PYTHON3.
import sys
sys.path.append(r'C:\Users\lydia\AppData\Roaming\Python\Python310\site-packages')
import matplotlib.pyplot as plt
import matplotlib.colors as mcolors
import numpy as np

ruta = r'C:\Users\lydia\Desktop\\'

clusters = [
    'C1: Alta afectaci�n SM\napoyo social limitado',
    'C2: Cuadro depresivo grave\nescaso apoyo social',
    'C3: Baja afectaci�n SM,\nbuen apoyo social',
    'C4: Baja afectaci�n SM,\napoyo deficitario'
]

def heatmap_desviacion(categorias, datos, totales, titulo,
                       nombre_archivo, figsize=(12, 4), fontsize_x=9):
    datos   = np.array(datos,   dtype=float)
    totales = np.array(totales, dtype=float)

    desv = datos - totales[np.newaxis, :]
    max_dev = 15.0
    desv_norm = np.clip(desv / max_dev, -1, 1)

    cmap = mcolors.LinearSegmentedColormap.from_list(
        'rojo_blanco_verde',
        ['#c0392b', '#f5f5f5', '#1a7a3c']
    )

    # Invertir datos para que C1 quede arriba en imshow (�ndice 0 = arriba)
    datos_plot    = datos[::-1]
    desv_plot     = desv[::-1]
    desv_norm_plot = desv_norm[::-1]

    fig, ax = plt.subplots(figsize=figsize)
    im = ax.imshow(desv_norm_plot, cmap=cmap, aspect='auto', vmin=-1, vmax=1)

    ax.set_xticks(range(len(categorias)))
    ax.set_xticklabels(categorias, rotation=35, ha='right', fontsize=fontsize_x)
    ax.set_yticks(range(len(clusters)))
    ax.set_yticklabels(clusters[::-1], fontsize=9)  # C1 arriba, C4 abajo

    for i in range(len(clusters)):
        for j in range(len(categorias)):
            val  = datos_plot[i, j]
            dev  = desv_plot[i, j]
            sign = '+' if dev >= 0 else ''
            txt_color = 'white' if abs(desv_norm_plot[i, j]) > 0.55 else 'black'
            ax.text(j, i,
                    f'{val:.1f}%\n({sign}{dev:.1f})',
                    ha='center', va='center',
                    fontsize=13, fontweight="bold",
                    color=txt_color, linespacing=1.4)

    n_clus = len(clusters)
    ax.set_ylim(-0.5, n_clus + 0.2)
    for j, t in enumerate(totales):
        ax.text(j, n_clus - 0.1,
                f'Total: {t:.1f}%',
                ha='center', va='bottom',
                fontsize=10, color="gray", style="italic")

    for i in range(1, len(clusters)):
        ax.axhline(i - 0.5, color='white', linewidth=2)

    cbar = plt.colorbar(im, ax=ax, orientation='vertical',
                        fraction=0.02, pad=0.02)
    cbar.set_label('Desviaci�n respecto\nal total poblacional', fontsize=8)
    cbar.set_ticks([-1, 0, 1])
    cbar.set_ticklabels(['Por debajo', 'Igual al total', 'Por encima'])

    ax.set_title(titulo, fontsize=12, fontweight='bold', pad=15)
    plt.tight_layout()
    plt.savefig(ruta + nombre_archivo, dpi=300, bbox_inches='tight')
    print("Guardado: " + ruta + nombre_archivo)
    plt.show()
    plt.close()


def resumen_perfiles(datasets, umbral=5.0, nombre_archivo='perfil_resumen_clusters.png'):
    # Layout vertical: 4 filas x 1 columna ? C1 arriba, C4 abajo
    fig, axes = plt.subplots(4, 1, figsize=(16, 22))

    colores = ['#2c7bb6', '#d7191c', '#1a9641', '#fdae61']

    for ci, cl in enumerate(clusters):
        ax = axes[ci]   # 0=C1 arriba, 1=C2, 2=C3, 3=C4 abajo
        ax.axis('off')
        ax.set_facecolor('#f9f9f9')

        rasgos_pos, rasgos_neg = [], []
        for ds in datasets:
            datos_arr   = np.array(ds['datos'],   dtype=float)
            totales_arr = np.array(ds['totales'], dtype=float)
            for j, cat in enumerate(ds['cats']):
                dev = datos_arr[ci, j] - totales_arr[j]
                val = datos_arr[ci, j]
                etiq = f"{cat.replace(chr(10),' ')}: {val:.1f}% ({'+' if dev>=0 else ''}{dev:.1f} pp)"
                if dev >=  umbral: rasgos_pos.append(etiq)
                if dev <= -umbral: rasgos_neg.append(etiq)

        texto  = f"{cl.replace(chr(10),' ')}\n"
        texto += "?" * 60 + "\n"
        texto += "? SOBREREPRESENTADO:\n"
        texto += "\n".join(f"  � {r}" for r in rasgos_pos) if rasgos_pos else "  (ninguno ? umbral)"
        texto += "\n\n? INFRAREPRESENTADO:\n"
        texto += "\n".join(f"  � {r}" for r in rasgos_neg) if rasgos_neg else "  (ninguno ? umbral)"

        ax.text(0.02, 0.95, texto,
                transform=ax.transAxes,
                fontsize=10, va='top', ha='left',
                fontfamily='monospace',
                bbox=dict(boxstyle='round,pad=0.6',
                          facecolor='white',
                          edgecolor=colores[ci],
                          linewidth=2.5))

    fig.suptitle(f'Perfil distintivo de cada cl�ster K=4\n(desviaci�n ? �{umbral} pp respecto al total poblacional)',
                 fontsize=14, fontweight='bold', y=1.01)
    plt.subplots_adjust(hspace=0.3)
    plt.tight_layout()
    plt.savefig(ruta + nombre_archivo, dpi=300, bbox_inches='tight')
    print("Guardado: " + ruta + nombre_archivo)
    plt.show()
    plt.close()


# ===========================================================
# 1. SEXO
# ===========================================================
heatmap_desviacion(
    categorias=['Hombre', 'Mujer'],
    datos=[[31.0,69.0],[34.8,65.2],[45.8,54.2],[47.7,52.3]],
    totales=[43.5, 56.5],
    titulo='Sexo seg�n cl�ster K=4 � desviaci�n respecto al total\n(% dentro de cada cl�ster)',
    nombre_archivo='desv_sexo.png',
    figsize=(7, 4)
)

# ===========================================================
# 2. GRUPOS DE EDAD
# ===========================================================
heatmap_desviacion(
    categorias=['15-24','25-34','35-44','45-54','55-64','65-74','75-84','85+'],
    datos=[
        [4.9,9.6,13.7,23.5,21.2,13.6,10.2,3.3],
        [6.1,7.0,10.5,16.1,16.6,13.3,15.3,15.2],
        [8.6,7.6,11.4,17.0,20.9,17.1,12.5,4.7],
        [6.7,8.0,12.6,19.4,18.8,18.7,11.5,4.3],
    ],
    totales=[7.3,7.9,12.0,18.4,19.8,16.8,12.3,5.6],
    titulo='Grupos de edad seg�n cl�ster K=4 � desviaci�n respecto al total\n(% dentro de cada cl�ster)',
    nombre_archivo='desv_edad.png',
    figsize=(13, 4)
)

# ===========================================================
# 3. NIVEL DE ESTUDIOS
# ===========================================================
heatmap_desviacion(
    categorias=['No sabe\nleer/escribir','Ed. Primaria\ncompleta','1� etapa\nE. Sec.',
                'Bachillerato','FP grado\nmedio','FP grado\nsuperior','Estudios\nuniversitarios'],
    datos=[
        [ 1.0, 15.6, 24.2, 13.1, 10.6, 10.4, 25.1],
        [ 2.0, 28.5, 22.7, 13.6,  8.6,  7.3, 17.3],
        [ 0.8, 18.9, 24.8, 13.2,  8.3,  8.5, 25.6],
        [ 0.6, 18.5, 20.4, 16.9,  8.6,  8.0, 27.0],
    ],
    totales=[0.9, 19.4, 23.1, 14.4, 8.7, 8.4, 25.2],
    titulo='Nivel de estudios seg�n cl�ster K=4 � desviaci�n respecto al total\n(% dentro de cada cl�ster)',
    nombre_archivo='desv_estudios.png',
    figsize=(14, 4),
    fontsize_x=8
)

# ===========================================================
# 4. ESTADO CIVIL
# Totales: Soltero/a: 23.9% | Casado/a: 59.0% | Viudo/a: 9.7% | Separado/a: 2.0% | Divorciado/a: 5.4%
# ===========================================================
heatmap_desviacion(
    categorias=['Soltero/a','Casado/a','Viudo/a','Separado/a','Divorciado/a'],
    datos=[
        [28.7,49.9,8.9,2.8,9.6],
        [23.8,49.9,17.7,3.7,4.8],
        [21.7,64.7,8.7,1.4,3.6],
        [25.4,56.9,8.7,2.0,7.0],
    ],
    totales=[23.9,59.0,9.7,2.0,5.4],
    titulo='Estado civil seg�n cl�ster K=4 � desviaci�n respecto al total\n(% dentro de cada cl�ster)',
    nombre_archivo='desv_estado_civil.png',
    figsize=(10, 4)
)

# ===========================================================
# 5. CLASE SOCIAL OCUPACIONAL  (sustituye a estado civil)
# Totales poblacionales extra�dos de la fila "Total" de la tabla cruzada SPSS:
# Directivos ?10: 14.1% | Directivos <10: 7.2% | Ocup. intermedias: 20.2%
# Supervisores: 13.7% | Trabajadores cualificados: 31.6% | No cualificados: 13.3%
# ===========================================================
heatmap_desviacion(
    categorias=['Directivos\nestab. ?10', 'Directivos\nestab. <10',
                'Ocup. intermedias\ny aut�nomos', 'Supervisores y\nt�c. cualificados',
                'Trabajadores\ncualificados', 'Trabajadores\nno cualificados'],
    datos=[
        [12.0, 9.0, 21.1, 13.7, 28.6, 15.6],
        [ 9.0, 4.7, 20.0, 15.1, 34.5, 16.8],
        [15.4, 7.1, 19.5, 13.6, 32.5, 12.0],
        [14.7, 7.4, 21.1, 13.3, 30.2, 13.3],
    ],
    totales=[14.1, 7.2, 20.2, 13.7, 31.6, 13.3],
    titulo='Clase social ocupacional seg�n cl�ster K=4 � desviaci�n respecto al total\n(% dentro de cada cl�ster)',
    nombre_archivo='desv_clase_social.png',
    figsize=(13, 4),
    fontsize_x=8
)

# ===========================================================
# RESUMEN DE PERFILES
# ===========================================================
datasets_resumen = [
    {'cats': ['Hombre','Mujer'],
     'datos': [[31.0,69.0],[34.8,65.2],[45.8,54.2],[47.7,52.3]],
     'totales': [43.5,56.5]},
    {'cats': ['15-24','25-34','35-44','45-54','55-64','65-74','75-84','85+'],
     'datos': [[4.9,9.6,13.7,23.5,21.2,13.6,10.2,3.3],[6.1,7.0,10.5,16.1,16.6,13.3,15.3,15.2],[8.6,7.6,11.4,17.0,20.9,17.1,12.5,4.7],[6.7,8.0,12.6,19.4,18.8,18.7,11.5,4.3]],
     'totales': [7.3,7.9,12.0,18.4,19.8,16.8,12.3,5.6]},
    {'cats': ['No sabe leer/escribir','Ed. Primaria completa','1� etapa E. Sec.','Bachillerato','FP grado medio','FP grado superior','Estudios universitarios'],
     'datos': [[1.0,15.6,24.2,13.1,10.6,10.4,25.1],[2.0,28.5,22.7,13.6,8.6,7.3,17.3],[0.8,18.9,24.8,13.2,8.3,8.5,25.6],[0.6,18.5,20.4,16.9,8.6,8.0,27.0]],
     'totales': [0.9,19.4,23.1,14.4,8.7,8.4,25.2]},
    {'cats': ['Soltero/a','Casado/a','Viudo/a','Separado/a','Divorciado/a'],
     'datos': [[28.7,49.9,8.9,2.8,9.6],[23.8,49.9,17.7,3.7,4.8],[21.7,64.7,8.7,1.4,3.6],[25.4,56.9,8.7,2.0,7.0]],
     'totales': [23.9,59.0,9.7,2.0,5.4]},
    {'cats': ['Directivos estab. ?10','Directivos estab. <10','Ocup. intermedias y aut�nomos',
              'Supervisores y t�c. cualificados','Trabajadores cualificados','Trabajadores no cualificados'],
     'datos': [[12.0,9.0,21.1,13.7,28.6,15.6],[9.0,4.7,20.0,15.1,34.5,16.8],[15.4,7.1,19.5,13.6,32.5,12.0],[14.7,7.4,21.1,13.3,30.2,13.3]],
     'totales': [14.1,7.2,20.2,13.7,31.6,13.3]},
]

# Resumen con umbral �5 pp
resumen_perfiles(datasets_resumen, umbral=5.0, nombre_archivo='perfil_resumen_5pp.png')

# Resumen con umbral �3 pp
resumen_perfiles(datasets_resumen, umbral=3.0, nombre_archivo='perfil_resumen_3pp.png')

# Resumen con umbral �1.5 pp (muy sensible)
resumen_perfiles(datasets_resumen, umbral=1.5, nombre_archivo='perfil_resumen_1.5pp.png')

print("=== Todos los archivos generados correctamente ===")
END PROGRAM.

* ==========================================================.
* RESIDUOS TIPIFICADOS CORREGIDOS SIN FACTOR DE ELEVACI�N.
* Objetivo: valorar sobrerrepresentaci�n/infrarrepresentaci�n
* evitando la inflaci�n derivada de FACTORADULTO.
* ==========================================================.

WEIGHT OFF.

* Sexo x cl�ster.
CROSSTABS
  /TABLES=CLUS4 BY SEXOa
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED ASRESID
  /STATISTICS=CHISQ PHI.

* Grupos de edad x cl�ster.
CROSSTABS
  /TABLES=CLUS4 BY EDAD_GRUPOS
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED ASRESID
  /STATISTICS=CHISQ PHI GAMMA.

* Estado Civil x cl�ster.
CROSSTABS
  /TABLES=CLUS4 BY A5
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED ASRESID
  /STATISTICS=CHISQ PHI GAMMA.

* Nivel educativo x cl�ster.
CROSSTABS
  /TABLES=CLUS4 BY NIVEST
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED ASRESID
  /STATISTICS=CHISQ PHI GAMMA.


* Clase social ocupacional x cl�ster.
CROSSTABS
  /TABLES=CLUS4 BY CLASE_PR
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT ROW COLUMN EXPECTED ASRESID
  /STATISTICS=CHISQ PHI GAMMA.


BEGIN PROGRAM PYTHON3.
import sys
sys.path.append(r'C:\Users\lydia\AppData\Roaming\Python\Python310\site-packages')
import matplotlib.pyplot as plt
import matplotlib.colors as mcolors
import numpy as np

ruta = r'C:\Users\lydia\Desktop\\'

clusters = [
    'C1: Alta afectación SM\napoyo social limitado',
    'C2: Cuadro depresivo grave\nescaso apoyo social',
    'C3: Baja afectación SM,\nbuen apoyo social',
    'C4: Baja afectación SM,\napoyo deficitario'
]

def heatmap_residuos(categorias, residuos, titulo,
                     nombre_archivo, figsize=(12, 4), fontsize_x=9):
    residuos = np.array(residuos, dtype=float)
    max_res = 10.0
    res_norm = np.clip(residuos / max_res, -1, 1)
    cmap = mcolors.LinearSegmentedColormap.from_list(
        'rojo_blanco_verde', ['#c0392b', '#f5f5f5', '#1a7a3c']
    )
    res_norm_plot = res_norm
    res_plot = residuos
    fig, ax = plt.subplots(figsize=figsize)
    im = ax.imshow(res_norm_plot, cmap=cmap, aspect='auto', vmin=-1, vmax=1)
    ax.set_xticks(range(len(categorias)))
    ax.set_xticklabels(categorias, rotation=35, ha='right', fontsize=fontsize_x)
    ax.set_yticks(range(len(clusters)))
    ax.set_yticklabels(clusters, fontsize=9)
    for i in range(len(clusters)):
        for j in range(len(categorias)):
            res = res_plot[i, j]
            sig = '*' if abs(res) >= 1.96 else ''
            txt_color = 'white' if abs(res_norm_plot[i, j]) > 0.55 else 'black'
            ax.text(j, i, f'{res:.1f}{sig}',
                    ha='center', va='center',
                    fontsize=12, fontweight='bold', color=txt_color)
    for i in range(1, len(clusters)):
        ax.axhline(i - 0.5, color='white', linewidth=2)
    cbar = plt.colorbar(im, ax=ax, orientation='vertical', fraction=0.02, pad=0.02)
    cbar.set_label('Residuo tipificado\ncorregido', fontsize=8)
    cbar.set_ticks([-1, 0, 1])
    cbar.set_ticklabels(['Infrarrepresentado', 'Sin diferencia', 'Sobrerrepresentado'])
    ax.set_title(titulo, fontsize=12, fontweight='bold', pad=15)
    fig.text(0.01, -0.02,
             '* |Residuo| > 1,96 indica diferencia significativa al 5%.',
             fontsize=7, color='gray', style='italic')
    plt.tight_layout()
    plt.savefig(ruta + nombre_archivo, dpi=300, bbox_inches='tight')
    print("Guardado: " + ruta + nombre_archivo)
    plt.show()
    plt.close()

# ===========================================================
# 1. SEXO
# ===========================================================
heatmap_residuos(
    categorias=['Hombre', 'Mujer'],
    residuos=[[-10.9,10.9],[-8.3,8.3],[4.9,-4.9],[8.0,-8.0]],
    titulo='Sexo según clúster K=4 — residuos tipificados corregidos',
    nombre_archivo='resid_sexo.png',
    figsize=(7, 4)
)

# ===========================================================
# 2. GRUPOS DE EDAD
# ===========================================================
heatmap_residuos(
    categorias=['15-24','25-34','35-44','45-54','55-64','65-74','75-84','85+'],
    residuos=[
        [-2.5, 1.8, 2.2, 3.8, 3.7,-2.3,-3.5,-4.4],
        [-3.2,-1.1,-3.0,-3.7,-3.6,-5.5, 4.9,18.0],
        [ 4.4,-0.3,-1.4,-3.2,-0.2, 3.1, 1.4,-3.1],
        [-0.8,-0.1, 2.1, 3.4, 0.1, 2.0,-2.4,-6.0],
    ],
    titulo='Grupos de edad según clúster K=4 — residuos tipificados corregidos',
    nombre_archivo='resid_edad.png',
    figsize=(13, 4)
)

# ===========================================================
# 3. NIVEL DE ESTUDIOS
# ===========================================================
heatmap_residuos(
    categorias=['No sabe\nleer/escribir','Ed. Primaria\ncompleta','1ª etapa\nE. Sec.',
                'Bachillerato','FP grado\nmedio','FP grado\nsuperior','Estudios\nuniversitarios'],
    residuos=[
        [-1.1,-4.2, 1.7, 0.0, 3.2, 0.7, 0.3],
        [ 8.0, 8.7,-1.1,-1.6,-0.8,-1.8,-6.7],
        [-1.4, 0.6, 2.0,-2.5,-3.2, 1.2, 1.1],
        [-3.0,-3.4,-2.6, 3.7, 1.7,-0.6, 3.0],
    ],
    titulo='Nivel de estudios según clúster K=4 — residuos tipificados corregidos',
    nombre_archivo='resid_estudios.png',
    figsize=(14, 4),
    fontsize_x=8
)

# ===========================================================
# 4. ESTADO CIVIL
# ===========================================================
heatmap_residuos(
    categorias=['Soltero/a','Casado/a','Viudo/a','Separado/a','Divorciado/a'],
    residuos=[
        [ 4.9,-8.1,-0.4, 1.6, 7.2],
        [-2.2,-8.3,13.0, 3.2,-1.6],
        [-7.1,14.0,-2.6,-4.6,-8.7],
        [ 5.8,-3.8,-5.9, 1.7, 5.6],
    ],
    titulo='Estado civil según clúster K=4 — residuos tipificados corregidos',
    nombre_archivo='resid_estado_civil.png',
    figsize=(10, 4)
)

# ===========================================================
# 5. CLASE SOCIAL OCUPACIONAL
# ===========================================================
heatmap_residuos(
    categorias=['Directivos\nestab. ≥10', 'Directivos\nestab. <10',
                'Ocup. intermedias\ny autónomos', 'Supervisores y\ntéc. cualificados',
                'Trabajadores\ncualificados', 'Trabajadores\nno cualificados'],
    residuos=[
        [-1.7, 1.4, 0.8,-0.7,-1.0, 1.7],
        [-6.1,-3.9,-1.8, 0.9, 3.4, 5.3],
        [ 3.3, 0.9,-0.4, 0.0, 0.2,-3.5],
        [ 1.8, 0.7, 1.1,-0.1,-1.8,-1.1],
    ],
    titulo='Clase social ocupacional según clúster K=4 — residuos tipificados corregidos',
    nombre_archivo='resid_clase_social.png',
    figsize=(13, 4),
    fontsize_x=8
)

print("=== Todos los archivos generados correctamente ===")
END PROGRAM.

BEGIN PROGRAM PYTHON3.
import sys
sys.path.append(r'C:\Users\lydia\AppData\Roaming\Python\Python310\site-packages')
import matplotlib.pyplot as plt
import matplotlib.colors as mcolors
import numpy as np

ruta = r'C:\Users\lydia\Desktop\\'

clusters = [
    'C1: Alta afectación SM\napoyo social limitado',
    'C2: Cuadro depresivo grave\nescaso apoyo social',
    'C3: Baja afectación SM,\nbuen apoyo social',
    'C4: Baja afectación SM,\napoyo deficitario'
]

paleta_2  = ['#b4c7e7', '#1f3864']
paleta_8  = ['#f7fbff','#c6dbef','#9ecae1','#6baed6','#4292c6','#2171b5','#08519c','#08306b']
paleta_7  = ['#eff3ff','#c6dbef','#9ecae1','#6baed6','#4292c6','#2171b5','#084594']
paleta_5  = ['#c6dbef','#9ecae1','#4292c6','#2171b5','#084594']
paleta_6  = ['#9ecae1','#6baed6','#4292c6','#2171b5','#08519c','#08306b']

# Umbral de luminosidad por color: True = texto negro, False = texto blanco
colores_claros = {
    '#f7fbff': True, '#c6dbef': True, '#9ecae1': True, '#eff3ff': True,
    '#6baed6': True, '#b4c7e7': True,
    '#4292c6': False, '#2171b5': False, '#08519c': False, '#08306b': False,
    '#084594': False, '#1f3864': False
}

def figura_combinada(categorias, datos_pct, residuos, colores, titulo_global,
                     nombre_archivo, figsize=(10, 8), fontsize_x=9):

    datos_pct = np.array(datos_pct, dtype=float)
    residuos  = np.array(residuos,  dtype=float)
    n_clus    = len(clusters)
    n_cat     = len(categorias)

    fig = plt.figure(figsize=figsize)
    fig.suptitle(titulo_global, fontsize=12, fontweight='bold', y=0.98)

    gs = fig.add_gridspec(2, 1, height_ratios=[1.2, 1], hspace=0.35)
    ax_bar  = fig.add_subplot(gs[0])
    ax_heat = fig.add_subplot(gs[1])

    # ── BARRAS (C1 arriba) ───────────────────────────────────────
    clusters_inv = clusters[::-1]
    datos_inv    = datos_pct[::-1]
    y_pos        = np.arange(n_clus)
    izq          = np.zeros(n_clus)

    for j, cat in enumerate(categorias):
        vals = datos_inv[:, j]
        ax_bar.barh(y_pos, vals, left=izq, color=colores[j], label=cat)
        # Color de texto según luminosidad del color de la barra
        txt_color_bar = 'black' if colores_claros.get(colores[j], False) else 'white'
        for i, (v, l) in enumerate(zip(vals, izq)):
            if v > 4:
                ax_bar.text(l + v/2, i, f'{v:.1f}%',
                            ha='center', va='center',
                            fontsize=9, fontweight='bold', color=txt_color_bar)
        izq += vals

    ax_bar.set_xlim(0, 100)
    ax_bar.set_xticks(range(0, 101, 20))
    ax_bar.set_xticklabels([f'{x}%' for x in range(0, 101, 20)], fontsize=8)
    ax_bar.set_yticks(y_pos)
    ax_bar.set_yticklabels(clusters_inv, fontsize=8)
    ax_bar.set_xlabel('% dentro del clúster', fontsize=8)
    ax_bar.legend(loc='lower right', fontsize=8, framealpha=0.7,
                  bbox_to_anchor=(1.15, 0.0))
    ax_bar.spines['top'].set_visible(False)
    ax_bar.spines['right'].set_visible(False)

    # ── HEATMAP (C1 arriba) ──────────────────────────────────────
    max_res  = 10.0
    res_norm = np.clip(residuos / max_res, -1, 1)
    cmap     = mcolors.LinearSegmentedColormap.from_list(
        'rojo_blanco_verde', ['#c0392b', '#f5f5f5', '#1a7a3c']
    )

    im = ax_heat.imshow(res_norm, cmap=cmap, aspect='auto', vmin=-1, vmax=1)

    ax_heat.set_xticks(range(n_cat))
    ax_heat.set_xticklabels(categorias, rotation=35, ha='right', fontsize=fontsize_x)
    ax_heat.set_yticks(range(n_clus))
    ax_heat.set_yticklabels(clusters, fontsize=8)

    for i in range(n_clus):
        for j in range(n_cat):
            res = residuos[i, j]
            sig = '*' if abs(res) >= 1.96 else ''
            txt_color = 'white' if abs(res_norm[i, j]) > 0.65 else 'black'
            ax_heat.text(j, i, f'{res:.1f}{sig}',
                         ha='center', va='center',
                         fontsize=11, fontweight='bold', color=txt_color)

    for i in range(1, n_clus):
        ax_heat.axhline(i - 0.5, color='white', linewidth=1.5)

    cbar = plt.colorbar(im, ax=ax_heat, orientation='vertical',
                        fraction=0.02, pad=0.02)
    cbar.set_label('Residuo tipificado\ncorregido', fontsize=7)
    cbar.set_ticks([-1, 0, 1])
    cbar.set_ticklabels(['Infrarrepresentado', 'Sin diferencia', 'Sobrerrepresentado'],
                        fontsize=7)

    nota = ('* |Residuo| > 1,96 indica diferencia significativa al 5%.   '
            'Las barras muestran porcentajes sobre datos elevados (muestra ponderada); '
            'los residuos se calcularon sobre la muestra no elevada.')
    fig.text(0.01, -0.02, nota, fontsize=6.5, color='gray', style='italic')

    plt.savefig(ruta + nombre_archivo, dpi=300, bbox_inches='tight')
    print("Guardado: " + ruta + nombre_archivo)
    plt.show()
    plt.close()


# ===========================================================
# 1. SEXO
# ===========================================================
figura_combinada(
    categorias=['Hombre', 'Mujer'],
    datos_pct=[[31.0,69.0],[34.8,65.2],[45.8,54.2],[47.7,52.3]],
    residuos=[[-10.9,10.9],[-8.3,8.3],[4.9,-4.9],[8.0,-8.0]],
    colores=paleta_2,
    titulo_global='Distribución por sexo según clúster K=4\n(% dentro de cada clúster y residuos tipificados corregidos)',
    nombre_archivo='combinado_sexo.png',
    figsize=(8, 8)
)

# ===========================================================
# 2. GRUPOS DE EDAD
# ===========================================================
figura_combinada(
    categorias=['15-24','25-34','35-44','45-54','55-64','65-74','75-84','85+'],
    datos_pct=[
        [4.9, 9.6,13.7,23.5,21.2,13.6,10.2, 3.3],
        [6.1, 7.0,10.5,16.1,16.6,13.3,15.3,15.2],
        [8.6, 7.6,11.4,17.0,20.9,17.1,12.5, 4.7],
        [6.7, 8.0,12.6,19.4,18.8,18.7,11.5, 4.3],
    ],
    residuos=[
        [-2.5, 1.8, 2.2, 3.8, 3.7,-2.3,-3.5,-4.4],
        [-3.2,-1.1,-3.0,-3.7,-3.6,-5.5, 4.9,18.0],
        [ 4.4,-0.3,-1.4,-3.2,-0.2, 3.1, 1.4,-3.1],
        [-0.8,-0.1, 2.1, 3.4, 0.1, 2.0,-2.4,-6.0],
    ],
    colores=paleta_8,
    titulo_global='Distribución por grupos de edad según clúster K=4\n(% dentro de cada clúster y residuos tipificados corregidos)',
    nombre_archivo='combinado_edad.png',
    figsize=(13, 8)
)

# ===========================================================
# 3. NIVEL DE ESTUDIOS
# ===========================================================
figura_combinada(
    categorias=['No sabe\nleer/escribir','Ed. Primaria\ncompleta','1ª etapa\nE. Sec.',
                'Bachillerato','FP grado\nmedio','FP grado\nsuperior','Estudios\nuniversitarios'],
    datos_pct=[
        [ 1.0,15.6,24.2,13.1,10.6,10.4,25.1],
        [ 2.0,28.5,22.7,13.6, 8.6, 7.3,17.3],
        [ 0.8,18.9,24.8,13.2, 8.3, 8.5,25.6],
        [ 0.6,18.5,20.4,16.9, 8.6, 8.0,27.0],
    ],
    residuos=[
        [-1.1,-4.2, 1.7, 0.0, 3.2, 0.7, 0.3],
        [ 8.0, 8.7,-1.1,-1.6,-0.8,-1.8,-6.7],
        [-1.4, 0.6, 2.0,-2.5,-3.2, 1.2, 1.1],
        [-3.0,-3.4,-2.6, 3.7, 1.7,-0.6, 3.0],
    ],
    colores=paleta_7,
    titulo_global='Distribución por nivel de estudios según clúster K=4\n(% dentro de cada clúster y residuos tipificados corregidos)',
    nombre_archivo='combinado_estudios.png',
    figsize=(13, 8),
    fontsize_x=8
)

# ===========================================================
# 4. ESTADO CIVIL
# ===========================================================
figura_combinada(
    categorias=['Soltero/a','Casado/a','Viudo/a','Separado/a','Divorciado/a'],
    datos_pct=[
        [28.7,49.9, 8.9,2.8,9.6],
        [23.8,49.9,17.7,3.7,4.8],
        [21.7,64.7, 8.7,1.4,3.6],
        [25.4,56.9, 8.7,2.0,7.0],
    ],
    residuos=[
        [ 4.9,-8.1,-0.4, 1.6, 7.2],
        [-2.2,-8.3,13.0, 3.2,-1.6],
        [-7.1,14.0,-2.6,-4.6,-8.7],
        [ 5.8,-3.8,-5.9, 1.7, 5.6],
    ],
    colores=paleta_5,
    titulo_global='Distribución por estado civil según clúster K=4\n(% dentro de cada clúster y residuos tipificados corregidos)',
    nombre_archivo='combinado_estado_civil.png',
    figsize=(10, 8)
)

# ===========================================================
# 5. CLASE SOCIAL OCUPACIONAL
# ===========================================================
figura_combinada(
    categorias=[
        'Directivos\nestab. ≥10',
        'Directivos\nestab. <10',
        'Ocup. intermedias\ny autónomos',
        'Supervisores y\ntéc. cualificados',
        'Trabajadores\ncualificados',
        'Trabajadores\nno cualificados'
    ],
    datos_pct=[
        [12.0, 9.0, 21.1, 13.7, 28.6, 15.6],  
        [ 9.0, 4.7, 20.0, 15.1, 34.5, 16.8],  
        [15.4, 7.1, 19.5, 13.6, 32.5, 12.0],  
        [14.7, 7.4, 21.1, 13.3, 30.2, 13.3],  
    ],
    residuos=[
        [-1.7, 1.4, 0.8, -0.7, -1.0, 1.7],
        [-6.1, -3.9, -1.8, 0.9, 3.4, 5.3],
        [ 3.3, 0.9, -0.4, 0.0, 0.2, -3.5],
        [ 1.8, 0.7, 1.1, -0.1, -1.8, -1.1],
    ],
    colores=paleta_6,
    titulo_global='Distribución por clase social ocupacional según clúster K=4\n(% dentro de cada clúster y residuos tipificados corregidos)',
    nombre_archivo='combinado_clase_social.png',
    figsize=(13, 8),
    fontsize_x=8
)

print("=== Todos los archivos generados correctamente ===")
END PROGRAM.

* ==========================================================.
* TABLA AGREGADA CCAA � CL�STER CON MEDIAS PONDERADAS.
* Excluye casos sin cl�ster asignado.
* ==========================================================.

WEIGHT BY FACTORADULTO.

DATASET DECLARE CCAA_CLUSTER_FACTORES.

TEMPORARY.
SELECT IF (
  (CCAA = '08' OR CCAA = '10' OR CCAA = '11' OR CCAA = '17')
  AND NOT MISSING(CLUS4)
).

AGGREGATE
  /OUTFILE='CCAA_CLUSTER_FACTORES'
  /BREAK=CCAA CLUS4
  /FAC1_MEDIA_CCAA_CLUS=MEAN(FAC1_1)
  /FAC2_MEDIA_CCAA_CLUS=MEAN(FAC2_1)
  /APOYO_MEDIA_CCAA_CLUS=MEAN(FAC_APOYO_PC1)
  /N_CASOS=N.

DATASET ACTIVATE CCAA_CLUSTER_FACTORES.

SORT CASES BY CCAA CLUS4.

LIST CCAA CLUS4 FAC1_MEDIA_CCAA_CLUS FAC2_MEDIA_CCAA_CLUS APOYO_MEDIA_CCAA_CLUS N_CASOS.

WEIGHT OFF.
* ==========================================================.
* REGRESI�N LOG�STICA � PERFIL DE RIESGO PSICOSOCIAL.
*
* Variable dependiente: RIESGO_PSI.
*   1 = Riesgo: C1 o C2.
*   0 = No riesgo: C3 o C4.
*
* Modelos:
*   1. Modelo general.
*   2. Modelo espec�fico solo en personas ocupadas.
* ==========================================================.


* ==========================================================.
* 0. MISSING VALUES.
* ==========================================================.

MISSING VALUES
    C1 C2 C3a
    M3_1 M3_2 M3_3 M3_4
    G7
    O2 Q1
    B6
    A5
    ('9').

MISSING VALUES
    B8
    R1
    ('99').

MISSING VALUES
    H3 H4
    (9).

MISSING VALUES
    CLASE_PR
    (9).

EXECUTE.



* ==========================================================.
* 1. VARIABLE DEPENDIENTE: RIESGO_PSI.
* ==========================================================.

NUMERIC RIESGO_PSI (F1.0).

COMPUTE RIESGO_PSI = 0.
IF (CLUS4 = 1 OR CLUS4 = 2) RIESGO_PSI = 1.
IF (SYSMIS(CLUS4)) RIESGO_PSI = $SYSMIS.

VARIABLE LABELS RIESGO_PSI
    "Perfil de riesgo psicosocial".

VALUE LABELS RIESGO_PSI
    0 "No riesgo (C3 o C4)"
    1 "Riesgo (C1 o C2)".

VARIABLE LEVEL RIESGO_PSI (NOMINAL).

EXECUTE.



* ==========================================================.
* 2. RECODIFICACIONES NECESARIAS PARA LOS MODELOS.
* ==========================================================.


* ----------------------------------------------------------.
* 2.1. Salud percibida general: C1_N.
* 1 = Muy bueno; 5 = Muy malo.
* ----------------------------------------------------------.

NUMERIC C1_N (F1.0).

RECODE C1
    ('1'=1)
    ('2'=2)
    ('3'=3)
    ('4'=4)
    ('5'=5)
    ('9'=SYSMIS)
    INTO C1_N.

VARIABLE LABELS C1_N
    "Estado de salud percibido (1=Muy bueno, 5=Muy malo)".

VALUE LABELS C1_N
    1 "Muy bueno"
    2 "Bueno"
    3 "Regular"
    4 "Malo"
    5 "Muy malo".

VARIABLE LEVEL C1_N (ORDINAL).

EXECUTE.



* ----------------------------------------------------------.
* 2.2. Enfermedad cr�nica: C2_BIN.
* 0 = No; 1 = S�.
* ----------------------------------------------------------.

NUMERIC C2_BIN (F1.0).

RECODE C2
    ('1'=1)
    ('2'=0)
    ('9'=SYSMIS)
    INTO C2_BIN.

VARIABLE LABELS C2_BIN
    "Enfermedad o problema de salud cr�nico (0=No, 1=S�)".

VALUE LABELS C2_BIN
    0 "No"
    1 "S�".

VARIABLE LEVEL C2_BIN (NOMINAL).

EXECUTE.



* ----------------------------------------------------------.
* 2.3. Limitaci�n en actividades: C3a_R.
* Recodificada para que valores altos indiquen m�s limitaci�n.
* 1 = Nada limitado/a; 3 = Gravemente limitado/a.
* ----------------------------------------------------------.

NUMERIC C3a_N C3a_R (F1.0).

RECODE C3a
    ('1'=1)
    ('2'=2)
    ('3'=3)
    ('9'=SYSMIS)
    INTO C3a_N.

RECODE C3a_N
    (1=3)
    (2=2)
    (3=1)
    (ELSE=SYSMIS)
    INTO C3a_R.

VARIABLE LABELS C3a_R
    "Limitaci�n en actividades cotidianas (1=Nada, 3=Grave)".

VALUE LABELS C3a_R
    1 "Nada limitado/a"
    2 "Limitado/a, pero no gravemente"
    3 "Gravemente limitado/a".

VARIABLE LEVEL C3a_R (ORDINAL).

EXECUTE.



* ----------------------------------------------------------.
* 2.4. Privaci�n sanitaria por razones econ�micas.
* �ndice 0-4: n�mero de atenciones no recibidas por motivos econ�micos.
* ----------------------------------------------------------.

NUMERIC M3_1_N M3_2_N M3_3_N M3_4_N (F1.0).

RECODE M3_1
    ('1'=1)
    ('2'=2)
    ('3'=3)
    ('9'=SYSMIS)
    INTO M3_1_N.

RECODE M3_2
    ('1'=1)
    ('2'=2)
    ('3'=3)
    ('9'=SYSMIS)
    INTO M3_2_N.

RECODE M3_3
    ('1'=1)
    ('2'=2)
    ('3'=3)
    ('9'=SYSMIS)
    INTO M3_3_N.

RECODE M3_4
    ('1'=1)
    ('2'=2)
    ('3'=3)
    ('9'=SYSMIS)
    INTO M3_4_N.

VARIABLE LABELS
    M3_1_N "Dej� de recibir atenci�n m�dica por razones econ�micas"
    M3_2_N "Dej� de recibir atenci�n dental por razones econ�micas"
    M3_3_N "Dej� de tomar medicamento recetado por razones econ�micas"
    M3_4_N "Dej� de recibir atenci�n de salud mental por razones econ�micas".

VALUE LABELS M3_1_N M3_2_N M3_3_N M3_4_N
    1 "S�, dej� de recibir atenci�n"
    2 "No"
    3 "No lo ha necesitado".

VARIABLE LEVEL M3_1_N M3_2_N M3_3_N M3_4_N (NOMINAL).

NUMERIC PRIVACION_SANIT (F1.0).

COMPUTE PRIVACION_SANIT = 0.

IF (M3_1_N = 1) PRIVACION_SANIT = PRIVACION_SANIT + 1.
IF (M3_2_N = 1) PRIVACION_SANIT = PRIVACION_SANIT + 1.
IF (M3_3_N = 1) PRIVACION_SANIT = PRIVACION_SANIT + 1.
IF (M3_4_N = 1) PRIVACION_SANIT = PRIVACION_SANIT + 1.

IF (SYSMIS(M3_1_N) AND SYSMIS(M3_2_N) AND SYSMIS(M3_3_N) AND SYSMIS(M3_4_N))
    PRIVACION_SANIT = $SYSMIS.

VARIABLE LABELS PRIVACION_SANIT
    "N�mero de atenciones sanitarias no recibidas por razones econ�micas (0-4)".

VARIABLE LEVEL PRIVACION_SANIT (SCALE).

EXECUTE.



* ----------------------------------------------------------.
* 2.5. Actividad f�sica: O2_N.
* 1 = Sedentario; 4 = Entrena regularmente.
* ----------------------------------------------------------.

NUMERIC O2_N (F1.0).

RECODE O2
    ('1'=1)
    ('2'=2)
    ('3'=3)
    ('4'=4)
    ('9'=SYSMIS)
    INTO O2_N.

VARIABLE LABELS O2_N
    "Actividad f�sica en tiempo libre (1=Sedentario, 4=Entrena regularmente)".

VALUE LABELS O2_N
    1 "Sedentario/a"
    2 "Actividad f�sica ocasional"
    3 "Actividad f�sica varias veces al mes"
    4 "Entrenamiento deportivo varias veces a la semana".

VARIABLE LEVEL O2_N (ORDINAL).

EXECUTE.



* ----------------------------------------------------------.
* 2.6. Consumo de tabaco: Q1_N.
* ----------------------------------------------------------.

NUMERIC Q1_N (F1.0).

RECODE Q1
    ('1'=1)
    ('2'=2)
    ('3'=3)
    ('4'=4)
    ('9'=SYSMIS)
    INTO Q1_N.

VARIABLE LABELS Q1_N
    "Consumo de tabaco".

VALUE LABELS Q1_N
    1 "Fuma a diario"
    2 "Fuma, pero no a diario"
    3 "No fuma, pero ha fumado"
    4 "No fuma ni ha fumado nunca".

VARIABLE LEVEL Q1_N (NOMINAL).

EXECUTE.



* ----------------------------------------------------------.
* 2.7. Consumo de alcohol agrupado: R1_REC.
* 1 = Frecuente; 2 = Ocasional; 3 = No bebe o ha dejado.
* ----------------------------------------------------------.

NUMERIC R1_N (F2.0).

RECODE R1
    ('01'=1)
    ('02'=2)
    ('03'=3)
    ('04'=4)
    ('05'=5)
    ('06'=6)
    ('07'=7)
    ('08'=8)
    ('09'=9)
    ('99'=SYSMIS)
    INTO R1_N.

NUMERIC R1_REC (F1.0).

RECODE R1_N
    (1 2 3 4 = 1)
    (5 6 7 = 2)
    (8 9 = 3)
    (ELSE = SYSMIS)
    INTO R1_REC.

VARIABLE LABELS R1_REC
    "Frecuencia consumo alcohol (agrupada)".

VALUE LABELS R1_REC
    1 "Consumo frecuente (al menos 1-2 d�as/semana)"
    2 "Consumo ocasional (menos de 1 vez/semana)"
    3 "No bebe o ha dejado".

VARIABLE LEVEL R1_REC (NOMINAL).

EXECUTE.



* ----------------------------------------------------------.
* 2.8. Situaci�n laboral.
* 1 = Ocupado/a; 2 = Desempleado/a; 3 = Inactivo/a.
* ----------------------------------------------------------.

NUMERIC B6_N (F1.0).

RECODE B6
    ('1'=1)
    ('2'=2)
    ('3'=3)
    ('4'=4)
    ('5'=5)
    ('9'=SYSMIS)
    INTO B6_N.

VARIABLE LABELS B6_N
    "Tiempo en situaci�n de desempleo".

VALUE LABELS B6_N
    1 "No ha trabajado nunca"
    2 "Menos de 6 meses"
    3 "De 6 meses a menos de 1 a�o"
    4 "De 1 a�o a menos de 2 a�os"
    5 "M�s de 2 a�os".

VARIABLE LEVEL B6_N (ORDINAL).


NUMERIC B8_N (F2.0).

RECODE B8
    ('01'=1)
    ('02'=2)
    ('03'=3)
    ('04'=4)
    ('05'=5)
    ('06'=6)
    ('07'=7)
    ('08'=8)
    ('09'=9)
    ('99'=SYSMIS)
    INTO B8_N.

VARIABLE LABELS B8_N
    "Tipo de contrato o relaci�n laboral".

VALUE LABELS B8_N
    1 "Funcionario/a"
    2 "Duraci�n indefinida"
    3 "Temporal"
    4 "Verbal o sin contrato"
    5 "Empresario/a con asalariados"
    6 "Aut�nomo/a sin asalariados"
    7 "Ayuda familiar"
    8 "Miembro de cooperativa"
    9 "Otra situaci�n".

VARIABLE LEVEL B8_N (NOMINAL).


NUMERIC SITUACION_LABORAL (F1.0).

COMPUTE SITUACION_LABORAL = $SYSMIS.

IF (NOT SYSMIS(B8_N)) SITUACION_LABORAL = 1.
IF (SYSMIS(SITUACION_LABORAL) AND (B6_N >= 2 AND B6_N <= 5)) SITUACION_LABORAL = 2.
IF (SYSMIS(SITUACION_LABORAL)) SITUACION_LABORAL = 3.

VARIABLE LABELS SITUACION_LABORAL
    "Situaci�n laboral (3 categor�as)".

VALUE LABELS SITUACION_LABORAL
    1 "Ocupado/a"
    2 "Desempleado/a"
    3 "Inactivo/a".

VARIABLE LEVEL SITUACION_LABORAL (NOMINAL).

EXECUTE.



* ----------------------------------------------------------.
* 2.9. Estado civil recodificado: A5_REC.
* Referencia en los modelos: Casado/a.
* A5 original es string.
* ----------------------------------------------------------.

NUMERIC A5_REC (F1.0).

RECODE A5
    ('2'=1)
    ('1'=2)
    ('3'=3)
    ('4'=4)
    ('5'=5)
    ('9'=SYSMIS)
    INTO A5_REC.

VARIABLE LABELS A5_REC
    "Estado civil legal recodificado (referencia=Casado/a)".

VALUE LABELS A5_REC
    1 "Casado/a"
    2 "Soltero/a"
    3 "Viudo/a"
    4 "Separado/a legalmente"
    5 "Divorciado/a".

VARIABLE LEVEL A5_REC (NOMINAL).

EXECUTE.



* ==========================================================.
* 3. VARIABLES ESPEC�FICAS PARA MODELO DE OCUPADOS.
* ==========================================================.


* ----------------------------------------------------------.
* 3.1. Edad agrupada para ocupados.
* ----------------------------------------------------------.

NUMERIC EDAD_OCUP_REC (F1.0).

RECODE EDAD_GRUPOS
    (1=1)
    (2=2)
    (3=3)
    (4=4)
    (5=5)
    (6=6)
    (7=6)
    (8=6)
    (9=SYSMIS)
    INTO EDAD_OCUP_REC.

VARIABLE LABELS EDAD_OCUP_REC
    "Edad agrupada para modelo de ocupados".

VALUE LABELS EDAD_OCUP_REC
    1 "15-24 a�os"
    2 "25-34 a�os"
    3 "35-44 a�os"
    4 "45-54 a�os"
    5 "55-64 a�os"
    6 "65 a�os o m�s".

VARIABLE LEVEL EDAD_OCUP_REC (NOMINAL).

EXECUTE.


* ----------------------------------------------------------.
* 3.2. Dolor agrupado para ocupados.
* Se agrupa severo + extremo.
* ----------------------------------------------------------.

NUMERIC G7_OCUP_REC (F1.0).

RECODE G7
    ('1'=1)
    ('2'=2)
    ('3'=3)
    ('4'=4)
    ('5'=5)
    ('6'=5)
    ('9'=SYSMIS)
    INTO G7_OCUP_REC.

VARIABLE LABELS G7_OCUP_REC
    "Dolor padecido durante las �ltimas 4 semanas, agrupado para ocupados".

VALUE LABELS G7_OCUP_REC
    1 "Ninguno"
    2 "Muy leve"
    3 "Leve"
    4 "Moderado"
    5 "Severo o extremo".

VARIABLE LEVEL G7_OCUP_REC (NOMINAL).

EXECUTE.



* ----------------------------------------------------------.
* 3.3. Clase social ocupacional limpia para ocupados.
* Se excluye No contesta.
* CLASE_PR es string en tu base.
* ----------------------------------------------------------.

NUMERIC CLASE_PR_OCUP (F1.0).

RECODE CLASE_PR
    ('1'=1)
    ('2'=2)
    ('3'=3)
    ('4'=4)
    ('5'=5)
    ('6'=6)
    ('9'=SYSMIS)
    INTO CLASE_PR_OCUP.

VARIABLE LABELS CLASE_PR_OCUP
    "Clase social ocupacional, excluyendo no contesta".

VALUE LABELS CLASE_PR_OCUP
    1 "Directores/as y gerentes de establecimientos de 10 o m�s asalariados"
    2 "Directores/as y gerentes de establecimientos de menos de 10 asalariados"
    3 "Ocupaciones intermedias y trabajadores/as por cuenta propia"
    4 "Supervisores/as y trabajadores/as en ocupaciones t�cnicas"
    5 "Trabajadores/as cualificados/as del sector primario y otros"
    6 "Trabajadores/as no cualificados/as".

VARIABLE LEVEL CLASE_PR_OCUP (NOMINAL).

EXECUTE.



* ==========================================================.
* 4. COMPROBACI�N GENERAL M�NIMA.
* ==========================================================.

FREQUENCIES VARIABLES=
    RIESGO_PSI
    SEXOa
    EDAD_GRUPOS
    EDAD_OCUP_REC
    NIVEST
    A5_REC
    CLASE_PR
    CLASE_PR_OCUP
    SITUACION_LABORAL
    C1_N
    C2_BIN
    C3a_R
    G7
    G7_OCUP_REC
    O2_N
    Q1_N
    R1_REC
    PRIVACION_SANIT
    H3
    H4
  /ORDER=ANALYSIS.

DESCRIPTIVES VARIABLES=RIESGO_PSI
  /STATISTICS=MEAN.



* ==========================================================.
* 5. MODELO GENERAL FINAL.
* Toda la poblaci�n con datos v�lidos.
* ==========================================================.

LOGISTIC REGRESSION VARIABLES RIESGO_PSI
  /METHOD=ENTER
      SEXOa
      EDAD_GRUPOS
      NIVEST
      A5_REC
      CLASE_PR
      SITUACION_LABORAL
      C1_N
      C2_BIN
      C3a_R
      G7
      O2_N
      Q1_N
      R1_REC
      PRIVACION_SANIT
  /CATEGORICAL =
      SEXOa
      EDAD_GRUPOS
      NIVEST
      A5_REC
      CLASE_PR
      SITUACION_LABORAL
      G7
      Q1_N
      R1_REC
  /CONTRAST (SEXOa)=Indicator
  /CONTRAST (EDAD_GRUPOS)=Indicator(1)
  /CONTRAST (NIVEST)=Indicator
  /CONTRAST (A5_REC)=Indicator(1)
  /CONTRAST (CLASE_PR)=Indicator(6)
  /CONTRAST (SITUACION_LABORAL)=Indicator(1)
  /CONTRAST (G7)=Indicator(1)
  /CONTRAST (Q1_N)=Indicator(4)
  /CONTRAST (R1_REC)=Indicator(3)
  /PRINT=GOODFIT CI(95)
  /CRITERIA=CUT(0.231) ITERATE(20).



* ==========================================================.
* 6. MODELO ESPEC�FICO SOLO EN PERSONAS OCUPADAS.
* Incluye estr�s laboral y satisfacci�n laboral.
* ==========================================================.

TEMPORARY.
SELECT IF (SITUACION_LABORAL = 1).

LOGISTIC REGRESSION VARIABLES RIESGO_PSI
  /METHOD=ENTER
      SEXOa
      EDAD_OCUP_REC
      A5_REC
      CLASE_PR_OCUP
      C1_N
      C2_BIN
      C3a_R
      G7_OCUP_REC
      O2_N
      Q1_N
      R1_REC
      PRIVACION_SANIT
      H3
      H4
  /CATEGORICAL =
      SEXOa
      EDAD_OCUP_REC
      A5_REC
      CLASE_PR_OCUP
      G7_OCUP_REC
      Q1_N
      R1_REC
  /CONTRAST (SEXOa)=Indicator
  /CONTRAST (EDAD_OCUP_REC)=Indicator(1)
  /CONTRAST (A5_REC)=Indicator(1)
  /CONTRAST (CLASE_PR_OCUP)=Indicator(6)
  /CONTRAST (G7_OCUP_REC)=Indicator(1)
  /CONTRAST (Q1_N)=Indicator(4)
  /CONTRAST (R1_REC)=Indicator(3)
  /PRINT=GOODFIT CI(95)
  /CRITERIA=CUT(0.231) ITERATE(50).

