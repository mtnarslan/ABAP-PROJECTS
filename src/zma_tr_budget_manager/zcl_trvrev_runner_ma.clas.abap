
CLASS zcl_trvrev_runner_ma DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

ENDCLASS.


CLASS zcl_trvrev_runner_ma IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    DATA(lo_reader) = NEW zcl_trvrev_reader_ma( ).

    DATA(lt_all) = lo_reader->get_all( ).

    DATA(lt_reviewed) = lo_reader->get_by_status(
      iv_status = 'R'
    ).

    DATA(lt_over_budget) = lo_reader->get_over_budget( ).

    DATA(lt_summary) = lo_reader->get_summary( ).


    out->write( 'ALL TRAVEL REVIEWS' ).
    out->write( '----------------------------------------' ).

    IF lt_all IS INITIAL.
      out->write( 'No review records found.' ).
    ELSE.
      LOOP AT lt_all INTO DATA(ls_review).

        out->write( |Review Number:      { ls_review-ReviewNo }| ).
        out->write( |Travel ID:          { ls_review-TravelId }| ).
        out->write( |Customer:           { ls_review-CustomerName }| ).
        out->write( |Agency:             { ls_review-AgencyName }| ).
        out->write( |Begin Date:         { ls_review-BeginDate }| ).
        out->write( |End Date:           { ls_review-EndDate }| ).

        out->write(
          |Travel Total Price: { ls_review-TravelTotalPrice } { ls_review-TravelCurrencyCode }|
        ).

        out->write(
          |Budget Limit:       { ls_review-BudgetLimit } { ls_review-CurrencyCode }|
        ).

        out->write( |Assessment:         { ls_review-BudgetLimitControl }| ).
        out->write( |Review Status:      { ls_review-Status }| ).
        out->write( '----------------------------------------' ).

      ENDLOOP.
    ENDIF.


    out->write( 'REVIEWED TRAVEL REVIEWS' ).
    out->write( '----------------------------------------' ).

    IF lt_reviewed IS INITIAL.
      out->write( 'No reviewed records found.' ).
    ELSE.
      LOOP AT lt_reviewed INTO ls_review.

        out->write( |Review Number:      { ls_review-ReviewNo }| ).
        out->write( |Travel ID:          { ls_review-TravelId }| ).
        out->write( |Customer:           { ls_review-CustomerName }| ).
        out->write( |Agency:             { ls_review-AgencyName }| ).
        out->write( |Begin Date:         { ls_review-BeginDate }| ).
        out->write( |End Date:           { ls_review-EndDate }| ).

        out->write(
          |Travel Total Price: { ls_review-TravelTotalPrice } { ls_review-TravelCurrencyCode }|
        ).

        out->write(
          |Budget Limit:       { ls_review-BudgetLimit } { ls_review-CurrencyCode }|
        ).

        out->write( |Assessment:         { ls_review-BudgetLimitControl }| ).
        out->write( |Review Status:      { ls_review-Status }| ).
        out->write( '----------------------------------------' ).

      ENDLOOP.
    ENDIF.


    out->write( 'OVER-BUDGET REVIEWS' ).
    out->write( '----------------------------------------' ).

    IF lt_over_budget IS INITIAL.
      out->write( 'No over-budget records found.' ).
    ELSE.
      LOOP AT lt_over_budget INTO ls_review.

        out->write( |Review Number:      { ls_review-ReviewNo }| ).
        out->write( |Travel ID:          { ls_review-TravelId }| ).
        out->write( |Customer:           { ls_review-CustomerName }| ).
        out->write( |Agency:             { ls_review-AgencyName }| ).
        out->write( |Begin Date:         { ls_review-BeginDate }| ).
        out->write( |End Date:           { ls_review-EndDate }| ).

        out->write(
          |Travel Total Price: { ls_review-TravelTotalPrice } { ls_review-TravelCurrencyCode }|
        ).

        out->write(
          |Budget Limit:       { ls_review-BudgetLimit } { ls_review-CurrencyCode }|
        ).

        out->write( |Assessment:         { ls_review-BudgetLimitControl }| ).
        out->write( |Review Status:      { ls_review-Status }| ).
        out->write( '----------------------------------------' ).

      ENDLOOP.
    ENDIF.


    out->write( 'TRAVEL REVIEW SUMMARY' ).
    out->write( '----------------------------------------' ).

    IF lt_summary IS INITIAL.
      out->write( 'No summary records found.' ).
    ELSE.
      LOOP AT lt_summary INTO DATA(ls_summary).

        out->write( |Status:               { ls_summary-TrvSumStatus }| ).
        out->write( |Currency:             { ls_summary-TrvSumCurrencyCode }| ).
        out->write( |Review Count:         { ls_summary-ReviewCount }| ).

        out->write(
          |Total Budget Limit:   { ls_summary-TotalBudgetLimit } { ls_summary-TrvSumCurrencyCode }|
        ).

        out->write(
          |Total Travel Value:   { ls_summary-TotalTravelValue } { ls_summary-TrvSumCurrencyCode }|
        ).

        out->write(
          |Lowest Budget Limit:  { ls_summary-LowestBudgetLimit } { ls_summary-TrvSumCurrencyCode }|
        ).

        out->write(
          |Highest Budget Limit: { ls_summary-HighestBudgetLimit } { ls_summary-TrvSumCurrencyCode }|
        ).

        out->write( '----------------------------------------' ).

      ENDLOOP.
    ENDIF.

  ENDMETHOD.

ENDCLASS.

