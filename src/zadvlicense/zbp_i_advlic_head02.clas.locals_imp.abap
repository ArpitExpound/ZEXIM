CLASS lhc__adv_head DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR _adv_head RESULT result.

    METHODS numberrange FOR DETERMINE ON SAVE
      IMPORTING keys FOR _adv_head~numberrange.

ENDCLASS.

CLASS lhc__adv_head IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD numberrange.
  ENDMETHOD.

ENDCLASS.

CLASS lhc__adv_item DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS gethsndesc FOR DETERMINE ON SAVE
      IMPORTING keys FOR _adv_item~gethsndesc.

ENDCLASS.

CLASS lhc__adv_item IMPLEMENTATION.

  METHOD gethsndesc.
  ENDMETHOD.

ENDCLASS.
