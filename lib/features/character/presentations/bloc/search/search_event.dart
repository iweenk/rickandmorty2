part of 'search_bloc.dart';

@freezed
class SearchEvent with _$SearchEvent {
  const factory SearchEvent.started() = _Started;
  const factory SearchEvent.onSearch({
    @Default('') String query,
  }) = _OnSearch;
  const factory SearchEvent.onStatusFilter({
    @Default('') String status,
  }) = _OnStatusFilter;
  const factory SearchEvent.onGenderFilter({
    @Default('') String gender,
  }) = _OnGenderFilter;
  const factory SearchEvent.loadMore() = _LoadMore;
}