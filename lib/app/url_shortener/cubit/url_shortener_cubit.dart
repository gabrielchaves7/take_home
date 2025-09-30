import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:take_home/app/url_shortener/models/url_shortener.dart';
import 'package:take_home/app/url_shortener/repository/url_shortener_repository.dart';
import 'package:take_home/app/url_shortener/view/url_shortener_recent_page.dart';

part 'url_shortener_state.dart';

class UrlShortenerCubit extends Cubit<UrlShortenerState> {
  UrlShortenerCubit({required UrlShortenerRepository repository})
    : _repository = repository,
      super(const UrlShortenerState.none());

  final UrlShortenerRepository _repository;

  Future<void> createAlias({required String url}) async {
    try {
      emit(state.loading());
      final urlShortener = await _repository.createAlias(url: url);
      emit(state.success(urlShortener));
    } on Exception {
      emit(state.failure());
    }
  }
}
