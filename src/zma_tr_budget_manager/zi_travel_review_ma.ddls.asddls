@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Travel Review CDS View Entity'

define view entity ZI_TRAVEL_REVIEW_MA
  as select from ztrvrev_ma  as TravelReview

    inner join   /dmo/travel as Travel on TravelReview.travel_id = Travel.travel_id
  association [1..1] to /DMO/I_Customer as _Customer on $projection.CustomerId = _Customer.CustomerID
  association [1..1] to /DMO/I_Agency   as _Agency   on $projection.AgencyId = _Agency.AgencyID

{
  key TravelReview.uuid                                           as Uuid,

      TravelReview.review_no                                      as ReviewNo,
      TravelReview.travel_id                                      as TravelId,

      Travel.begin_date                                           as BeginDate,
      Travel.end_date                                             as EndDate,

      Travel.customer_id                                          as CustomerId,
      concat_with_space(_Customer.FirstName,_Customer.LastName,1) as CustomerName,

      Travel.agency_id                                            as AgencyId,
      _Agency.Name                                                as AgencyName,

      @Semantics.amount.currencyCode: 'TravelCurrencyCode'
      Travel.total_price                                          as TravelTotalPrice,

      Travel.currency_code                                        as TravelCurrencyCode,

      @Semantics.amount.currencyCode: 'CurrencyCode'
      TravelReview.budget_limit                                   as BudgetLimit,

      TravelReview.currency_code                                  as CurrencyCode,

      TravelReview.status                                         as Status,
      TravelReview.reviewer_note                                  as ReviewerNote,

      _Customer,
      _Agency,



      case
       when   Travel.total_price  < TravelReview.budget_limit
        then  abap.char'WITHIN_BUDGET'
       when   Travel.total_price  = TravelReview.budget_limit
        then  abap.char'AT_LIMIT'
       else abap.char'OVER_BUDGET'
      end                                                         as BudgetLimitControl

}
