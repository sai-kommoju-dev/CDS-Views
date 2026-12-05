CLASS zcl_sotab_update DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
    METHODS: remove,
             insert.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.

CLASS zcl_sotab_update IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  remove(   ).
  insert(   ).
  out->write(  'Successfully created' ).
  ENDMETHOD.

    method remove.
      DELETE FROm : zsoheader,
                    zsoitem.
    ENDMETHOD.
  METHOD insert.
   DATA : lt_header type table of zsoheader,
          lt_item type table of zsoitem.
     APPEND VALUE #( vbeln = '1'
                   vkorg = 'br45'
                   vtweg = 'DU'
                   spart = 'HH'  ) TO lt_header.
    APPEND VALUE #( vbeln = '1'
                   posnr = '10'
                   matnr =  'Food'
                   werks = '3456'   ) TO lt_item.
    APPEND VALUE #( vbeln = '1'
                   posnr = '20'
                   matnr =  'Packet'
                   werks = '3456'   ) TO lt_item.
*--Insert
  Insert zsoheader FROM table @lt_header.
  Insert zsoitem FROM table @lt_item.

  ENDMETHOD.

ENDCLASS.
