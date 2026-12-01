// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Pixel Nonogram';

  @override
  String get commonCancel => 'キャンセル';

  @override
  String get commonRetry => '再試行';

  @override
  String get commonSave => '保存';

  @override
  String nonogramDashboardContinueLevel(int level) {
    return 'レベル $level';
  }

  @override
  String get nonogramDashboardProgressSectionTitle => '進捗';

  @override
  String get nonogramDashboardStatCompleted => 'クリア';

  @override
  String get nonogramGuideIntro =>
      'ノノグラム（お絵かきロジック）は、ルールはシンプルでも解きごたえのあるロジックパズルです。盤面の横と上にある数字をもとにマスを塗り、隠れた絵を浮かび上がらせましょう。';

  @override
  String get nonogramGuideMethodDivisionDesc =>
      '2つの塗られた部分をつなぐと一番大きな数字より長いブロックになってしまうなら、間のマスは空白です。×を付けて分けましょう。';

  @override
  String get nonogramGuideMethodDivisionTitle => '5. 分断';

  @override
  String get nonogramGuideMethodDoublePositioningDesc =>
      '塗られたマスが、1つか2つの数字にしか属せないことがあります。それぞれの可能性を試し、どの場合でも空白になるマスに×を付けましょう。';

  @override
  String get nonogramGuideMethodDoublePositioningTitle => '6. 二重配置';

  @override
  String get nonogramGuideMethodInaccessibilityDesc =>
      'どのブロックも届かないマスは空白です。塗られたマスの周りで各ブロックを一番遠い位置まで動かしてみて、その範囲の外にあるマスには×を付けます。';

  @override
  String get nonogramGuideMethodInaccessibilityTitle => '3. 届かないマス';

  @override
  String get nonogramGuideMethodNotFitDesc =>
      '×と×の間（または×と端の間）のすき間が、そこに入りうるどの数字よりも短ければ、ブロックは入りません。×を付けましょう。';

  @override
  String get nonogramGuideMethodNotFitTitle => '4. 入りきらない';

  @override
  String get nonogramGuideMethodSuperpositionMultiDesc =>
      '数字が複数あるときは、グループ全体を左へ寄せ（ブロックの間は1マス空ける）、次に右へ寄せます。同じブロックが両方の位置で重なるマスは塗られます。早見法：数字と間の空白を足し、余ったマス数が各ブロックの動ける幅です。';

  @override
  String get nonogramGuideMethodSuperpositionMultiTitle => '重ね合わせ（ヒントが複数）';

  @override
  String get nonogramGuideMethodSuperpositionSimpleDesc =>
      '数字が列の半分より大きければ、その一部は必ず塗られます。ブロックを左端まで寄せた場合と右端まで寄せた場合を考えると、両方で重なるマスは確実に塗られます。例：10マスに7なら、真ん中の4マスは必ず塗られます。';

  @override
  String get nonogramGuideMethodSuperpositionSimpleTitle => '重ね合わせ（ヒントが1つ）';

  @override
  String get nonogramGuideMethodWallPushingDesc =>
      '端に近い塗られたマスは、そのブロックの位置を制限します。ブロックは端の外には出られないので、反対側へ伸びるしかありません。例：5で4マス目が塗られているなら、左端に寄せても5マス目は必ず塗られます。';

  @override
  String get nonogramGuideMethodWallPushingTitle => '2. 壁から押し出す';

  @override
  String get nonogramGuideRuleDesc =>
      'それぞれの数字は、その行または列で連続して塗られるマスのかたまり（ブロック）を表します。数字が複数ある場合はそれぞれ別のブロックで、ブロックとブロックの間には少なくとも1マスの空きが必要です。たとえば 3 1 は、3マス塗ったブロック、少なくとも1マスの空き、1マス塗ったブロックの順に並ぶことを意味します。';

  @override
  String get nonogramGuideRuleTitle => '基本ルール：数字の意味';

  @override
  String get nonogramGuideTitle => '解き方';

  @override
  String nonogramHistoryCompletedOn(String date) {
    return '$dateにクリア';
  }

  @override
  String get nonogramHistoryDetailNotFound => 'レベルの詳細が見つかりません。';

  @override
  String get nonogramHistoryEmpty => 'クリアしたレベルはまだありません。';

  @override
  String nonogramHistoryLevel(int n) {
    return 'レベル $n';
  }

  @override
  String get nonogramHistoryTitle => '記録';

  @override
  String get nonogramPlayActionNextLevelFixed => '次のレベル';

  @override
  String get nonogramPlayActionShowClues => 'ヒント数字を表示';

  @override
  String nonogramPlayCompletionMessage(int level) {
    return 'おめでとうございます！レベル $level をクリアしました。';
  }

  @override
  String get nonogramPlayCompletionTitle => 'パズルクリア！';

  @override
  String nonogramPlayDurationFormat(int minutes, int seconds) {
    return '$minutes分$seconds秒';
  }

  @override
  String nonogramPlayHintLabel(int count) {
    return 'ヒント（$count）';
  }

  @override
  String get nonogramPlayNoNextLevelToast => '次のレベルはまだありません。';

  @override
  String get nonogramPlayPageTitle => 'ノノグラム';

  @override
  String get nonogramSettingsTitle => '設定';

  @override
  String get nonogramDashboardContinueNext => '次のチャレンジ';

  @override
  String get nonogramDashboardPlay => 'プレイ';

  @override
  String get nonogramDashboardResumeAction => '続ける';

  @override
  String get nonogramDashboardInProgressBadge => 'プレイ中';

  @override
  String nonogramDashboardDifficulty(String value) {
    return '難易度 $value';
  }

  @override
  String nonogramDashboardSolvedOfTotal(int completed, int total) {
    return '$total問中$completed問クリア';
  }

  @override
  String get nonogramDashboardStatFastest => '最速';

  @override
  String get nonogramDashboardStatTotalTime => '合計時間';

  @override
  String get nonogramDashboardRecentTitle => '最近クリアしたパズル';

  @override
  String get nonogramDashboardSeeAll => 'すべて見る';

  @override
  String get nonogramDashboardRecentEmpty => '最初のパズルを解いて、絵のコレクションを始めましょう。';

  @override
  String get nonogramDashboardAllDoneTitle => '全パズルクリア！';

  @override
  String nonogramDashboardAllDoneDesc(int total) {
    return '全$total問をクリアしました。次のアップデートで新しいパズルが追加されます。';
  }

  @override
  String nonogramDurationHoursMinutes(int hours, int minutes) {
    return '$hours時間$minutes分';
  }

  @override
  String nonogramHistoryBestTime(String time) {
    return 'ベスト $time';
  }

  @override
  String get nonogramPlayActionDashboard => 'ホーム';

  @override
  String get appThemeTitle => '外観';

  @override
  String get appThemeLight => 'ライト';

  @override
  String get appThemeDark => 'ダーク';

  @override
  String get nonogramPlayModeFill => '塗りモード';

  @override
  String get nonogramPlayModeMark => '×モード';

  @override
  String get nonogramSettingsRestart => 'このレベルを最初から';

  @override
  String get nonogramSettingsRestartConfirmTitle => 'このレベルを最初からやり直しますか？';

  @override
  String get nonogramSettingsRestartConfirmMessage =>
      '塗ったマスや×を付けたマスはすべて消えます。星の付いたマス（ヒントや魔法の杖で開いたマス）は残ります。';

  @override
  String get commonClose => '閉じる';

  @override
  String get nonogramSettingsRestartConfirm => 'やり直す';

  @override
  String get nonogramTutorialTitle => '遊び方';

  @override
  String get nonogramTutorialSkip => 'スキップ';

  @override
  String get nonogramTutorialWelcomeTitle => 'Pixel Nonogramへようこそ！';

  @override
  String get nonogramTutorialWelcome => '小さな5×5のパズルで基本ルールを覚えましょう。';

  @override
  String get nonogramTutorialInfoFree => '無料：すべてのステージを遊べます。';

  @override
  String get nonogramTutorialInfoAds =>
      '広告を見ると（任意）、ヒントと魔法の杖がもらえます。ステージの合間に広告が流れることがあります。';

  @override
  String get nonogramTutorialInfoPremium =>
      '一度の購入で、ステージ間の広告がなくなり、チェックインのたびにその日だけ使えるヒントと杖がもらえます。';

  @override
  String get nonogramTutorialStart => 'はじめる';

  @override
  String get nonogramTutorialSwitchToFill =>
      'パズルはマスを塗って解きます。下のボタンをタップして塗りモードに切り替えましょう。';

  @override
  String get nonogramTutorialClueIsCount =>
      '数字はその行で塗るマスの数を表します。この行は5なので、全部塗りましょう！';

  @override
  String get nonogramTutorialDragNote => 'ヒント：行を指でなぞると、一度にまとめて塗れます。';

  @override
  String get nonogramTutorialEdgeCell =>
      '最後のマスはもう塗られています。4のブロックはこのマスを含むので、置き方は1通りだけ。左側の3マスを塗りましょう。';

  @override
  String get nonogramTutorialMultipleClues =>
      '数字が複数あるとブロックも複数あり、間には少なくとも1マスの空きがあります。2 2 がこの5マスに入る置き方は1通りだけです。';

  @override
  String get nonogramTutorialClueOrder =>
      '順番も大切です。3 1 は、3のブロックが先、1のブロックが後という意味です。';

  @override
  String get nonogramTutorialColumns =>
      '列にも数字があり、上から下へ読みます。×モードに切り替えて、空いたままになるマスに印を付けましょう。';

  @override
  String get nonogramTutorialMarkEmpty =>
      '✓の付いた列は必要なマスがすべて塗られています。残りの空きマスに×を付けましょう。';

  @override
  String get nonogramTutorialOneCellLeft =>
      '最後の行の1は、もう置ける場所が1つしかありません。塗りモードに戻しましょう。';

  @override
  String get nonogramTutorialFinish => '最後のマスを塗ってパズルを完成させましょう！';

  @override
  String get nonogramTutorialDoneTitle => 'よくできました！';

  @override
  String get nonogramTutorialDone =>
      '準備完了です！大きなパズルでは、2本指で（または盤面の外の空いた場所から）ドラッグして盤面を動かせます。最初の大きなパズルでもう一度お知らせします。';

  @override
  String get nonogramTutorialShowTechniques => '解き方のテクニックを見る';

  @override
  String get nonogramTutorialPlay => 'プレイを始める';

  @override
  String get nonogramGuideTutorialCardTitle => '遊びながら覚える';

  @override
  String get nonogramGuideTutorialCardDesc =>
      'ルール、操作、主な解き方を、実際に遊びながら一歩ずつ覚えましょう。';

  @override
  String get nonogramGuideRoutineTitle => 'どこから解く？';

  @override
  String get nonogramGuideRoutineTip1 =>
      '大きな数字から始めましょう。数字が列の長さの半分より大きければ、その一部はもう確定しています（下のテクニック1を参照）。';

  @override
  String get nonogramGuideRoutineTip2 =>
      '簡単な列から解きましょう。0はその列が全部空白という意味です。また、数字の合計と間の空白1マスずつを足して列の長さちょうどなら、並べ方は1通りだけです。';

  @override
  String get nonogramGuideRoutineTip3 =>
      '空白だと分かったマスには×を付けましょう。×は塗ったマスと同じくらい役に立ちます。';

  @override
  String get nonogramGuideRoutineTip4 =>
      '行と列を行ったり来たりしましょう。解けたマスは、交わる列や行にとって新しい手がかりになります。';

  @override
  String get nonogramGuideRoutineTip5 =>
      '当てずっぽうはやめましょう。行き詰まったら、未確定のマスが一番少ない列を探すか、ヒントを使いましょう。';

  @override
  String nonogramGuideExample(int number) {
    return '例 $number';
  }

  @override
  String get nonogramGuideExampleSingle => '例';

  @override
  String get nonogramGuideLegendTitle => '図の見方';

  @override
  String get nonogramGuideLegendFilled => '塗られたマス';

  @override
  String get nonogramGuideLegendTrial => 'ブロックを試しに置いた位置';

  @override
  String get nonogramGuideLegendCross => '空白のマス（×）';

  @override
  String get nonogramGuideLegendResult => 'そこから分かること';

  @override
  String get nonogramGuideMethodLineDoneTitle => '完成した列';

  @override
  String get nonogramGuideMethodLineDoneDesc =>
      '列のブロックがすべて置けたら、残りのマスはすべて空白です。×を付けましょう。数字が0の列は最初から全部空白です。';

  @override
  String get nonogramPlayInfoHide => 'レベル情報を隠す';

  @override
  String get nonogramPlayWandLabel => '魔法の杖';

  @override
  String get nonogramPlayUndo => '元に戻す';

  @override
  String get nonogramPlayDragTip => 'マスを指でなぞると、まとめて塗れます。';

  @override
  String get nonogramPlayWandSelectPrompt => '答えを見たい行または列のヒント数字をタップ';

  @override
  String get nonogramPlayWandRowSolved => 'この行はもう正解です。別の行か列を選んでください。';

  @override
  String get nonogramPlayWandColSolved => 'この列はもう正解です。別の行か列を選んでください。';

  @override
  String get nonogramSettingsControlsGuide => '操作ガイド';

  @override
  String get nonogramCoachSkip => 'スキップ';

  @override
  String get nonogramCoachNext => '次へ';

  @override
  String get nonogramCoachDone => 'わかった';

  @override
  String nonogramCoachStep(int current, int total) {
    return '$current/$total';
  }

  @override
  String get nonogramCoachHintTitle => 'ヒント';

  @override
  String get nonogramCoachHintBody =>
      '正しいマスを5つ（塗るべきなのにまだ塗っていないマス）、盤面全体からランダムに選んで塗ります。これらのマスには星が付き、変更できず、やり直しても残ります。1問につき3回使えます。';

  @override
  String get nonogramCoachWandTitle => '魔法の杖';

  @override
  String get nonogramCoachWandBody =>
      '杖をタップしてから、好きな行または列のヒント数字をタップすると、その列全体の答えが星付きで表示され、やり直しても残ります。1問につき1回使えます。';

  @override
  String get nonogramCoachModeTitle => '塗る？×？';

  @override
  String get nonogramCoachModeBody =>
      'タップしたときの動作を選びます。マスを塗るか、空きマスだと覚えておくために×を付けるかです。ボタンをタップで切り替え。';

  @override
  String get nonogramCoachDragTitle => 'ドラッグでまとめて塗る';

  @override
  String get nonogramCoachDragBody =>
      'マスに指を置いてほかのマスへなぞると、通ったマスがまとめて塗られます（×モードなら×が付きます）。塗ったマスからなぞり始めると、通ったマスを消せます。';

  @override
  String get nonogramCoachLongPressTitle => '長押しで逆の操作';

  @override
  String get nonogramCoachLongPressBody =>
      'マスを長押しすると、今のモードと逆の操作になります。塗りモードなら×、×モードなら塗り。短く振動したら完了なので指を離してください。';

  @override
  String get nonogramCoachRotateTitle => '横向きモード';

  @override
  String get nonogramCoachRotateBody =>
      'タップすると盤面が横向きになり、横長のパズルが見やすくなります。ボタンは左右に移ります。もう一度タップで縦向きに戻ります。';

  @override
  String get nonogramCoachScrollTitle => '大きなパズルの移動';

  @override
  String get nonogramCoachScrollBody =>
      '大きなパズルは画面に収まりません。2本指でドラッグするか、盤面の外の空いた場所からドラッグして盤面を動かしましょう。ヒント数字の上をドラッグすると隠れた数字が見えます（角の「+N」は隠れている数です）。';

  @override
  String get nonogramTutorialRulesDoneTitle => 'ルールはばっちり！';

  @override
  String get nonogramTutorialRulesDone =>
      '次は別のパズルで操作と便利機能を練習しましょう。ドラッグでまとめて塗る、長押しで×を付ける、ヒント、そして魔法の杖です。';

  @override
  String get nonogramTutorialContinue => '続ける';

  @override
  String get nonogramTutorialLater => 'あとで、すぐ遊ぶ';

  @override
  String get nonogramTutorialDragRow =>
      'コツ：指でマスをなぞると一気に塗れます。一番上の行は5なので、行全体をなぞりましょう！';

  @override
  String get nonogramTutorialLongPressMark =>
      '1 1 1 はこの5マスにぴったり収まるので、2番目と4番目のマスは空きです。モードを切り替えなくても大丈夫。それぞれ長押しすると×が付きます。短く振動したら完了です。';

  @override
  String get nonogramTutorialUseHint =>
      '行き詰まったら？ヒントボタンをタップすると、正しいマスを5つランダムに塗ります。1問につき3回使えます。';

  @override
  String get nonogramTutorialActivateWand =>
      'ヒントで星付きのマスが5つ塗られました。これらは固定され、やり直しても残ります。好きな行や列を丸ごと開きたいときは魔法の杖を使いましょう。杖のボタンをタップしてください。';

  @override
  String get nonogramTutorialPickWandLine =>
      '一番下の行のヒント数字をタップして、その行を開きましょう。杖は1問につき1回使えます。';

  @override
  String get nonogramTutorialFinishTools =>
      '残りのマスを塗って完成させましょう。列に沿って下へドラッグすると速く塗れます。';

  @override
  String get nonogramTutorialToolsDoneTitle => '操作はばっちり！';

  @override
  String get nonogramTutorialToolsDone =>
      '本番のパズルはもっと大きく、ほとんどの行はひと目では解けません。次は8×8のパズルで解き方のテクニックを覚えましょう。';

  @override
  String get nonogramTutorialOverlapSingle =>
      'まず大きな数字を探しましょう。6はこの8マスに3通りの置き方があり、順番に点滅します。どの置き方でも光るマスは必ず塗られます。黄色い枠の4マスを塗りましょう。';

  @override
  String get nonogramTutorialOverlapMulti =>
      '数字が複数でも同じです。3 3 には最低7マス（3＋空白＋3）が必要なので、置き方は3通りだけ。3通りすべてで光るマスを塗りましょう。';

  @override
  String get nonogramTutorialFullRow => '8マスに8：この行はすべて塗られます。なぞって塗りましょう。';

  @override
  String get nonogramTutorialZeroRow =>
      '0は、その行に塗るマスが1つもないという意味です。×モードに切り替えましょう。';

  @override
  String get nonogramTutorialMarkZeroRow =>
      '一番下の行のマスすべてに×を付けましょう。×も大事です。ブロックが置けない場所を列に教えてくれます。';

  @override
  String get nonogramTutorialOutOfReach =>
      '次は列です。2列目は塗られた2マスを必ず含む3のブロック1つなので、置き方は2通りだけ。一度も光らないマスには届きません。×を付けましょう。7列目も同じです。';

  @override
  String get nonogramTutorialBackToFill => '3列目を見てください。7マス必要です。塗りモードに戻しましょう。';

  @override
  String get nonogramTutorialExactSpace =>
      '一番下の×のおかげで、7に使えるマスはちょうど7つ。全部塗りましょう。6列目も同じです。';

  @override
  String get nonogramTutorialFinishTechniques =>
      'これが基本の流れです。行で分かるところを解いたら列へ、それを繰り返します。キノコを自分で完成させましょう！';

  @override
  String get nonogramPlayHintNothingToFill =>
      '塗るべきマスはすべて塗られています。余分に塗ったマスがないか確認してください。';

  @override
  String get settingsSound => 'サウンド';

  @override
  String get settingsLicenses => 'ライセンス';

  @override
  String get licensesTitle => 'ライセンス';

  @override
  String get licensesLevelArtHeading => 'パズル';

  @override
  String get licensesLevelArtIntro =>
      'パズルは以下の素材をもとにしています。アイコンセットは縮小して白黒に変換し、すべてのパズルが解けるように編集しました。ノノグラム集はそのまま使用しています。';

  @override
  String get licensesFontHeading => 'フォント';

  @override
  String get licensesSoftwareButton => 'オープンソースソフトウェアのライセンス';

  @override
  String licensesBy(String author) {
    return '作者：$author';
  }

  @override
  String licensesLevelCount(int count) {
    return '$count問';
  }

  @override
  String get adRewardNotReady => '広告の準備ができていません。数分後にもう一度お試しください。';

  @override
  String get settingsAdPrivacy => '広告のプライバシー';

  @override
  String get ratingTitle => 'Pixel Nonogramを楽しんでいますか？';

  @override
  String get ratingMessage => '星をタップしてゲームを評価してください。';

  @override
  String get ratingLater => 'あとで';

  @override
  String get ratingSubmit => '送信';

  @override
  String get ratingThanks => 'ご意見ありがとうございます！これからもゲームを改善していきます。';

  @override
  String ratingStarLabel(int count) {
    return '星$countつ';
  }

  @override
  String get settingsLanguage => '言語';

  @override
  String get settingsLanguageSystem => '端末の言語';

  @override
  String get premiumTitle => '広告なしでプレイ';

  @override
  String get premiumBenefitNoAds => 'レベル間の広告がなくなります';

  @override
  String get premiumBenefitDaily => 'チェックインした日はヒント2回と魔法の杖1回';

  @override
  String premiumBuy(String price) {
    return '購入 · $price';
  }

  @override
  String get premiumOneTime => 'Google Play での1回払い';

  @override
  String get premiumActiveTitle => '広告なしパック有効';

  @override
  String get premiumActiveDaily => '毎日チェックインすると、その日使えるヒント2回と魔法の杖1回がもらえます。';

  @override
  String get premiumPurchased => 'ありがとうございます！レベル間の広告がオフになりました。';

  @override
  String get premiumPending => '支払いが保留中です。完了するとパックが有効になります。';

  @override
  String get premiumFailed => '購入できませんでした。もう一度お試しください。';

  @override
  String get checkInTitle => '毎日チェックイン';

  @override
  String get checkInAction => 'チェックイン';

  @override
  String get checkInCheckedIn => 'チェックインしました！';

  @override
  String checkInReceived(String rewards) {
    return '$rewardsを受け取りました。';
  }

  @override
  String rewardHints(int count) {
    return 'ヒント$count回';
  }

  @override
  String rewardWands(int count) {
    return '魔法の杖$count回';
  }

  @override
  String rewardTodayOnly(String reward) {
    return '$reward（今日のみ）';
  }

  @override
  String get navHome => 'ホーム';

  @override
  String get navMe => 'マイページ';

  @override
  String get meHelp => 'ヘルプ';

  @override
  String get meMore => 'その他';

  @override
  String get checkInTodayButton => '今日のチェックイン';

  @override
  String get checkInGiftToday => '今日はプレゼントあり！';

  @override
  String get checkInGiftCollect => '受け取る';

  @override
  String get checkInGiftDouble => '2倍で受け取る';

  @override
  String checkInStreakTitle(int count) {
    return '$count日連続';
  }

  @override
  String checkInStreakDays(int count) {
    return '$count日';
  }

  @override
  String checkInStreakMakeUp(int missed, String days) {
    return '逃した$missed日を取り戻すと、連続記録が$daysになります';
  }

  @override
  String get checkInStreakKeepGoing => '毎日チェックインして連続記録をキープしよう';

  @override
  String get checkInStreakAllDone => '今月の連続ボーナスをすべて獲得しました！';

  @override
  String checkInStreakDaysLeft(int count) {
    return 'あと$count日でプレゼント';
  }

  @override
  String get checkInLegendChecked => 'チェックイン済み';

  @override
  String get checkInLegendMissed => '未チェック';

  @override
  String get checkInLegendFuture => 'これから';

  @override
  String checkInGiftStreak(int count) {
    return '$count日連続ボーナス';
  }

  @override
  String checkInMakeUpTitle(String date) {
    return '$dateを取り戻しますか？';
  }

  @override
  String get checkInMakeUpBody => '短い広告を見ると、この日を取り戻せます。連続記録がつながります。';

  @override
  String get checkInMakeUpWatch => '広告を見る';

  @override
  String checkInMadeUp(String date) {
    return '$dateを取り戻しました';
  }

  @override
  String dashboardDailyReminder(String rewards, String time) {
    return 'あと$timeで期限切れになる$rewardsが残っています。無駄にしないよう今すぐ使いましょう。';
  }

  @override
  String get premiumViewBenefits => '特典を見る';

  @override
  String get premiumBenefitsTitle => 'パックの特典';

  @override
  String get premiumBenefitsTagline =>
      '一度の購入で、レベル間の広告を削除し、毎日サポートの報酬を獲得できます。アカウントに永久に適用されます。';

  @override
  String get premiumBenefitsOneTime => '買い切り';

  @override
  String get premiumWhatYouGet => '受け取れるもの';

  @override
  String get premiumPerkNoAdsTitle => 'レベル間の広告なし';

  @override
  String get premiumPerkNoAdsBody => 'パズルの合間の全画面広告がなくなります。途切れることなく次のレベルへ進めます。';

  @override
  String get premiumPerkDailyTitle => '毎日のチェックイン報酬';

  @override
  String get premiumPerkDailyBody =>
      'チェックインするたびに、その日に使えるヒント2回と魔法の杖1回が、通常のマイルストーン報酬に加えてもらえます。';

  @override
  String get premiumItemsTitle => 'サポートアイテムの働き';

  @override
  String get powerUpHintName => 'ヒント';

  @override
  String get powerUpHintTagline => '自分で選んだ1マスの正解を表示';

  @override
  String get powerUpHintDesc =>
      '電球をタップして、迷っている場所を選びます。アプリが正しい1マス（塗りつぶし、または空きの印）を埋めて、行き詰まりを解消します。';

  @override
  String get powerUpWandName => '魔法の杖';

  @override
  String get powerUpWandTagline => '1行または1列をまるごと解く';

  @override
  String get powerUpWandDesc =>
      '杖をタップして選択モードにし、行または列のヒント数字をタップします。アプリがその行または列をまるごと表示します。1マスのヒントより強力です。';

  @override
  String get powerUpStatesTitle => 'アイコンで使用タイプがわかる';

  @override
  String get powerUpStatesLead =>
      '角の数字は残りの合計回数です。期限付きの回数ではアイコンが金色になり、小さな時計が付きます。';

  @override
  String get powerUpTimeLimited => '期限付き';

  @override
  String get powerUpTimeLimitedDesc =>
      '時計付きの金色アイコン。パックの毎日のチェックイン報酬です。その日の終わりに期限切れになります。';

  @override
  String get powerUpPermanent => '無期限';

  @override
  String get powerUpPermanentDesc =>
      '青いバッジ付きの通常アイコン。マイルストーンや初期の回数です。期限切れになりません。';

  @override
  String get powerUpSpendOrderTitle => 'どの回数から使われる？';

  @override
  String get powerUpSpendOrderHeading => '期限付きの回数から先に使われます';

  @override
  String get powerUpSpendOrderBody =>
      '毎日の回数はその日の終わりに期限切れになるため、ヒントや杖はまず毎日の回数を使い、毎日の回数がなくなってから無期限の回数を使います。無駄になりません。';

  @override
  String get powerUpSpendDaily => '毎日の回数';

  @override
  String get powerUpSpendPermanent => '無期限の回数';

  @override
  String get premiumBenefitsFootnote =>
      '毎日の回数は翌日に繰り越されません。マイルストーンのチェックイン報酬は無期限の回数で、通常どおり貯まります。';

  @override
  String dashboardDailyReminderBoth(String hints, String wands) {
    return '$hintsと$wands';
  }

  @override
  String get playClockPause => 'タイマーを一時停止';

  @override
  String get playClockResume => '再開';

  @override
  String get playClockPausedTitle => '一時停止中';

  @override
  String get playClockPausedBody =>
      '一時停止中は盤面が隠れます。パズルを離れたりアプリを閉じたりしたときも、タイマーは自動で止まります。';

  @override
  String get settingsShowClock => 'タイマーを表示';

  @override
  String nonogramFinaleTitle(int total) {
    return '全$total問をクリアしました！';
  }

  @override
  String get nonogramFinaleSubtitle => '現在のすべてのイラストが完成しました。';

  @override
  String nonogramFinaleCollectionCaption(int total) {
    return 'あなたのコレクション（$total枚）';
  }

  @override
  String nonogramFinaleTotalTime(String time) {
    return '合計 $time';
  }

  @override
  String nonogramFinaleBestTime(String time) {
    return '最速 $time';
  }

  @override
  String get nonogramFinaleComingSoonTitle => '新しいパズルを準備中';

  @override
  String get nonogramFinaleComingSoonDesc =>
      '今後のアップデートでパズルが追加されます。新しいバージョンが出たらアプリを更新して続きを楽しんでください。';

  @override
  String get nonogramFinaleViewCollection => 'コレクションを見る';

  @override
  String get createTitle => 'Create';

  @override
  String get createSubtitle => 'Design levels and share them with friends';

  @override
  String get createNewLevel => 'New level';

  @override
  String get createNewLevelHint =>
      'Draw a picture, the clues are worked out for you';

  @override
  String get createScanQr => 'Scan a friend\'s QR code';

  @override
  String createTabMine(int count) {
    return 'Mine ($count)';
  }

  @override
  String createTabReceived(int count) {
    return 'Received ($count)';
  }

  @override
  String get createStatusDraft => 'Draft';

  @override
  String get createStatusChecked => 'Checked';

  @override
  String get createStatusNew => 'New';

  @override
  String get createStatusPlaying => 'In progress';

  @override
  String get createStatusSolved => 'Solved';

  @override
  String createFrom(String name) {
    return 'From $name';
  }

  @override
  String get createNoRewardsNote =>
      'Custom levels earn no rewards and don\'t count toward level progress.';

  @override
  String get createReceivedNote =>
      'Pictures stay hidden until you solve them. Long-press a level to delete it.';

  @override
  String get createMineNote => 'Long-press a level to delete it.';

  @override
  String get createEmptyMine => 'No levels yet. Tap New level to draw one.';

  @override
  String get createEmptyReceived =>
      'Nothing yet. Scan a friend\'s QR code to play their level.';

  @override
  String createDeleteTitle(String title) {
    return 'Delete \"$title\"?';
  }

  @override
  String get createDeleteAction => 'Delete';

  @override
  String get createShareAction => 'Share';

  @override
  String get createPlayAction => 'Play';

  @override
  String get createReplayAction => 'Play again';

  @override
  String get createEditorNewTitle => 'New level';

  @override
  String get createShrinkHint =>
      'The level shrinks to fit your picture when saved.';

  @override
  String get createHideHint => 'Hide tip';

  @override
  String get createDraftSaved => 'Draft saved';

  @override
  String get createSaveDraft => 'Save draft';

  @override
  String get createToolPen => 'Draw';

  @override
  String get createToolEraser => 'Erase';

  @override
  String get createToolMove => 'Move';

  @override
  String get createUndo => 'Undo';

  @override
  String get createRedo => 'Redo';

  @override
  String get createTestPlay => 'Test play';

  @override
  String get createDeleteLevel => 'Delete level';

  @override
  String get createChecking => 'Checking the level';

  @override
  String get createCheckingDetail => 'Solving with row and column logic';

  @override
  String get createEmptyCanvas => 'Draw something first.';

  @override
  String createIssueTooSmall(int min) {
    return 'Make the picture at least $min cells wide and tall.';
  }

  @override
  String createIssueTooLarge(int max) {
    return 'The picture can be at most $max × $max cells.';
  }

  @override
  String createGuessCount(int count) {
    return '$count cells need guessing';
  }

  @override
  String get createGuessTitle => 'Not shared yet: friends would have to guess';

  @override
  String createGuessBody(int count) {
    return 'Cells outlined in yellow can\'t be worked out from the row and column clues. Pin $count cells for players and keep sharing, or edit the picture there.';
  }

  @override
  String get createGuessLegend => 'Needs guessing';

  @override
  String get createPinLegend => 'Will be pinned';

  @override
  String get createPinAndContinue => 'Pin and continue';

  @override
  String get createEditPicture => 'Edit picture';

  @override
  String createPinLimit(int max) {
    return 'Up to $max pinned cells for this level.';
  }

  @override
  String get createCannotPin =>
      'Even with pinned cells, this picture would need guessing. Try making it simpler.';

  @override
  String get createLeaveTitle => 'Leave without saving?';

  @override
  String get createLeaveAction => 'Leave';

  @override
  String get createNameTitle => 'Name your level';

  @override
  String get createNameDescription =>
      'Friends see this name when they scan the QR code.';

  @override
  String get createNameLevel => 'Level name';

  @override
  String get createNameLevelHint => 'e.g. My cat';

  @override
  String get createNameRequired => 'Required';

  @override
  String get createNameMissing => 'Enter a name to save';

  @override
  String get createNameAuthor => 'Your name';

  @override
  String get createNameAuthorHint => 'Optional';

  @override
  String get createNameAuthorNote => 'Remembered for next time';

  @override
  String get createShareTitle => 'Share level';

  @override
  String get createShareSaved => 'Checked and saved to your levels';

  @override
  String createBy(String name) {
    return 'by $name';
  }

  @override
  String get createShareHowTo =>
      'Friends open Pixel Nonogram › Create › Scan QR to play. They can scan this screen or a saved image.';

  @override
  String get createSaveQrImage => 'Save QR image';

  @override
  String get createQrSaved => 'QR image saved to your photos';

  @override
  String get createQrSaveFailed =>
      'Couldn\'t save the image. Check photo access in Settings.';

  @override
  String get createDone => 'Done';

  @override
  String get createScanTitle => 'Scan level QR';

  @override
  String get createScanHint =>
      'Point the camera at a level QR code. Codes shown on another phone work too.';

  @override
  String get createPickImage => 'Choose QR image from photos';

  @override
  String get createFlash => 'Flash';

  @override
  String get createScanNoCode => 'No QR code found in this image.';

  @override
  String get createScanNotLevel =>
      'This QR code is not a Pixel Nonogram level.';

  @override
  String get createScanUpdate => 'This level needs a newer version of the app.';

  @override
  String get createScanBroken =>
      'This code is damaged. Ask your friend to share it again.';

  @override
  String get createScanInvalid =>
      'This level breaks the level rules and can\'t be played.';

  @override
  String get createScanOwn => 'That\'s one of your own levels.';

  @override
  String get createScanNoCamera =>
      'Camera unavailable. Allow camera access in Settings, or choose a QR image from your photos.';

  @override
  String createReceivedFrom(String name) {
    return '$name sent you a level';
  }

  @override
  String get createReceivedAnon => 'You received a level';

  @override
  String get createAlreadyReceived => 'You already have this level.';

  @override
  String get createPlayNow => 'Play now';

  @override
  String get createLater => 'Later (saved in Received)';

  @override
  String get createLevelGeneric => 'Custom level';

  @override
  String createLevelBy(String name) {
    return 'By $name';
  }

  @override
  String get createSolvedMessage => 'Well done! You solved this custom level.';

  @override
  String get createBackToHub => 'Back to Create';
}
