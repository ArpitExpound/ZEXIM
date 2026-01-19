CLASS lhc_coo_fta_head DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR coo_fta_head RESULT result.
    METHODS numberrange FOR DETERMINE ON SAVE
      IMPORTING keys FOR coo_fta_head~numberrange.

ENDCLASS.

CLASS lhc_coo_fta_head IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD numberrange.

    DATA : lv_no TYPE i.

    READ ENTITIES OF zi_coo_fta_head IN LOCAL MODE
    ENTITY coo_fta_head FIELDS ( systemno )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_onsave).

    CHECK lt_onsave IS NOT INITIAL.

    SELECT SINGLE FROM zcoo_fta_head
    FIELDS MAX( system_no )
    INTO @DATA(lv_systemno).

    lv_no = lv_systemno.

    CLEAR : lv_systemno.
    lv_systemno = lv_no + 1.

    CONDENSE lv_systemno NO-GAPS.

    MODIFY ENTITIES OF zi_coo_fta_head IN LOCAL MODE
    ENTITY coo_fta_head UPDATE FIELDS ( systemno ) WITH
    VALUE #( FOR ls_onsave IN lt_onsave INDEX INTO lv_index ( %tky     = ls_onsave-%tky
                                                              systemno = lv_systemno ) ).


  ENDMETHOD.

ENDCLASS.
