import 'plan_builder.dart';

/// Fase 7C · Catálogo de planes: ya no son listas fijas, son **peticiones** al
/// generador. Al abrir la app se generan con la biblioteca real; si cambia la
/// biblioteca (seed) o este catálogo, se regeneran los que nadie ha empezado.
///
/// Los tres primeros conservan los ids de los planes fijos de la Fase 3 para no
/// romper inscripciones ni enlaces.
class CatalogPlan {
  const CatalogPlan(this.id, this.request, {this.tag});
  final String id;
  final PlanRequest request;

  /// `popular` → etiqueta en la tarjeta.
  final String? tag;
}

/// Súbelo al cambiar el catálogo o el generador: regenera los planes no empezados.
const planCatalogVersion = 1;

const planCatalog = [
  CatalogPlan(
    'upper_lower_4',
    PlanRequest(goal: 'musculo', level: 'intermedio', daysPerWeek: 4),
    tag: 'popular',
  ),
  CatalogPlan('fullbody_3', PlanRequest()),
  CatalogPlan('cat_inicio_2', PlanRequest(daysPerWeek: 2)),
  CatalogPlan('cat_fuerza_3', PlanRequest(goal: 'fuerza', level: 'intermedio')),
  CatalogPlan('cat_fuerza_4', PlanRequest(goal: 'fuerza', level: 'avanzado', daysPerWeek: 4)),
  CatalogPlan(
    'cat_hipertrofia_5',
    PlanRequest(goal: 'musculo', level: 'intermedio', daysPerWeek: 5),
  ),
  CatalogPlan('ppl_6', PlanRequest(goal: 'musculo', level: 'avanzado', daysPerWeek: 6)),
  CatalogPlan('cat_grasa_3', PlanRequest(goal: 'grasa')),
  CatalogPlan('cat_mancuernas_3', PlanRequest(equipment: EquipmentProfiles.mancuernas)),
  CatalogPlan(
    'cat_mancuernas_4',
    PlanRequest(
      goal: 'musculo',
      level: 'intermedio',
      daysPerWeek: 4,
      equipment: EquipmentProfiles.mancuernas,
    ),
  ),
  CatalogPlan('cat_casa_3', PlanRequest(equipment: EquipmentProfiles.casa)),
  CatalogPlan(
    'cat_casa_4',
    PlanRequest(
      goal: 'musculo',
      level: 'intermedio',
      daysPerWeek: 4,
      equipment: EquipmentProfiles.casa,
    ),
  ),
];
