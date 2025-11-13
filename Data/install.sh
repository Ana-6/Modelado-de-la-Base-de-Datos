{\rtf1\ansi\ansicpg1252\cocoartf2818
\cocoatextscaling0\cocoaplatform0{\fonttbl\f0\fswiss\fcharset0 Helvetica;}
{\colortbl;\red255\green255\blue255;}
{\*\expandedcolortbl;;}
\paperw11900\paperh16840\margl1440\margr1440\vieww11520\viewh8400\viewkind0
\pard\tx720\tx1440\tx2160\tx2880\tx3600\tx4320\tx5040\tx5760\tx6480\tx7200\tx7920\tx8640\pardirnatural\partightenfactor0

\f0\fs24 \cf0 #!/bin/bash\
echo "=== INSTALACI\'d3N SISTEMA DATA WAREHOUSE ==="\
\
echo "1. PRIMARY: Configuraci\'f3n inicial..."\
psql -U postgres -f "Data/PRIMARY/01_tablas_maestras.sql"\
\
echo "2. CURRENT: Datos actuales..."\
psql -U postgres -d dw_sistema_ventas -f "Data/CURRENT/02_datos_actuales.sql"\
\
echo "3. HISTORY: Datos hist\'f3ricos..."\
psql -U postgres -d dw_sistema_ventas -f "Data/HISTORY/03_datos_historicos.sql"\
\
echo "4. INDEX: \'cdndices y constraints..."\
psql -U postgres -d dw_sistema_ventas -f "Data/INDEX/04_indices_constraints.sql"\
\
echo "\uc0\u9989  Instalaci\'f3n completada"}