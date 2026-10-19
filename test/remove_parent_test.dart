import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:safini/core/network/auth_token_provider.dart';
import 'package:safini/core/network/authenticated_http_client.dart';
import 'package:safini/features/models/data/repositories/family_repository_impl.dart';
import 'package:safini/features/models/domain/models/family_model.dart';

class _Tokens implements AuthTokenProvider {
  @override
  bool get hasSession => true;
  @override
  String? get currentAccessToken => 'qa-token';
  @override
  Future<String?> getAccessToken() async => currentAccessToken;
  @override
  Future<String?> refreshAfterUnauthorized(String? rejectedAccessToken) async =>
      null;
}

void main() {
  final family = FamilyModel.fromJson({
    'id': 'family',
    'owner_user_id': 'owner',
    'parents': [
      {'user_id': 'owner', 'role': 'admin'},
      {'user_id': 'coparent', 'role': 'admin'},
    ],
  });

  test('only the owner can remove an existing co-parent', () {
    expect(family.canRemoveParent('owner', 'coparent'), isTrue);
    for (final viewer in [null, '', 'coparent', 'stranger']) {
      expect(family.canRemoveParent(viewer, 'coparent'), isFalse);
      expect(family.canRemoveParent(viewer, 'owner'), isFalse);
    }
    expect(family.canRemoveParent('owner', 'owner'), isFalse);
    expect(family.canRemoveParent('owner', 'unknown'), isFalse);
  });

  FamilyRepositoryImpl repository(int status, String body) =>
      FamilyRepositoryImpl(
        AuthenticatedHttpClient(
          _Tokens(),
          client: MockClient((request) async {
            expect(request.method, 'DELETE');
            expect(request.url.path, '/v1/families/parents/coparent');
            expect(request.headers['Authorization'], 'Bearer qa-token');
            return http.Response(body, status);
          }),
        ),
      );

  test('204 succeeds without requiring a JSON body', () async {
    expect(
      (await repository(204, '').removeParent('coparent')).isRight(),
      isTrue,
    );
  });

  test('an unrouted 404 does not claim that the parent is missing', () async {
    final result = await repository(
      404,
      '{"detail":"Not Found"}',
    ).removeParent('coparent');
    expect(
      result.fold((error) => error.message, (_) => ''),
      'Something went wrong. Please try again.',
    );
  });

  test('a last-parent conflict preserves the server explanation', () async {
    final result = await repository(
      409,
      '{"detail":"Cannot remove the last remaining parent."}',
    ).removeParent('coparent');
    expect(
      result.fold((error) => error.message, (_) => ''),
      'Cannot remove the last remaining parent.',
    );
  });
}
