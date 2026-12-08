import 'package:flutter_test/flutter_test.dart';
import 'package:nonogram/rating/app_rating.dart';
import 'package:nonogram/rating/rating_policy.dart';

class _FakeReviewer implements ReviewRequester {
  int requests = 0;

  @override
  Future<void> requestReview() async => requests++;
}

void main() {
  late _FakeReviewer reviewer;
  late AppRatingController rating;

  setUp(() {
    reviewer = _FakeReviewer();
    rating = AppRatingController.inMemory(reviewer: reviewer);
  });

  test('no request before 5 solved levels', () async {
    expect(await rating.maybeRequest(4), isFalse);
    expect(reviewer.requests, 0);
    expect(rating.state.prompts, 0);
  });

  test('requests the Play card with no question first', () async {
    expect(await rating.maybeRequest(5), isTrue);
    expect(reviewer.requests, 1);
    expect(rating.state.prompts, 1);
    expect(rating.state.lastPromptSolved, 5);
  });

  test('asks again 15 levels later, at most 3 times', () async {
    await rating.maybeRequest(5);
    expect(await rating.maybeRequest(19), isFalse);
    expect(await rating.maybeRequest(20), isTrue);
    expect(await rating.maybeRequest(35), isTrue);
    expect(await rating.maybeRequest(200), isFalse);
    expect(reviewer.requests, 3);
  });

  test('never asks players who answered the old star dialog', () async {
    rating = AppRatingController.inMemory(
      reviewer: reviewer,
      state: const RatingState(answered: true, prompts: 1),
    );
    expect(await rating.maybeRequest(100), isFalse);
    expect(reviewer.requests, 0);
  });

  test('tester reset asks again from the start', () async {
    await rating.maybeRequest(5);
    await rating.debugReset();
    expect(await rating.maybeRequest(5), isTrue);
    expect(reviewer.requests, 2);
  });
}
