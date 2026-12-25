CLASS zcl_trvrev_sql_ma DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

    DATA TravelReviews TYPE STANDARD TABLE OF ztrvrev_ma WITH EMPTY KEY.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_trvrev_sql_ma IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.

    DELETE FROM ztrvrev_ma.

    DATA uuid_1 TYPE sysuuid_x16.
    DATA uuid_2 TYPE sysuuid_x16.
    DATA uuid_3 TYPE sysuuid_x16.

    TRY.

        uuid_1 = cl_system_uuid=>create_uuid_x16_static( ).
        uuid_2 = cl_system_uuid=>create_uuid_x16_static( ).
        uuid_3 = cl_system_uuid=>create_uuid_x16_static( ).

      CATCH cx_uuid_error INTO DATA(uuid_error).

        out->write( uuid_error->get_text( ) ).
        RETURN.

    ENDTRY.



    DATA(review_1) = VALUE ztrvrev_ma(
     uuid          = uuid_1
     review_no     = '91000001'
     travel_id     = '00000001'
     budget_limit  = '1500.00'
     currency_code = 'USD'
     status        = 'N'
     reviewer_note = 'Initial budget review'
 ).
    INSERT ztrvrev_ma FROM @review_1.
    DATA(inserted_rows1) = sy-dbcnt.

    out->write(
      |Inserted rows: { inserted_rows1 }|
    ).

    SELECT SINGLE FROM ztrvrev_ma
      FIELDS uuid,
             review_no,
             travel_id,
             budget_limit,
             currency_code,
             status,
             reviewer_note
         WHERE uuid = @uuid_1
      INTO @DATA(created_review1).

    out->write( 'After INSERT' ).
    out->write( created_review1 ).

    DATA(review_2) = VALUE ztrvrev_ma(
        uuid          = uuid_2
        review_no     = '91000002'
        travel_id     = '00000002'
        budget_limit  = '2000.00'
        currency_code = 'USD'
        status        = 'N'
        reviewer_note = 'Budget assessment'
    ).
    INSERT ztrvrev_ma FROM @review_2.
    DATA(inserted_rows2) = sy-dbcnt.

    out->write(
      |Inserted rows: { inserted_rows2 }|
    ).

    SELECT SINGLE FROM ztrvrev_ma
      FIELDS uuid,
             review_no,
             travel_id,
             budget_limit,
             currency_code,
             status,
             reviewer_note
         WHERE uuid = @uuid_2
      INTO @DATA(created_review2).

    out->write( 'After INSERT' ).
    out->write( created_review2 ).

    DATA(review_3) = VALUE ztrvrev_ma(
        uuid          = uuid_3
        review_no     = '91000003'
        travel_id     = '00000003'
        budget_limit  = '4162.50'
        currency_code = 'USD'
        status        = 'N'
        reviewer_note = 'Final budget review'
    ).

    INSERT ztrvrev_ma FROM @review_3.

    DATA(inserted_rows3) = sy-dbcnt.

    out->write(
      |Inserted rows: { inserted_rows3 }|
    ).

    SELECT SINGLE FROM ztrvrev_ma
      FIELDS uuid,
             review_no,
             travel_id,
             budget_limit,
             currency_code,
             status,
             reviewer_note
         WHERE uuid = @uuid_3
      INTO @DATA(created_review3).

    out->write( 'After INSERT' ).
    out->write( created_review3 ).
out->write( '==========================================================================================================' ).

    UPDATE ztrvrev_ma
    SET status = 'R'
    WHERE uuid = @uuid_1.

    DATA(updates_row) = sy-dbcnt.

    out->write(
      |Updated rows: { updates_row }|
    ).

    SELECT SINGLE FROM ztrvrev_ma
      FIELDS uuid,
             review_no,
             travel_id,
             budget_limit,
             currency_code,
             status,
             reviewer_note
         WHERE uuid = @uuid_1
      INTO @DATA(updated_review).

    out->write( 'After UPDATE' ).
    out->write( updated_review ).
out->write( '==========================================================================================================' ).

    UPDATE ztrvrev_ma
   SET status = 'R'
   WHERE uuid = @uuid_2.

    DATA(updates_row1) = sy-dbcnt.

    out->write(
      |Updated rows: { updates_row1 }|
    ).

    SELECT SINGLE FROM ztrvrev_ma
      FIELDS uuid,
             review_no,
             travel_id,
             budget_limit,
             currency_code,
             status,
             reviewer_note
         WHERE uuid = @uuid_2
      INTO @DATA(updated_row2).

    out->write( 'After UPDATE' ).
    out->write( updated_row2 ).
out->write( '==========================================================================================================' ).

    DELETE FROM ztrvrev_ma
   WHERE uuid = @uuid_3.

    DATA(deleted_row) = sy-dbcnt.

    out->write(
      |Deleted rows: { deleted_row }|
    ).

    SELECT SINGLE FROM ztrvrev_ma
      FIELDS uuid,
             review_no,
             travel_id,
             budget_limit,
             currency_code,
             status,
             reviewer_note
         WHERE uuid = @uuid_3
      INTO @DATA(deleted_review).

    out->write( 'After DELETE' ).
    out->write( deleted_review ).

out->write( '==========================================================================================================' ).

    DATA test_travel_id TYPE /dmo/travel_id.

    test_travel_id = '99999999'.

    SELECT SINGLE FROM /dmo/travel
      FIELDS travel_id
      WHERE travel_id = @test_travel_id
      INTO @DATA(found_travel_id).

    IF sy-subrc <> 0.

      out->write( 'TEST 5 - UNKNOWN TRAVEL' ).
      out->write( 'Travel ID does not exist.' ).
      out->write( 'No Review inserted.' ).

      RETURN.

    ENDIF.


  ENDMETHOD.

ENDCLASS.
