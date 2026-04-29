MEDICAL_CASES = [
  # === CARDIOLOGÍA (20 casos) ===
  {
    symptom_group: "cardiologia",
    diagnosis: "Infarto agudo de miocardio",
    urgency_score: 9.5,
    recommendation: "Llame al SAMU 131 inmediatamente. No conduzca. Mastique aspirina si está disponible.",
    characteristics: %w[opresivo irradiado_brazo continuo],
    additional_symptoms: %w[sudor_frio nauseas dificultad_respirar palpitaciones],
    risk_factors: %w[hipertension diabetes cardiopatia tabaquismo],
    embedding_text: "Dolor opresivo en pecho irradiado a brazo izquierdo con sudor frío, náuseas y dificultad para respirar"
  },
  {
    symptom_group: "cardiologia",
    diagnosis: "Angina inestable",
    urgency_score: 8.2,
    recommendation: "Consulta de urgencia hoy. Reposo absoluto. No realizar esfuerzos.",
    characteristics: %w[opresivo irradiado_brazo intermitente],
    additional_symptoms: %w[sudor_frio nauseas],
    risk_factors: %w[hipertension diabetes tabaquismo],
    embedding_text: "Dolor opresivo en pecho que aparece en reposo, irradiado a brazo izquierdo, con sudoración"
  },
  {
    symptom_group: "cardiologia",
    diagnosis: "Arritmia ventricular",
    urgency_score: 8.5,
    recommendation: "Consulta de urgencia inmediata. Evite actividad física.",
    characteristics: %w[palpitaciones irregular],
    additional_symptoms: %w[mareo dificultad_respirar sudor_frio],
    risk_factors: %w[cardiopatia hipertension],
    embedding_text: "Palpitaciones irregulares intensas con mareo y dificultad respiratoria"
  },
  {
    symptom_group: "cardiologia",
    diagnosis: "Insuficiencia cardíaca aguda",
    urgency_score: 8.8,
    recommendation: "Urgencia hospitalaria. Posición semisentado. Llame al SAMU.",
    characteristics: %w[dificultad_respirar],
    additional_symptoms: %w[hinchazón nauseas confusion],
    risk_factors: %w[cardiopatia hipertension diabetes],
    embedding_text: "Dificultad respiratoria severa con hinchazón de piernas y confusión"
  },
  {
    symptom_group: "cardiologia",
    diagnosis: "Pericarditis aguda",
    urgency_score: 7.0,
    recommendation: "Consulta médica hoy. Evite actividad física intensa.",
    characteristics: %w[punzante posicional],
    additional_symptoms: %w[fiebre],
    risk_factors: %w[infeccion_viral reciente],
    embedding_text: "Dolor punzante en pecho que empeora al acostarse y mejora al inclinarse hacia adelante"
  },
  {
    symptom_group: "cardiologia",
    diagnosis: "Taquicardia supraventricular",
    urgency_score: 6.5,
    recommendation: "Consulta médica pronto. Maniobras vagales pueden ayudar.",
    characteristics: %w[palpitaciones rapido],
    additional_symptoms: %w[mareo dificultad_respirar],
    risk_factors: [],
    embedding_text: "Palpitaciones muy rápidas de inicio súbito con mareo leve"
  },
  {
    symptom_group: "cardiologia",
    diagnosis: "Hipertensión severa",
    urgency_score: 7.5,
    recommendation: "Consulta de urgencia. Tomar medicación antihipertensiva indicada.",
    characteristics: %w[cefalea],
    additional_symptoms: %w[vision_borrosa nauseas],
    risk_factors: %w[hipertension],
    embedding_text: "Dolor de cabeza intenso con visión borrosa en paciente hipertenso"
  },
  {
    symptom_group: "cardiologia",
    diagnosis: "Síncope cardíaco",
    urgency_score: 8.0,
    recommendation: "Urgencia médica. Colocar en posición horizontal. Monitorear signos vitales.",
    characteristics: %w[perdida_conciencia],
    additional_symptoms: %w[palpitaciones sudor_frio],
    risk_factors: %w[cardiopatia],
    embedding_text: "Pérdida de conciencia súbita precedida por palpitaciones y sudoración"
  },
  {
    symptom_group: "cardiologia",
    diagnosis: "Endocarditis bacteriana",
    urgency_score: 7.8,
    recommendation: "Hospitalización urgente. Requiere antibióticos intravenosos.",
    characteristics: %w[fiebre persistente],
    additional_symptoms: %w[fiebre_alta sudor_frio palpitaciones],
    risk_factors: %w[cardiopatia procedimiento_dental],
    embedding_text: "Fiebre persistente con escalofríos en paciente con cardiopatía o válvula protésica"
  },
  {
    symptom_group: "cardiologia",
    diagnosis: "Tromboembolismo pulmonar",
    urgency_score: 9.2,
    recommendation: "EMERGENCIA. Llame al SAMU 131 inmediatamente.",
    characteristics: %w[dificultad_respirar punzante],
    additional_symptoms: %w[hemoptisis taquicardia sudor_frio],
    risk_factors: %w[inmovilidad viaje_largo cirugía_reciente],
    embedding_text: "Dificultad respiratoria súbita con dolor pleurítico y hemoptisis, historia de inmovilidad"
  },
  {
    symptom_group: "cardiologia",
    diagnosis: "Miocarditis",
    urgency_score: 7.5,
    recommendation: "Consulta urgente. Reposo absoluto. Ecocardiograma urgente.",
    characteristics: %w[dolor_pecho sordo],
    additional_symptoms: %w[fiebre dificultad_respirar],
    risk_factors: %w[infeccion_viral reciente],
    embedding_text: "Dolor pecho sordo con fiebre posterior a infección viral reciente"
  },
  {
    symptom_group: "cardiologia",
    diagnosis: "Flutter auricular",
    urgency_score: 6.0,
    recommendation: "Consulta médica en el día. Monitoreo ECG necesario.",
    characteristics: %w[palpitaciones regular],
    additional_symptoms: %w[cansancio mareo],
    risk_factors: %w[hipertension cardiopatia],
    embedding_text: "Palpitaciones regulares rápidas con fatiga y mareo leve"
  },
  {
    symptom_group: "cardiologia",
    diagnosis: "Angina estable",
    urgency_score: 5.5,
    recommendation: "Control cardiológico esta semana. Nitroglicerina sublingual si persiste.",
    characteristics: %w[opresivo esfuerzo],
    additional_symptoms: %w[cansancio],
    risk_factors: %w[hipertension diabetes tabaquismo],
    embedding_text: "Dolor opresivo en pecho solo al hacer esfuerzo que cede con reposo"
  },
  {
    symptom_group: "cardiologia",
    diagnosis: "Disección aórtica",
    urgency_score: 9.8,
    recommendation: "EMERGENCIA ABSOLUTA. Llame al SAMU 131 ahora.",
    characteristics: %w[desgarrante migratorio],
    additional_symptoms: %w[sudor_frio perdida_conciencia],
    risk_factors: %w[hipertension marfan],
    embedding_text: "Dolor desgarrante en pecho que migra hacia espalda de inicio súbito"
  },
  {
    symptom_group: "cardiologia",
    diagnosis: "Bloqueo auriculoventricular completo",
    urgency_score: 8.3,
    recommendation: "Urgencia hospitalaria. Puede requerir marcapasos temporal.",
    characteristics: %w[bradicardia],
    additional_symptoms: %w[mareo sincope confusion],
    risk_factors: %w[cardiopatia edad_avanzada],
    embedding_text: "Bradicardia severa con síncopes y mareo en paciente mayor"
  },
  {
    symptom_group: "cardiologia",
    diagnosis: "Insuficiencia cardíaca crónica compensada",
    urgency_score: 3.5,
    recommendation: "Control con cardiólogo. Ajuste de medicación si hay cambios.",
    characteristics: %w[fatiga],
    additional_symptoms: %w[hinchazón cansancio],
    risk_factors: %w[cardiopatia hipertension diabetes],
    embedding_text: "Fatiga crónica con edema leve en tobillos, sin descompensación aguda"
  },
  {
    symptom_group: "cardiologia",
    diagnosis: "Síndrome de Wolff-Parkinson-White",
    urgency_score: 7.0,
    recommendation: "Evaluación cardiológica urgente. Evitar maniobras vagales.",
    characteristics: %w[palpitaciones paroxístico],
    additional_symptoms: %w[mareo dificultad_respirar],
    risk_factors: [],
    embedding_text: "Palpitaciones paroxísticas súbitas de alta frecuencia con mareo"
  },
  {
    symptom_group: "cardiologia",
    diagnosis: "Estenosis aórtica severa",
    urgency_score: 7.2,
    recommendation: "Evaluación cardiológica urgente. Ecocardiograma prioritario.",
    characteristics: %w[soplo sincope],
    additional_symptoms: %w[dificultad_respirar cansancio],
    risk_factors: %w[edad_avanzada],
    embedding_text: "Síncope de esfuerzo con disnea en paciente mayor con soplo sistólico"
  },
  {
    symptom_group: "cardiologia",
    diagnosis: "Contusión cardíaca",
    urgency_score: 7.5,
    recommendation: "Urgencia hospitalaria post-trauma. Monitoreo ECG 24h.",
    characteristics: %w[dolor_pecho trauma],
    additional_symptoms: %w[palpitaciones],
    risk_factors: %w[trauma_toracico],
    embedding_text: "Dolor pecho y palpitaciones tras traumatismo torácico"
  },
  {
    symptom_group: "cardiologia",
    diagnosis: "Hipotensión ortostática",
    urgency_score: 3.0,
    recommendation: "Hidratación. Levantarse lentamente. Control médico rutinario.",
    characteristics: %w[mareo posicional],
    additional_symptoms: %w[vision_borrosa],
    risk_factors: %w[deshidratacion medicacion_antihipertensiva],
    embedding_text: "Mareo al ponerse de pie con visión borrosa breve"
  },

  # === NEUROLOGÍA (15 casos) ===
  {
    symptom_group: "neurologia",
    diagnosis: "Accidente cerebrovascular (ACV/Stroke)",
    urgency_score: 9.8,
    recommendation: "EMERGENCIA. Llame al SAMU 131 AHORA. Tiempo cerebro = tiempo.",
    characteristics: %w[paralisis unilateral],
    additional_symptoms: %w[dificultad_habla vision_borrosa confusion],
    risk_factors: %w[hipertension diabetes cardiopatia tabaquismo],
    embedding_text: "Parálisis facial o de extremidades de inicio súbito con dificultad para hablar"
  },
  {
    symptom_group: "neurologia",
    diagnosis: "Meningitis bacteriana",
    urgency_score: 9.5,
    recommendation: "EMERGENCIA ABSOLUTA. Llame al SAMU 131. Antibióticos urgentes.",
    characteristics: %w[cefalea rigidez_nuca fiebre],
    additional_symptoms: %w[fiebre_alta confusion vomito fotofobia],
    risk_factors: %w[inmunosupresion contacto_caso],
    embedding_text: "Dolor de cabeza intenso con rigidez de nuca, fiebre alta y fotofobia de aparición súbita"
  },
  {
    symptom_group: "neurologia",
    diagnosis: "Hemorragia subaracnoidea",
    urgency_score: 9.7,
    recommendation: "EMERGENCIA. El peor dolor de cabeza de la vida. SAMU 131.",
    characteristics: %w[cefalea explosiva],
    additional_symptoms: %w[vomito rigidez_nuca confusion],
    risk_factors: %w[hipertension aneurisma_conocido],
    embedding_text: "Cefalea explosiva de inicio súbito descrita como el peor dolor de cabeza de la vida"
  },
  {
    symptom_group: "neurologia",
    diagnosis: "Crisis epiléptica",
    urgency_score: 8.0,
    recommendation: "Proteger de golpes. Posición lateral. Llamar SAMU si dura >5 min.",
    characteristics: %w[convulsiones],
    additional_symptoms: %w[confusion perdida_conciencia],
    risk_factors: %w[epilepsia trauma_craneal fiebre_alta],
    embedding_text: "Convulsiones con movimientos tónicos-clónicos y pérdida de conciencia"
  },
  {
    symptom_group: "neurologia",
    diagnosis: "Migraña con aura",
    urgency_score: 4.5,
    recommendation: "Analgésico específico para migraña. Ambiente oscuro y silencioso.",
    characteristics: %w[cefalea pulsátil unilateral],
    additional_symptoms: %w[nauseas vomito vision_borrosa fotofobia],
    risk_factors: %w[historia_migraña],
    embedding_text: "Cefalea pulsátil unilateral con náuseas, fotofobia y alteraciones visuales previas"
  },
  {
    symptom_group: "neurologia",
    diagnosis: "AIT (Ataque isquémico transitorio)",
    urgency_score: 8.5,
    recommendation: "Urgencia hospitalaria. Alto riesgo de ACV en 48h. No espere.",
    characteristics: %w[paralisis transitoria],
    additional_symptoms: %w[dificultad_habla vision_borrosa mareo],
    risk_factors: %w[hipertension diabetes cardiopatia],
    embedding_text: "Pérdida transitoria de fuerza o habla que se recupera sola en minutos"
  },
  {
    symptom_group: "neurologia",
    diagnosis: "Encefalitis viral",
    urgency_score: 8.8,
    recommendation: "Urgencia hospitalaria inmediata. Requiere antivirales.",
    characteristics: %w[fiebre confusion],
    additional_symptoms: %w[fiebre_alta convulsiones cefalea],
    risk_factors: %w[inmunosupresion],
    embedding_text: "Fiebre con confusión progresiva y convulsiones en paciente previamente sano"
  },
  {
    symptom_group: "neurologia",
    diagnosis: "Neuralgia del trigémino",
    urgency_score: 4.0,
    recommendation: "Consulta neurológica esta semana. Carbamazepina de primera línea.",
    characteristics: %w[punzante facial paroxístico],
    additional_symptoms: [],
    risk_factors: %w[edad_mayor_50],
    embedding_text: "Dolor facial eléctrico unilateral de inicio y fin súbito al tocar la cara o comer"
  },
  {
    symptom_group: "neurologia",
    diagnosis: "Esclerosis múltiple brote agudo",
    urgency_score: 7.0,
    recommendation: "Consulta neurológica urgente. Corticoides en pulsos.",
    characteristics: %w[debilidad_extremidades vision_borrosa],
    additional_symptoms: %w[mareo parestesias],
    risk_factors: %w[em_diagnosticada],
    embedding_text: "Debilidad en extremidades con visión borrosa y parestesias en paciente con EM"
  },
  {
    symptom_group: "neurologia",
    diagnosis: "Vértigo posicional paroxístico benigno",
    urgency_score: 2.5,
    recommendation: "Maniobra de Epley. Control otorrinolaringológico.",
    characteristics: %w[vertigo posicional],
    additional_symptoms: %w[nauseas],
    risk_factors: [],
    embedding_text: "Vértigo intenso y breve al cambiar de posición, especialmente al girar la cabeza"
  },
  {
    symptom_group: "neurologia",
    diagnosis: "Hematoma subdural",
    urgency_score: 8.5,
    recommendation: "Urgencia hospitalaria. TC craneal urgente.",
    characteristics: %w[cefalea confusion progresiva],
    additional_symptoms: %w[confusion vision_borrosa],
    risk_factors: %w[trauma_craneal anticoagulantes edad_avanzada],
    embedding_text: "Cefalea progresiva con confusión creciente tras trauma craneal o en anciano anticoagulado"
  },
  {
    symptom_group: "neurologia",
    diagnosis: "Parálisis de Bell",
    urgency_score: 5.0,
    recommendation: "Consulta neurológica en 24-48h. Corticoides orales iniciales.",
    characteristics: %w[paralisis_facial unilateral],
    additional_symptoms: [],
    risk_factors: %w[infeccion_viral],
    embedding_text: "Parálisis facial unilateral de inicio súbito sin causa aparente"
  },
  {
    symptom_group: "neurologia",
    diagnosis: "Síndrome de Guillain-Barré",
    urgency_score: 8.5,
    recommendation: "Hospitalización urgente. Riesgo de parálisis respiratoria.",
    characteristics: %w[debilidad_ascendente],
    additional_symptoms: %w[parestesias dificultad_respirar],
    risk_factors: %w[infeccion_reciente],
    embedding_text: "Debilidad progresiva que sube desde piernas a brazos con parestesias, post infección"
  },
  {
    symptom_group: "neurologia",
    diagnosis: "Cefalea tensional",
    urgency_score: 1.5,
    recommendation: "Analgésico simple. Descanso. Técnicas de relajación.",
    characteristics: %w[cefalea opresiva bilateral],
    additional_symptoms: [],
    risk_factors: %w[estres],
    embedding_text: "Dolor de cabeza en banda bilateral de intensidad leve a moderada, sin náuseas"
  },
  {
    symptom_group: "neurologia",
    diagnosis: "Neuritis óptica",
    urgency_score: 6.5,
    recommendation: "Consulta oftalmológica/neurológica urgente. TC/RM cerebral.",
    characteristics: %w[vision_borrosa dolor_ocular],
    additional_symptoms: [],
    risk_factors: %w[em_diagnosticada],
    embedding_text: "Pérdida de visión unilateral con dolor al mover el ojo"
  },

  # === RESPIRATORIO (15 casos) ===
  {
    symptom_group: "respiratorio",
    diagnosis: "Anafilaxia",
    urgency_score: 10.0,
    recommendation: "EMERGENCIA VITAL. Adrenalina IM. Llame al SAMU 131 INMEDIATAMENTE.",
    characteristics: %w[dificultad_respirar urticaria hinchazón],
    additional_symptoms: %w[hinchazón urticaria hipotension],
    risk_factors: %w[alergia_conocida picadura alimento_alergeno],
    embedding_text: "Dificultad respiratoria súbita con urticaria generalizada e hinchazón de labios o garganta"
  },
  {
    symptom_group: "respiratorio",
    diagnosis: "Neumotórax espontáneo",
    urgency_score: 8.8,
    recommendation: "Urgencia hospitalaria. No dar O2 al 100%. Drenaje pleural.",
    characteristics: %w[dificultad_respirar punzante lateral],
    additional_symptoms: %w[taquicardia],
    risk_factors: %w[tabaquismo alto_delgado],
    embedding_text: "Dolor torácico lateral punzante de inicio súbito con dificultad respiratoria en adulto joven"
  },
  {
    symptom_group: "respiratorio",
    diagnosis: "Crisis asmática severa",
    urgency_score: 8.0,
    recommendation: "Broncodilatador inmediato. Si no mejora, SAMU 131.",
    characteristics: %w[sibilancias dificultad_respirar],
    additional_symptoms: %w[dificultad_respirar],
    risk_factors: %w[asma],
    embedding_text: "Sibilancias con dificultad respiratoria severa en paciente asmático que no responde al inhalador"
  },
  {
    symptom_group: "respiratorio",
    diagnosis: "Neumonía grave",
    urgency_score: 7.5,
    recommendation: "Hospitalización. Antibióticos sistémicos. Oxigenoterapia.",
    characteristics: %w[fiebre tos_productiva],
    additional_symptoms: %w[fiebre_alta dificultad_respirar],
    risk_factors: %w[edad_avanzada inmunosupresion epoc],
    embedding_text: "Fiebre alta con tos productiva purulenta y dificultad respiratoria progresiva"
  },
  {
    symptom_group: "respiratorio",
    diagnosis: "EPOC exacerbación aguda",
    urgency_score: 7.0,
    recommendation: "Consulta urgente. Broncodilatadores, corticoides y antibióticos.",
    characteristics: %w[dificultad_respirar tos_productiva],
    additional_symptoms: %w[fiebre cianosis],
    risk_factors: %w[epoc tabaquismo],
    embedding_text: "Aumento de disnea y tos con esputo purulento en paciente con EPOC"
  },
  {
    symptom_group: "respiratorio",
    diagnosis: "Bronquitis aguda",
    urgency_score: 2.5,
    recommendation: "Reposo, hidratación. Antibióticos solo si hay señales bacterianas.",
    characteristics: %w[tos_productiva],
    additional_symptoms: %w[fiebre],
    risk_factors: [],
    embedding_text: "Tos productiva de inicio reciente con esputo claro o amarillento y fiebre leve"
  },
  {
    symptom_group: "respiratorio",
    diagnosis: "Resfriado común",
    urgency_score: 1.0,
    recommendation: "Reposo, hidratación, paracetamol para fiebre. Resolución espontánea.",
    characteristics: %w[congestion_nasal],
    additional_symptoms: %w[fiebre estornudos],
    risk_factors: [],
    embedding_text: "Congestión nasal, estornudos, fiebre leve y malestar general de inicio gradual"
  },
  {
    symptom_group: "respiratorio",
    diagnosis: "Gripe (Influenza)",
    urgency_score: 3.0,
    recommendation: "Reposo, hidratación, antifebril. Oseltamivir si <48h del inicio.",
    characteristics: %w[fiebre_alta mialgia],
    additional_symptoms: %w[fiebre_alta nauseas cansancio],
    risk_factors: %w[embarazo inmunosupresion edad_avanzada],
    embedding_text: "Fiebre alta de inicio súbito con dolores musculares intensos, cefalea y malestar severo"
  },
  {
    symptom_group: "respiratorio",
    diagnosis: "Derrame pleural",
    urgency_score: 6.5,
    recommendation: "Evaluación hospitalaria. Toracocentesis diagnóstica posible.",
    characteristics: %w[dificultad_respirar sordo_lateral],
    additional_symptoms: %w[tos],
    risk_factors: %w[cancer insuficiencia_cardiaca cirrosis],
    embedding_text: "Dificultad respiratoria progresiva con matidez en base pulmonar"
  },
  {
    symptom_group: "respiratorio",
    diagnosis: "Laringitis obstructiva (croup)",
    urgency_score: 6.0,
    recommendation: "Corticoides. Si hay estridor en reposo, urgencia hospitalaria.",
    characteristics: %w[tos_perruna estridor],
    additional_symptoms: %w[fiebre dificultad_respirar],
    risk_factors: %w[edad_pediatrica],
    embedding_text: "Tos perruna con estridor inspiratorio y dificultad respiratoria en niño pequeño"
  },
  {
    symptom_group: "respiratorio",
    diagnosis: "Faringitis estreptocócica",
    urgency_score: 2.5,
    recommendation: "Test rápido de streptococo. Amoxicilina si es positivo.",
    characteristics: %w[odinofagia],
    additional_symptoms: %w[fiebre],
    risk_factors: %w[contacto_caso],
    embedding_text: "Dolor de garganta intenso con fiebre y ganglios cervicales inflamados"
  },
  {
    symptom_group: "respiratorio",
    diagnosis: "Sinusitis aguda",
    urgency_score: 2.0,
    recommendation: "Lavados nasales, descongestionante. Antibiótico si persiste >10 días.",
    characteristics: %w[dolor_facial presion_sinusal],
    additional_symptoms: %w[congestion_nasal fiebre],
    risk_factors: [],
    embedding_text: "Presión facial y congestión nasal con secreción purulenta y cefalea"
  },
  {
    symptom_group: "respiratorio",
    diagnosis: "Epiglotitis aguda",
    urgency_score: 9.0,
    recommendation: "EMERGENCIA. No examinar garganta. SAMU 131. UCI potencial.",
    characteristics: %w[odinofagia estridor babeo],
    additional_symptoms: %w[fiebre_alta dificultad_respirar],
    risk_factors: %w[no_vacunado],
    embedding_text: "Dolor de garganta severo con babeo, estridor y posición en trípode en adulto o niño"
  },
  {
    symptom_group: "respiratorio",
    diagnosis: "Tuberculosis pulmonar",
    urgency_score: 5.5,
    recommendation: "Derivar a programa de tuberculosis. Aislamiento respiratorio.",
    characteristics: %w[tos_hemoptoica],
    additional_symptoms: %w[fiebre sudor_nocturno],
    risk_factors: %w[contacto_tb inmunosupresion pobreza],
    embedding_text: "Tos con sangre por más de 2 semanas con sudores nocturnos y baja de peso"
  },
  {
    symptom_group: "respiratorio",
    diagnosis: "Bronquiolitis",
    urgency_score: 6.0,
    recommendation: "Hidratación, aspiración de secreciones. Hospitalizar si O2 <94%.",
    characteristics: %w[sibilancias tos],
    additional_symptoms: %w[fiebre dificultad_respirar],
    risk_factors: %w[lactante],
    embedding_text: "Sibilancias y dificultad respiratoria en lactante con infección viral"
  },

  # === ABDOMINAL / GASTROINTESTINAL (15 casos) ===
  {
    symptom_group: "gastrointestinal",
    diagnosis: "Apendicitis aguda",
    urgency_score: 8.5,
    recommendation: "Urgencia quirúrgica. No comer ni beber. SAMU o urgencia hospital.",
    characteristics: %w[dolor_abdomen_derecho migración],
    additional_symptoms: %w[nauseas vomito fiebre],
    risk_factors: [],
    embedding_text: "Dolor periumbilical que migra a fosa ilíaca derecha con náuseas y fiebre"
  },
  {
    symptom_group: "gastrointestinal",
    diagnosis: "Peritonitis",
    urgency_score: 9.5,
    recommendation: "EMERGENCIA QUIRÚRGICA. SAMU 131. Abdomen en tabla.",
    characteristics: %w[dolor_abdominal rigidez],
    additional_symptoms: %w[fiebre_alta vomito confusion],
    risk_factors: %w[cirugia_previa ulcera],
    embedding_text: "Abdomen rígido en tabla con dolor a la palpación, fiebre y vómitos"
  },
  {
    symptom_group: "gastrointestinal",
    diagnosis: "Pancreatitis aguda",
    urgency_score: 8.0,
    recommendation: "Hospitalización urgente. Ayuno absoluto. Hidratación IV.",
    characteristics: %w[dolor_epigastrico irradiado_espalda],
    additional_symptoms: %w[nauseas vomito sudor_frio],
    risk_factors: %w[litiasis_biliar alcohol],
    embedding_text: "Dolor epigástrico intenso irradiado en barra a la espalda con náuseas y vómitos intensos"
  },
  {
    symptom_group: "gastrointestinal",
    diagnosis: "Úlcera péptica perforada",
    urgency_score: 9.5,
    recommendation: "EMERGENCIA QUIRÚRGICA. SAMU 131.",
    characteristics: %w[dolor_abdominal_brusco],
    additional_symptoms: %w[sudor_frio vomito_sangre],
    risk_factors: %w[aines anticoagulantes ulcera_conocida],
    embedding_text: "Dolor abdominal brusco intenso con abdomen rígido e historia de úlcera o AINE"
  },
  {
    symptom_group: "gastrointestinal",
    diagnosis: "Gastroenteritis aguda",
    urgency_score: 2.5,
    recommendation: "Hidratación oral. Dieta blanda. Suero oral si hay diarrea.",
    characteristics: %w[diarrea vomito],
    additional_symptoms: %w[nauseas fiebre],
    risk_factors: [],
    embedding_text: "Diarrea y vómitos de inicio agudo con fiebre leve y malestar abdominal"
  },
  {
    symptom_group: "gastrointestinal",
    diagnosis: "Colecistitis aguda",
    urgency_score: 7.5,
    recommendation: "Urgencia hospitalaria. Ayuno. Posible cirugía.",
    characteristics: %w[dolor_hipocondrio_derecho],
    additional_symptoms: %w[fiebre nauseas vomito],
    risk_factors: %w[litiasis_biliar obesidad mujer],
    embedding_text: "Dolor en hipocondrio derecho con náuseas, vómitos y fiebre, peor con alimentos grasos"
  },
  {
    symptom_group: "gastrointestinal",
    diagnosis: "Cólico renal",
    urgency_score: 6.5,
    recommendation: "Analgesia potente. Hidratación. Ecografía renal urgente.",
    characteristics: %w[dolor_lumbar_cólico],
    additional_symptoms: %w[hematuria nauseas vomito],
    risk_factors: %w[litiasis_renal],
    embedding_text: "Dolor lumbar tipo cólico que irradia a la ingle con hematuria y náuseas intensas"
  },
  {
    symptom_group: "gastrointestinal",
    diagnosis: "Hernia inguinal incarcerada",
    urgency_score: 8.5,
    recommendation: "URGENCIA QUIRÚRGICA. No intentar reducir manualmente.",
    characteristics: %w[masa_inguinal_dolorosa],
    additional_symptoms: %w[nauseas vomito distension_abdominal],
    risk_factors: %w[hernia_conocida],
    embedding_text: "Masa inguinal dolorosa no reducible con distensión abdominal y náuseas"
  },
  {
    symptom_group: "gastrointestinal",
    diagnosis: "Hemorragia digestiva alta",
    urgency_score: 8.5,
    recommendation: "URGENCIA HOSPITALARIA. Vómito con sangre. Ayuno. SAMU.",
    characteristics: %w[hematemesis],
    additional_symptoms: %w[vomito_sangre mareo sudor_frio],
    risk_factors: %w[aines alcohol ulcera],
    embedding_text: "Vómito con sangre roja o posos de café con mareo y taquicardia"
  },
  {
    symptom_group: "gastrointestinal",
    diagnosis: "Enfermedad de Crohn en brote",
    urgency_score: 5.5,
    recommendation: "Consulta gastroenterológica urgente. Corticoides sistémicos.",
    characteristics: %w[dolor_abdominal diarrea_crónica],
    additional_symptoms: %w[fiebre cansancio],
    risk_factors: %w[crohn_diagnosticado],
    embedding_text: "Dolor abdominal crónico con diarrea y fiebre en paciente con Crohn"
  },
  {
    symptom_group: "gastrointestinal",
    diagnosis: "Hepatitis aguda",
    urgency_score: 6.0,
    recommendation: "Evaluación hepatológica urgente. Reposo. Sin alcohol ni hepatotóxicos.",
    characteristics: %w[ictericia dolor_hipocondrio_derecho],
    additional_symptoms: %w[fiebre nauseas orina_oscura],
    risk_factors: %w[hepatitis_viral alcohol medicamentos],
    embedding_text: "Ictericia con dolor en hipocondrio derecho, fiebre, náuseas y orina oscura"
  },
  {
    symptom_group: "gastrointestinal",
    diagnosis: "Estreñimiento severo / obstrucción intestinal",
    urgency_score: 6.5,
    recommendation: "Consulta urgente. Rx abdomen. Posible enema o cirugía.",
    characteristics: %w[distension_abdominal],
    additional_symptoms: %w[vomito nauseas],
    risk_factors: %w[cirugia_previa adhesiones],
    embedding_text: "Distensión abdominal con vómitos y ausencia de flatos o deposición"
  },
  {
    symptom_group: "gastrointestinal",
    diagnosis: "Reflujo gastroesofágico",
    urgency_score: 1.5,
    recommendation: "Dieta, antiácidos, cabecera elevada. Control digestivo si persiste.",
    characteristics: %w[pirosis regurgitación],
    additional_symptoms: [],
    risk_factors: %w[obesidad tabaquismo],
    embedding_text: "Ardor retroesternal con regurgitación ácida, peor al acostarse"
  },
  {
    symptom_group: "gastrointestinal",
    diagnosis: "Diverticulitis aguda",
    urgency_score: 7.0,
    recommendation: "Hospitalización. Antibióticos IV. Dieta líquida.",
    characteristics: %w[dolor_fosa_iliaca_izquierda],
    additional_symptoms: %w[fiebre nauseas],
    risk_factors: %w[diverticulosis edad_avanzada],
    embedding_text: "Dolor en fosa ilíaca izquierda con fiebre en paciente mayor"
  },
  {
    symptom_group: "gastrointestinal",
    diagnosis: "Sepsis abdominal",
    urgency_score: 9.0,
    recommendation: "EMERGENCIA. SAMU 131. Antibióticos urgentes e hidratación masiva.",
    characteristics: %w[dolor_abdominal fiebre confusion],
    additional_symptoms: %w[fiebre_alta confusion sudor_frio],
    risk_factors: %w[cirugia_reciente inmunosupresion],
    embedding_text: "Fiebre alta con confusión, dolor abdominal y signos de sepsis"
  },

  # === TRAUMA / ORTOPEDIA (10 casos) ===
  {
    symptom_group: "trauma",
    diagnosis: "Fractura de cadera",
    urgency_score: 7.5,
    recommendation: "Urgencia hospitalaria. No movilizar. Analgesia. Rx urgente.",
    characteristics: %w[dolor_cadera impotencia_funcional],
    additional_symptoms: [],
    risk_factors: %w[edad_avanzada osteoporosis caida],
    embedding_text: "Dolor intenso en cadera tras caída en anciano, pierna rotada y acortada"
  },
  {
    symptom_group: "trauma",
    diagnosis: "Traumatismo craneoencefálico leve",
    urgency_score: 6.0,
    recommendation: "Observación 24h. TC si pérdida de conciencia, amnesia o vómitos.",
    characteristics: %w[cefalea mareo],
    additional_symptoms: %w[nauseas vomito confusion],
    risk_factors: %w[trauma_craneal],
    embedding_text: "Cefalea y mareo tras golpe en la cabeza, con posible pérdida de conciencia breve"
  },
  {
    symptom_group: "trauma",
    diagnosis: "Traumatismo craneoencefálico grave",
    urgency_score: 9.5,
    recommendation: "EMERGENCIA. SAMU 131. Inmovilización cervical.",
    characteristics: %w[perdida_conciencia prolongada],
    additional_symptoms: %w[confusion vomito convulsiones],
    risk_factors: %w[trauma_craneal_severo],
    embedding_text: "Pérdida de conciencia prolongada tras traumatismo craneal severo"
  },
  {
    symptom_group: "trauma",
    diagnosis: "Esguince de tobillo grado I-II",
    urgency_score: 1.5,
    recommendation: "RICE: Reposo, Hielo, Compresión, Elevación. Antiinflamatorio.",
    characteristics: %w[dolor_tobillo hinchazón],
    additional_symptoms: [],
    risk_factors: [],
    embedding_text: "Dolor e hinchazón en tobillo tras torcedura, sin deformidad ni incapacidad total"
  },
  {
    symptom_group: "trauma",
    diagnosis: "Fractura de muñeca",
    urgency_score: 5.0,
    recommendation: "Rx urgente. Inmovilización provisional. Reducción si desplazada.",
    characteristics: %w[dolor_muneca deformidad],
    additional_symptoms: [],
    risk_factors: %w[caida],
    embedding_text: "Dolor intenso en muñeca con deformidad tras caída sobre mano extendida"
  },
  {
    symptom_group: "trauma",
    diagnosis: "Contusión muscular",
    urgency_score: 1.0,
    recommendation: "Hielo, reposo, antiinflamatorio tópico. Retorno progresivo.",
    characteristics: %w[dolor_muscular hematoma],
    additional_symptoms: [],
    risk_factors: [],
    embedding_text: "Dolor muscular con hematoma tras golpe directo"
  },
  {
    symptom_group: "trauma",
    diagnosis: "Politraumatismo",
    urgency_score: 9.8,
    recommendation: "EMERGENCIA. SAMU 131. No mover al paciente.",
    characteristics: %w[multiples_lesiones],
    additional_symptoms: %w[perdida_conciencia sangrado_severo],
    risk_factors: %w[accidente_transito caida_altura],
    embedding_text: "Múltiples lesiones traumáticas tras accidente de tránsito o caída de altura"
  },
  {
    symptom_group: "trauma",
    diagnosis: "Quemadura leve (1er grado)",
    urgency_score: 1.5,
    recommendation: "Agua fría 20 min. No hielo. No reventar ampollas.",
    characteristics: %w[eritema dolor_quemante],
    additional_symptoms: [],
    risk_factors: [],
    embedding_text: "Quemadura superficial con eritema y dolor en área pequeña sin ampollas"
  },
  {
    symptom_group: "trauma",
    diagnosis: "Quemadura grave (2do/3er grado extensa)",
    urgency_score: 9.0,
    recommendation: "EMERGENCIA. SAMU 131. Cubrir con paño limpio húmedo.",
    characteristics: %w[quemadura_extensa ampollas],
    additional_symptoms: %w[dificultad_respirar confusion],
    risk_factors: [],
    embedding_text: "Quemaduras extensas con ampollas o tejido necrótico en más del 10% del cuerpo"
  },
  {
    symptom_group: "trauma",
    diagnosis: "Lesión de columna vertebral",
    urgency_score: 9.5,
    recommendation: "NO MOVER. SAMU 131. Inmovilización en bloque.",
    characteristics: %w[dolor_columna paralisis],
    additional_symptoms: %w[parestesias],
    risk_factors: %w[trauma_cervical],
    embedding_text: "Dolor cervical o lumbar con parestesias o parálisis tras trauma"
  },

  # === PEDIÁTRICO (10 casos) ===
  {
    symptom_group: "pediatria",
    diagnosis: "Meningitis bacteriana pediátrica",
    urgency_score: 9.5,
    recommendation: "EMERGENCIA. SAMU 131. Antibióticos urgentes.",
    characteristics: %w[fiebre_alta rigidez_nuca cefalea],
    additional_symptoms: %w[vomito fotofobia petequias],
    risk_factors: %w[no_vacunado],
    embedding_text: "Fiebre alta con rigidez de nuca, vómitos y petequias en niño"
  },
  {
    symptom_group: "pediatria",
    diagnosis: "Convulsión febril simple",
    urgency_score: 6.5,
    recommendation: "Bajar fiebre. Si dura >5 min, SAMU. Primera vez: evaluación médica.",
    characteristics: %w[convulsiones fiebre],
    additional_symptoms: %w[fiebre_alta],
    risk_factors: %w[historia_convulsion_febril],
    embedding_text: "Convulsión breve en niño 6m-6 años con fiebre alta"
  },
  {
    symptom_group: "pediatria",
    diagnosis: "Deshidratación severa",
    urgency_score: 8.0,
    recommendation: "Hospitalización urgente. SRO o rehidratación IV.",
    characteristics: %w[ojos_hundidos sin_lagrimas],
    additional_symptoms: %w[vomito diarrea fiebre],
    risk_factors: %w[lactante gastroenteritis],
    embedding_text: "Niño con ojos hundidos, boca seca, sin lágrimas y letargo tras diarrea y vómitos"
  },
  {
    symptom_group: "pediatria",
    diagnosis: "Intoxicación accidental",
    urgency_score: 8.5,
    recommendation: "SAMU 131 o centro toxicológico. No inducir vómito.",
    characteristics: %w[ingestion_tóxico],
    additional_symptoms: %w[vomito confusion],
    risk_factors: %w[edad_2_5_años],
    embedding_text: "Niño que ingirió medicamento, producto de limpieza u otro tóxico"
  },
  {
    symptom_group: "pediatria",
    diagnosis: "Cuerpo extraño en vía aérea",
    urgency_score: 9.5,
    recommendation: "EMERGENCIA. Maniobra de Heimlich. SAMU 131.",
    characteristics: %w[asfixia dificultad_respirar brusca],
    additional_symptoms: [],
    risk_factors: %w[lactante_preescolar],
    embedding_text: "Dificultad respiratoria súbita con cianosis en niño que estaba comiendo o jugando"
  },
  {
    symptom_group: "pediatria",
    diagnosis: "Otitis media aguda",
    urgency_score: 3.0,
    recommendation: "Analgésico. Antibiótico si <2 años o bilateral. Control 48-72h.",
    characteristics: %w[otalgia fiebre],
    additional_symptoms: %w[fiebre irritabilidad],
    risk_factors: %w[infeccion_viral previa],
    embedding_text: "Dolor de oído con fiebre en niño, especialmente de noche"
  },
  {
    symptom_group: "pediatria",
    diagnosis: "Asma pediátrica en crisis",
    urgency_score: 7.5,
    recommendation: "Broncodilatador inmediato. Si no mejora, urgencia hospitalaria.",
    characteristics: %w[sibilancias dificultad_respirar],
    additional_symptoms: %w[dificultad_respirar],
    risk_factors: %w[asma alergia],
    embedding_text: "Sibilancias y dificultad respiratoria en niño asmático"
  },
  {
    symptom_group: "pediatria",
    diagnosis: "Abdomen agudo pediátrico (invaginación intestinal)",
    urgency_score: 8.5,
    recommendation: "URGENCIA QUIRÚRGICA. Llanto periódico en lactante.",
    characteristics: %w[dolor_abdominal_cólico intermitente],
    additional_symptoms: %w[vomito heces_sangre],
    risk_factors: %w[lactante_6_18_meses],
    embedding_text: "Lactante con llanto paroxístico, vómitos y deposición con sangre en jalea"
  },
  {
    symptom_group: "pediatria",
    diagnosis: "Fiebre sin foco en lactante",
    urgency_score: 6.5,
    recommendation: "Evaluación médica urgente en <3 meses. Descartar bacteriemia.",
    characteristics: %w[fiebre_alta sin_foco_aparente],
    additional_symptoms: %w[irritabilidad],
    risk_factors: %w[edad_menor_3_meses],
    embedding_text: "Fiebre alta en lactante menor de 3 meses sin causa aparente"
  },
  {
    symptom_group: "pediatria",
    diagnosis: "Exantema súbito (roséola)",
    urgency_score: 1.5,
    recommendation: "Benigno y autolimitado. Antipirético. Observación.",
    characteristics: %w[fiebre_alta_brusca exantema_al_bajar_fiebre],
    additional_symptoms: [],
    risk_factors: %w[edad_6_24_meses],
    embedding_text: "Fiebre alta de 3-5 días que al ceder deja exantema rosado en tronco en niño pequeño"
  },

  # === SALUD MENTAL (10 casos) ===
  {
    symptom_group: "salud_mental",
    diagnosis: "Crisis de pánico",
    urgency_score: 4.5,
    recommendation: "Respiración controlada. Técnicas de grounding. Consulta psicológica.",
    characteristics: %w[palpitaciones dificultad_respirar miedo_muerte],
    additional_symptoms: %w[sudor_frio mareo nauseas],
    risk_factors: %w[trastorno_panico ansiedad],
    embedding_text: "Palpitaciones con dificultad respiratoria, miedo intenso y sensación de muerte inminente"
  },
  {
    symptom_group: "salud_mental",
    diagnosis: "Ideación suicida activa",
    urgency_score: 9.0,
    recommendation: "URGENCIA PSIQUIÁTRICA. No dejar solo. Fono salud responde 600 360 7777.",
    characteristics: %w[ideacion_suicida plan],
    additional_symptoms: [],
    risk_factors: %w[depresion intento_previo],
    embedding_text: "Persona con pensamientos de quitarse la vida con plan elaborado"
  },
  {
    symptom_group: "salud_mental",
    diagnosis: "Episodio depresivo mayor",
    urgency_score: 4.0,
    recommendation: "Evaluación psiquiátrica esta semana. Red de apoyo.",
    characteristics: %w[tristeza_profunda anhedonia],
    additional_symptoms: %w[insomnio fatiga],
    risk_factors: %w[historia_depresion],
    embedding_text: "Tristeza persistente más de 2 semanas con anhedonia, insomnio y fatiga"
  },
  {
    symptom_group: "salud_mental",
    diagnosis: "Psicosis aguda",
    urgency_score: 8.0,
    recommendation: "Urgencia psiquiátrica. Antipsicótico urgente. Ambiente seguro.",
    characteristics: %w[alucinaciones delirio],
    additional_symptoms: %w[agitacion confusion],
    risk_factors: %w[esquizofrenia suspensión_medicacion],
    embedding_text: "Alucinaciones y delirios en paciente con esquizofrenia conocida"
  },
  {
    symptom_group: "salud_mental",
    diagnosis: "Trastorno bipolar maníaco",
    urgency_score: 6.5,
    recommendation: "Evaluación psiquiátrica urgente. Litio o antipsicótico.",
    characteristics: %w[euforia insomnio impulsividad],
    additional_symptoms: [],
    risk_factors: %w[trastorno_bipolar],
    embedding_text: "Euforia exagerada sin dormir por días, gastos excesivos e impulsividad"
  },
  {
    symptom_group: "salud_mental",
    diagnosis: "Trastorno de ansiedad generalizada",
    urgency_score: 2.5,
    recommendation: "Psicoterapia cognitivo-conductual. Posible farmacoterapia.",
    characteristics: %w[ansiedad_crónica preocupación_excesiva],
    additional_symptoms: %w[insomnio fatiga],
    risk_factors: [],
    embedding_text: "Preocupación excesiva y difícil de controlar sobre múltiples temas por más de 6 meses"
  },
  {
    symptom_group: "salud_mental",
    diagnosis: "PTSD (Trastorno por estrés postraumático)",
    urgency_score: 3.5,
    recommendation: "Derivación a salud mental. Terapia EMDR o TF-CBT.",
    characteristics: %w[flashbacks pesadillas],
    additional_symptoms: %w[insomnio irritabilidad],
    risk_factors: %w[trauma_severo],
    embedding_text: "Flashbacks y pesadillas recurrentes tras trauma, con hipervigilancia"
  },
  {
    symptom_group: "salud_mental",
    diagnosis: "Intoxicación por alcohol aguda",
    urgency_score: 5.5,
    recommendation: "Posición lateral de seguridad. Si pérdida de conciencia, SAMU.",
    characteristics: %w[confusion desorientación],
    additional_symptoms: %w[nauseas vomito mareo],
    risk_factors: [],
    embedding_text: "Confusión severa con incoordinación y vómitos tras ingesta etílica"
  },
  {
    symptom_group: "salud_mental",
    diagnosis: "Síndrome de abstinencia alcohólica",
    urgency_score: 7.5,
    recommendation: "Hospitalización. Benzodiazepinas. Tiamina IV.",
    characteristics: %w[temblor sudoración confusion],
    additional_symptoms: %w[convulsiones sudor_frio],
    risk_factors: %w[alcoholismo_crónico],
    embedding_text: "Temblor, sudoración y confusión en alcohólico que dejó de beber bruscamente"
  },
  {
    symptom_group: "salud_mental",
    diagnosis: "Sobredosis de medicamentos",
    urgency_score: 9.0,
    recommendation: "EMERGENCIA. SAMU 131. Identificar medicamento ingerido.",
    characteristics: %w[confusion somnolencia],
    additional_symptoms: %w[vomito confusion],
    risk_factors: %w[depresion medicacion_psiquiatrica],
    embedding_text: "Somnolencia extrema con confusión tras ingesta de medicamentos en exceso"
  },

  # === ENDOCRINO / METABÓLICO (5 casos) ===
  {
    symptom_group: "endocrino",
    diagnosis: "Hipoglucemia severa",
    urgency_score: 8.5,
    recommendation: "Glucosa oral si consciente. Glucagón IM si no. SAMU si no responde.",
    characteristics: %w[sudor_frio temblor confusion],
    additional_symptoms: %w[mareo palpitaciones],
    risk_factors: %w[diabetes insulina],
    embedding_text: "Sudoración fría, temblor y confusión en diabético insulinodependiente"
  },
  {
    symptom_group: "endocrino",
    diagnosis: "Crisis hiperglucémica (CAD)",
    urgency_score: 8.8,
    recommendation: "URGENCIA HOSPITALARIA. Insulina IV, hidratación, electrolitos.",
    characteristics: %w[poliuria polidipsia confusión],
    additional_symptoms: %w[vomito dolor_abdominal],
    risk_factors: %w[diabetes_tipo1 omisión_insulina],
    embedding_text: "Sed extrema, orina frecuente, vómitos y confusión en diabético tipo 1"
  },
  {
    symptom_group: "endocrino",
    diagnosis: "Crisis tirotóxica",
    urgency_score: 9.0,
    recommendation: "EMERGENCIA. UCI. Antitiroideos, betabloqueantes, corticoides.",
    characteristics: %w[fiebre_alta taquicardia agitacion],
    additional_symptoms: %w[confusion sudor_crónico],
    risk_factors: %w[hipertiroidismo],
    embedding_text: "Fiebre muy alta con taquicardia extrema y agitación en paciente con hipertiroidismo"
  },
  {
    symptom_group: "endocrino",
    diagnosis: "Hipotiroidismo severo (coma mixedematoso)",
    urgency_score: 8.5,
    recommendation: "EMERGENCIA. UCI. Levotiroxina IV.",
    characteristics: %w[hipotermia bradicardia confusion],
    additional_symptoms: %w[confusion],
    risk_factors: %w[hipotiroidismo_no_tratado],
    embedding_text: "Hipotermia, bradicardia y confusión en paciente hipotiroideo que no toma medicación"
  },
  {
    symptom_group: "endocrino",
    diagnosis: "Crisis suprarrenal (Addison)",
    urgency_score: 9.0,
    recommendation: "EMERGENCIA. Hidrocortisona IV. SAMU 131.",
    characteristics: %w[hipotension confusion debilidad],
    additional_symptoms: %w[vomito diarrea],
    risk_factors: %w[addison corticoides_suspendidos],
    embedding_text: "Hipotensión severa con vómitos y confusión en paciente con Addison o corticoides suspendidos"
  },

  # === ORL / OFTALMOLOGÍA (5 casos) ===
  {
    symptom_group: "orl",
    diagnosis: "Glaucoma agudo",
    urgency_score: 8.5,
    recommendation: "URGENCIA OFTALMOLÓGICA. Riesgo de ceguera en horas.",
    characteristics: %w[dolor_ocular vision_borrosa],
    additional_symptoms: %w[nauseas vomito cefalea],
    risk_factors: %w[edad_avanzada hipermetropia],
    embedding_text: "Dolor ocular severo con visión borrosa, halos, náuseas y ojo rojo"
  },
  {
    symptom_group: "orl",
    diagnosis: "Desprendimiento de retina",
    urgency_score: 7.5,
    recommendation: "URGENCIA OFTALMOLÓGICA. No demora. Cirugía urgente.",
    characteristics: %w[moscas_volantes destellos curtain_sign],
    additional_symptoms: [],
    risk_factors: %w[miopia_alta trauma_ocular],
    embedding_text: "Aparición súbita de moscas volantes y destellos con sombra en campo visual"
  },
  {
    symptom_group: "orl",
    diagnosis: "Conjuntivitis bacteriana",
    urgency_score: 1.5,
    recommendation: "Colirio antibiótico. Higiene ocular. Evitar compartir toallas.",
    characteristics: %w[ojo_rojo secrecion_purulenta],
    additional_symptoms: [],
    risk_factors: [],
    embedding_text: "Ojo rojo con secreción purulenta y párpado pegado al despertar"
  },
  {
    symptom_group: "orl",
    diagnosis: "Otitis externa maligna",
    urgency_score: 7.5,
    recommendation: "Hospitalización. Antibióticos IV. Principalmente en diabéticos.",
    characteristics: %w[otalgia severa otorrea],
    additional_symptoms: %w[fiebre],
    risk_factors: %w[diabetes],
    embedding_text: "Dolor de oído severo con secreción purulenta y granuloma en canal auditivo en diabético"
  },
  {
    symptom_group: "orl",
    diagnosis: "Epistaxis severa",
    urgency_score: 6.0,
    recommendation: "Compresión nasal 10 min. Si no cede, urgencia ORL.",
    characteristics: %w[sangrado_nasal],
    additional_symptoms: [],
    risk_factors: %w[hipertension anticoagulantes],
    embedding_text: "Sangrado nasal abundante que no cede con compresión en paciente hipertenso o anticoagulado"
  },

  # === PIEL / DERMATOLOGÍA (5 casos) ===
  {
    symptom_group: "dermatologia",
    diagnosis: "Celulitis grave",
    urgency_score: 7.0,
    recommendation: "Hospitalización. Antibióticos IV. Delimitar extensión.",
    characteristics: %w[eritema calor dolor_piel],
    additional_symptoms: %w[fiebre_alta],
    risk_factors: %w[diabetes inmunosupresion],
    embedding_text: "Eritema caliente y doloroso que se expande rápidamente con fiebre alta"
  },
  {
    symptom_group: "dermatologia",
    diagnosis: "Fascitis necrotizante",
    urgency_score: 9.8,
    recommendation: "EMERGENCIA QUIRÚRGICA. Desbridamiento urgente. SAMU 131.",
    characteristics: %w[dolor_piel_severo crepitación],
    additional_symptoms: %w[fiebre_alta confusion],
    risk_factors: %w[diabetes inmunosupresion herida],
    embedding_text: "Dolor cutáneo desproporcionado con crepitación y fiebre alta tras herida"
  },
  {
    symptom_group: "dermatologia",
    diagnosis: "Herpes zóster",
    urgency_score: 3.5,
    recommendation: "Aciclovir oral en las primeras 72h. Analgesia.",
    characteristics: %w[vesiculas_dolorosas dermatomal],
    additional_symptoms: %w[dolor_quemante],
    risk_factors: %w[inmunosupresion edad_avanzada],
    embedding_text: "Vesículas dolorosas en banda unilateral siguiendo un dermatoma"
  },
  {
    symptom_group: "dermatologia",
    diagnosis: "Síndrome de Stevens-Johnson",
    urgency_score: 9.5,
    recommendation: "EMERGENCIA. Hospitalización UCI. Suspender medicamento causal.",
    characteristics: %w[ampollas_mucosas exantema_confluente],
    additional_symptoms: %w[fiebre],
    risk_factors: %w[medicamento_nuevo],
    embedding_text: "Ampollas en mucosas y exantema cutáneo extenso tras inicio de nuevo medicamento"
  },
  {
    symptom_group: "dermatologia",
    diagnosis: "Acné vulgar",
    urgency_score: 0.5,
    recommendation: "Gel de peróxido de benzoilo. Evitar manipulación. Dermatólogo si severo.",
    characteristics: %w[comedones papulas],
    additional_symptoms: [],
    risk_factors: [],
    embedding_text: "Comedones, pápulas y pústulas en cara y espalda en adolescente"
  },

  # === UROLOGÍA (5 casos) ===
  {
    symptom_group: "urologia",
    diagnosis: "Infección urinaria baja (cistitis)",
    urgency_score: 2.5,
    recommendation: "Antibiótico oral 3-7 días. Hidratación abundante.",
    characteristics: %w[disuria polaquiuria],
    additional_symptoms: [],
    risk_factors: %w[mujer],
    embedding_text: "Ardor al orinar con aumento de la frecuencia urinaria sin fiebre"
  },
  {
    symptom_group: "urologia",
    diagnosis: "Pielonefritis aguda",
    urgency_score: 6.5,
    recommendation: "Antibiótico. Si hay vómitos o fiebre alta, hospitalización.",
    characteristics: %w[dolor_lumbar fiebre],
    additional_symptoms: %w[fiebre_alta disuria nauseas],
    risk_factors: %w[mujer embarazo],
    embedding_text: "Dolor lumbar con fiebre alta, escalofríos y síntomas urinarios"
  },
  {
    symptom_group: "urologia",
    diagnosis: "Torsión testicular",
    urgency_score: 9.5,
    recommendation: "URGENCIA QUIRÚRGICA. Máximo 6h para salvar testículo. SAMU.",
    characteristics: %w[dolor_testicular_brusco],
    additional_symptoms: %w[nauseas vomito],
    risk_factors: %w[adolescente],
    embedding_text: "Dolor testicular súbito e intenso en adolescente con náuseas y vómitos"
  },
  {
    symptom_group: "urologia",
    diagnosis: "Retención urinaria aguda",
    urgency_score: 7.0,
    recommendation: "Sondaje vesical urgente. Evaluación urológica.",
    characteristics: %w[incapacidad_orinar globo_vesical],
    additional_symptoms: %w[dolor_suprapubico],
    risk_factors: %w[hiperplasia_prostatica],
    embedding_text: "Incapacidad total para orinar con globo vesical palpable y dolor suprapúbico"
  },
  {
    symptom_group: "urologia",
    diagnosis: "Hematuria macroscópica",
    urgency_score: 6.0,
    recommendation: "Evaluación urológica urgente. Ecografía y citología.",
    characteristics: %w[orina_roja sangre_orina],
    additional_symptoms: [],
    risk_factors: %w[tabaquismo edad_avanzada],
    embedding_text: "Orina con sangre visible sin dolor en paciente fumador mayor de 50 años"
  }
].freeze

puts "Limpiando datos anteriores..."
MedicalCaseEmbedding.delete_all
MedicalCase.delete_all

puts "Sembrando #{MEDICAL_CASES.count} casos médicos..."
embedded_count = 0
failed_embeddings = []

MEDICAL_CASES.each_with_index do |attrs, i|
  mc = MedicalCase.create!(attrs)

  begin
    vector = EmbeddingsService.embed(mc.embedding_text)
    mc.create_medical_case_embedding!(embedding: vector)
    embedded_count += 1
    print "." if ((i + 1) % 10).zero?
    $stdout.flush
  rescue EmbeddingsService::ServiceUnavailableError, EmbeddingsService::ServiceError => e
    failed_embeddings << { id: mc.id, diagnosis: mc.diagnosis, error: e.message }
  end
end

puts "\n\nCasos médicos creados: #{MedicalCase.count}"
puts "Embeddings generados: #{embedded_count}"

if failed_embeddings.any?
  puts "\nADVERTENCIA: #{failed_embeddings.count} embeddings fallaron (servicio no disponible):"
  failed_embeddings.each { |f| puts "  - #{f[:diagnosis]}: #{f[:error]}" }
  puts "\nPara generar embeddings después, ejecute:"
  puts "  rails runner 'MedicalCase.includes(:medical_case_embedding).where(medical_case_embeddings: { id: nil }).each { |mc| mc.create_medical_case_embedding!(embedding: EmbeddingsService.embed(mc.embedding_text)) }'"
end

if MedicalCaseEmbedding.count > 10
  puts "\nCreando índice IVFFLAT..."
  lists = [MedicalCaseEmbedding.count / 10, 1].max
  ActiveRecord::Base.connection.execute(<<~SQL)
    CREATE INDEX IF NOT EXISTS medical_case_embeddings_embedding_idx
    ON medical_case_embeddings
    USING ivfflat (embedding vector_cosine_ops)
    WITH (lists = #{lists});
  SQL
  puts "Índice IVFFLAT creado con lists=#{lists}."
else
  puts "\nNo se creó índice IVFFLAT (necesita >10 embeddings)."
end

puts "\nSeed completado."
