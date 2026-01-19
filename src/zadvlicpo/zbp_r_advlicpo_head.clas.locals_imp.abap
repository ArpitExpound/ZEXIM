CLASS lhc_zr_advlicpo_head DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zr_advlicpo_head RESULT result.

    METHODS numberrange FOR DETERMINE ON SAVE
      IMPORTING keys FOR zr_advlicpo_head~numberrange.
    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zr_advlicpo_head RESULT result.

    METHODS getdata FOR MODIFY
      IMPORTING keys FOR ACTION zr_advlicpo_head~getdata RESULT result.

    METHODS copy FOR MODIFY
      IMPORTING keys FOR ACTION zr_advlicpo_head~copy.

ENDCLASS.

CLASS lhc_zr_advlicpo_head IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD numberrange.
  ENDMETHOD.

  METHOD get_instance_features.
  ENDMETHOD.

  METHOD GetData.
  ENDMETHOD.

  METHOD copy.
  ENDMETHOD.

ENDCLASS.
