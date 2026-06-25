import 'package:b2b_seller/domain/entities/rfq/rfq.dart';

abstract class RfqRepository {
  Future<List<Rfq>> getRfqs();
  Future<Rfq> getRfqById(String id);
  Future<Quote> submitQuote(String rfqId, Quote quote);
  Future<List<Quote>> getQuotesForRfq(String rfqId);
}
