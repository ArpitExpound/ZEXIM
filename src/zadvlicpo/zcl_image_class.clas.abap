CLASS zcl_image_class DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_IMAGE_CLASS IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DATA:ls_img TYPE ztt_image.

    DELETE FROM ztt_image WHERE id IS NOT INITIAL.


    ls_img-id = '001'.
    ls_img-text = 'True'.
    ls_img-pic_url = 'https://cdn-icons-png.flaticon.com/512/3699/3699516.png'.
    MODIFY ztt_image FROM @ls_img.

    ls_img-id = '002'.
    ls_img-text = 'Copy'.
    ls_img-pic_url ='https://cdn-icons-png.flaticon.com/512/11238/11238246.png'.
    MODIFY ztt_image FROM @ls_img.

    ls_img-id = '003'.
    ls_img-text = 'Submitted'.
    ls_img-pic_url = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS97V34D9jJojrfIF88ng3aUmV4WUCSOizTBQ&s'.
    MODIFY ztt_image FROM @ls_img.

    ls_img-id = '004'.
    ls_img-text = ''.
    ls_img-pic_url = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS97V34D9jJojrfIF88ng3aUmV4WUCSOizTBQ&s'.
    MODIFY ztt_image FROM @ls_img.

    ls_img-id = '005'.
    ls_img-text = 'Initial'.
    ls_img-pic_url = 'https://cdn-icons-png.flaticon.com/512/12465/12465636.png'.
    MODIFY ztt_image FROM @ls_img.


    ls_img-id = '006'.
    ls_img-text = 'EXP'.
    ls_img-pic_url = 'https://www.expoundtechnivo.com/_next/static/media/expound-footer-logo-small.d132926d.png'.
    MODIFY ztt_image FROM @ls_img.


  ENDMETHOD.
ENDCLASS.
