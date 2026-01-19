CLASS lhc__adv_item DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS AdvNo FOR VALIDATE ON SAVE
      IMPORTING keys FOR _ADV_ITEM~AdvNo.

ENDCLASS.

CLASS lhc__adv_item IMPLEMENTATION.

  METHOD AdvNo.
   READ ENTITIES OF zr_advlicpo_head IN LOCAL MODE
        ENTITY _ADV_ITEM FIELDS ( AdvNo )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_onsave_AdvNo).

    CHECK lt_onsave_AdvNo IS NOT INITIAL.

    LOOP AT lt_onsave_AdvNo ASSIGNING FIELD-SYMBOL(<FS_ADVNO>).

    SELECT SINGLE * FROM ztt_advlic_head1 """"""""""""""""""""'changes by tm on 18/04/2025 form advance new table
    WHERE adv_no = @<FS_ADVNO>-AdvNo
    INTO @DATA(ls_advno).
     if sy-subrc ne 0.
       APPEND VALUE #(
                        %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                      text = 'Advance license is not valid' )
                       ) TO reported-_adv_item.

     endif.

    ENDLOOP.



  ENDMETHOD.

ENDCLASS.

CLASS lhc_zr_advlicpo_head DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zr_advlicpo_head RESULT result.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zr_advlicpo_head RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zr_advlicpo_head RESULT result.

    METHODS copy FOR MODIFY
      IMPORTING keys FOR ACTION zr_advlicpo_head~copy RESULT result.

    METHODS numberrange FOR DETERMINE ON SAVE
      IMPORTING keys FOR zr_advlicpo_head~numberrange.

ENDCLASS.

CLASS lhc_zr_advlicpo_head IMPLEMENTATION.

  METHOD get_instance_features.
  ENDMETHOD.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD copy.
  ENDMETHOD.

  METHOD numberrange.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_zr_advlicpo_head DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS save_modified REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_zr_advlicpo_head IMPLEMENTATION.

  METHOD save_modified.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
