import 'package:crypto_tarde/core/networking/api_error_handler.dart';
import 'package:crypto_tarde/core/networking/api_result.dart';
import 'package:crypto_tarde/core/networking/api_service.dart';
import 'package:crypto_tarde/features/home/data/models/coin_markets_request_model.dart';
import 'package:crypto_tarde/features/home/data/models/coin_response_model.dart';
import 'package:crypto_tarde/features/market/data/repos/markets_repo.dart';
import 'package:dio/dio.dart';

class MarketsRepoImpl implements MarketsRepo {
  final ApiService _apiService;

  MarketsRepoImpl(this._apiService);

  @override
  Future<ApiResult<List<CoinResponseModel>>> getMarketsCoins(
    CoinMarketsRequestModel request,
  ) async {
    try {
      final response = await _apiService.getMarketsData(request.toJson());
      return ApiResult.success(response);
    } on DioException catch (error) {
      return ApiResult.failure(ServerFailure.fromDioError(error));
    } catch (error) {
      return ApiResult.failure(ServerFailure(error.toString()));
    }
  }
}
