CLASS zcl_portm_class DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_PORTM_CLASS IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA : lt_port TYPE TABLE OF ztt_portmaster.

*    DELETE FROM ztt_portmaster.
*
*    lt_port = VALUE #( ( id = '1' text  = 'Nhava sheva' ) ).
*
*    INSERT ztt_portmaster FROM TABLE @lt_port.
*    CHECK sy-subrc = 0 .



  ENDMETHOD.
ENDCLASS.
