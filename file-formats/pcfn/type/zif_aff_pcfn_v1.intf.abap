INTERFACE zif_aff_pcfn_v1
  PUBLIC.

  TYPES ty_field_name     TYPE c LENGTH 28.
  TYPES ty_field_type     TYPE c LENGTH 20.
  TYPES ty_object_name_16 TYPE c LENGTH 16.

  TYPES:
    "! <p class="shorttext">Persistence Data</p>
    "! Defines persistence of predefined fields.
    BEGIN OF ty_gs_persistence,
      "! <p class="shorttext">Database Table</p>
      "! Primary Database Table
      "! $required
      "! $maxLength 16
      database_table        TYPE ty_object_name_16,

      "! <p class="shorttext">Persistence Include Name</p>
      "! Object to be included in database table
      "! $required
      persistence_include   TYPE zif_aff_types_v1=>ty_object_name_30,

      "! <p class="shorttext">Persistence Extension Name</p>
      "! Name of the extension to be generated
      persistence_extension TYPE zif_aff_types_v1=>ty_object_name_30,

      "! <p class="shorttext">Prefix for Fields</p>
      "! Each predefined field of a particular node should start with the same prefix
      "! $required
      field_prefix          TYPE ty_object_name_16,
    END OF ty_gs_persistence.

  TYPES:
    "! <p class="shorttext">Predefined Field</p>
    "! Predefined field
    BEGIN OF ty_gs_predefined_field,
      "! <p class="shorttext">Field Name</p>
      "! Field Name in Camel Case
      "! $required
      name   TYPE ty_field_name,

      "! <p class="shorttext">Field Type</p>
      "! Technical field type
      "! $required
      "! $values {@link zif_aff_pcfn_v1.data:co_field_type}
      type   TYPE ty_field_type,

      "! <p class="shorttext">Field Length</p>
      "! Length of technical field. Must be provided for fields of type character, shortString and numericalText
      "! $minimum 0
      "! $maximum 1333
      length TYPE i,
    END OF ty_gs_predefined_field.
  TYPES ty_gt_predefined_fields TYPE SORTED TABLE OF ty_gs_predefined_field
        WITH UNIQUE KEY name.

  TYPES:
    "! <p class="shorttext">Related View Entity</p>
    "! Related view entity
    BEGIN OF ty_gs_related_view_entity,
      "! <p class="shorttext">Related View Name</p>
      "! Related View Name
      "! $required
      view_entity       TYPE zif_aff_types_v1=>ty_object_name_30,

      "! <p class="shorttext">Base Object Alias</p>
      "! Base Object Alias. Alias of the underlying data source.
      base_object_alias TYPE zif_aff_types_v1=>ty_object_name_30,

      "! <p class="shorttext">View Extension Name</p>
      "! Name of the view extension to be generated
      view_extension    TYPE zif_aff_types_v1=>ty_object_name_30,
    END OF ty_gs_related_view_entity.
  TYPES ty_gt_related_view_entities TYPE STANDARD TABLE OF ty_gs_related_view_entity
        WITH KEY view_entity.

  TYPES:
    "! <p class="shorttext">Service Consumption Model Entity Set</p>
    "! Service Consumption Model Entity Set
    BEGIN OF ty_gs_srvc_consmptn_model,
      "! <p class="shorttext">Service Consumption Model Name</p>
      "! Service Consumption Model Name
      "! $required
      model_name      TYPE zif_aff_types_v1=>ty_object_name_30,

      "! <p class="shorttext">EDM Entity Set Name</p>
      "! Service Consumption Model EDM Entity Set Name
      "! $required
      entity_set_name TYPE zif_aff_types_v1=>ty_object_name_40,
    END OF ty_gs_srvc_consmptn_model.
  TYPES ty_gt_srvc_consmptn_models TYPE STANDARD TABLE OF ty_gs_srvc_consmptn_model
        WITH KEY model_name entity_set_name.

  TYPES:
    "! <p class="shorttext">Predefined Custom Fields</p>
    "! Predefined custom fields
    BEGIN OF ty_main,
      "! $required
      format_version             TYPE zif_aff_types_v1=>ty_format_version,

      "! <p class="shorttext">Header</p>
      "! Header
      "! $required
      header                     TYPE zif_aff_types_v1=>ty_header_60_cloud,

      "! <p class="shorttext">Persistence Data</p>
      "! Defines persistence of predefined fields
      "! $required
      persistence                TYPE ty_gs_persistence,

      "! <p class="shorttext">Predefined Fields</p>
      "! Defines the list of available fields which can be adopted by endusers.
      "! $required
      predefined_fields          TYPE ty_gt_predefined_fields,

      "! <p class="shorttext">Related View Entities</p>
      "! List of all CDS views to be extended by predefined fields
      "! $required
      related_view_entities      TYPE ty_gt_related_view_entities,

      "! <p class="shorttext">Service Consumption Model</p>
      "! List of Service Consumption Model Entity Sets using this view entity.
      service_consumption_models TYPE ty_gt_srvc_consmptn_models,
    END OF ty_main.

  CONSTANTS:
    BEGIN OF co_field_type,
      "! <p class="shorttext">Amount with Currency</p>
      "! Amount with currency
      amount_with_currency TYPE ty_field_type VALUE 'amountWithCurrency',
      "! <p class="shorttext">Quantity with Unit</p>
      "! Quantity with unit
      quantity_with_unit   TYPE ty_field_type VALUE 'quantityWithUnit',
      "! <p class="shorttext">Boolean</p>
      "! Boolean
      boolean              TYPE ty_field_type VALUE 'boolean',
      "! <p class="shorttext">Character</p>
      "! Character - Requires a given max. length. Fields can be adapted to Text, List, E-Mail, URL or Phone Fields
      character            TYPE ty_field_type VALUE 'character',
      "! <p class="shorttext">Short String</p>
      "! Short String
      short_string         TYPE ty_field_type VALUE 'shortString',
      "! <p class="shorttext">Number</p>
      "! Number
      number               TYPE ty_field_type VALUE 'number',
      "! <p class="shorttext">Date</p>
      "! Date
      date                 TYPE ty_field_type VALUE 'date',
      "! <p class="shorttext">Time</p>
      "! Time
      time                 TYPE ty_field_type VALUE 'time',
      "! <p class="shorttext">Timestamp</p>
      "! Timestamp
      timestamp            TYPE ty_field_type VALUE 'timestamp',
      "! <p class="shorttext">Numerical Text</p>
      "! Numerical Text
      numerical_text       TYPE ty_field_type VALUE 'numericalText',
    END OF co_field_type.
ENDINTERFACE.
