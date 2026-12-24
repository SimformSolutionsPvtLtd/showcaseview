## [6.0.0]

- **BREAKING**: Migrated from `package:flutter/material.dart` and `package:flutter/cupertino.dart` to the
  standalone [`material_ui`](https://pub.dev/packages/material_ui) and
  [`cupertino_ui`](https://pub.dev/packages/cupertino_ui) packages. Apps should migrate to `material_ui`
  too, otherwise tooltips will not pick up the app's theme and custom tooltip content that needs a
  `Material` ancestor, such as `InkWell`, will throw. See the
  [migration guide](https://github.com/SimformSolutionsPvtLtd/showcaseview/blob/master/doc/documentation.md#migration-guide-for-release-600).
- **BREAKING**: Minimum supported versions are now Flutter 3.47.0 and Dart 3.13.0. Apps also need
  `intl` 0.20.3 or later, which `material_ui` brings in through `flutter_localizations`.
- The deprecated `ShowCaseWidget` is still available and will now be removed in 7.0.0 instead of 6.0.0.
- Updated the example's Android build to Gradle 9.5.0, AGP 9.3.1, Kotlin 2.4.20 and compile SDK 36.

## 5.1.0

- Fixed [#650](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/650) - Fix null-check crash in ShowcaseService.getController during didUpdateWidget. Fixed by @[vatsaltanna-simformsolutions](https://github.com/vatsaltanna-simformsolutions)
- Fixed [#633](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/633) - Improve showcase flow by consolidating finish logic and handling missing targets. Fixed by @[vasu-nageshri](https://github.com/vasu-nageshri)
- Fixed [#633](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/633) - Added `ShowcaseView.isTargetRendered` to detect whether a showcase target is currently rendered, replacing the 4.x.x `key.currentContext` / `key.currentWidget` check. Fixed by @[vatsaltanna-simformsolutions](https://github.com/vatsaltanna-simformsolutions) 
- Fixed [#645](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/645) -  Prevent re-entrant calls to _onComplete during rapid barrier taps. Fixed by @[apizon](https://github.com/apizon)
- Fixed [#639](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/639) - Add null-safety guards for async sequence transitions. Fixed by @[vasu-nageshri](https://github.com/vasu-nageshri)
- Fixed [#622](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/622) - Resolve Semantics issue when using `go_router` and `showSemanticsDebugger` flag. Fixed by @[Sahil-Simform](https://github.com/Sahil-Simform)
- Fix [#620](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/620)- Set MouseRegion opaque property to false for improved interaction in TargetWidget, TooltipWrapper, and FloatingActionWidget. Fixed by @[RuslanTsitser](https://github.com/RuslanTsitser)

## [5.0.2]

- Fixed [#590](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/590) - Fixed Rendering issues with scrollable showcase views inside withWidget
- Fixed [#587](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/587) - Fixed ShowcaseView.withWidget container positioning issues on web
- Fixed [#588](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/588) & [#593](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/593) - Fixed incorrect ShowcaseView callback scope by adding optional scope parameter
- Feature [#600](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/600) - Added dynamic onComplete callback registration with `addOnCompleteCallback` and `removeOnCompleteCallback` methods
- Fixed [#577](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/577) - Resolve issue where long tooltip text was rendered outside the screen bounds
- Feature [#586](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/586): Enhance tooltip accessibility using Semantics live region
- Feature [#624](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/624): Added dynamic onStart callback registration with `addOnStartCallback` and `removeOnStartCallback` methods
- Feature [#626](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/626): Added
  `skipIfTargetNotPresent` property to `showcase_view.dart`
- Feature [#634](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/634): Added overlay
  color and opacity to showcase_view and onTargetRectUpdate to showcase

## [5.0.1]

- Fixed [#576](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/576) - Fixed the showcase key update issue by removing the old controller entry and registering the new key.
- Fixed [#578](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/578) - Fixed showcase key issue.
- Fixed [#583](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/583) - Accommodate 
  over scroll when auto scroll is enabled.

## [5.0.0]

- Feature [#500](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/500) -
  Added `onDismiss` callback in `ShowCaseWidget` which will trigger whenever `onDismiss` method is
  called.
- Fixed [#503](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/503) - Cursor
  not changing to click mode when it is hovering over the clickable widgets provided by this
  package.
- Fixed [#506](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/506) - Timer
  was not canceling when tapped on `TooltipActionButton` which may cause issue when `autoPlay` is
  ON.
- Improvement [#511](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/511) -
  Improved Tooltip widget.
- Feature [#54](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/54) - Added
  Feasibility to position tooltip left and right to the target widget.
- Feature [#113](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/113) - Added
  multiple showcase feature.
- Improvement [#514](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/514) -
  Improved showcase widget and showcase with widget, Removed inherited widget, keys and setStates,
  Added controller to manage showcase.
- CHORE [#514](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/514) -
  Bumped dart minimum sdk to 2.19.6.
- Fixed [#515](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/515) - Added
  missing assertions for `Showcase.withWidget()`.
- Feature [#518](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/518) - created
  a showcaseView and overlay manager classes to handle showcaseView widget functionality
  independently.
- Feature [#518](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/518) -
  Deprecated `ShowCaseWidget`
  widget and added `ShowcaseView` class to handle showcase widget functionality independently
  without context.
- Format [#528](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/528) - Formatted
  project structure.
- Fixed [#526](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/526) - Fixed
  screen edge assertions.
- Feature [#521](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/521) - Added
  `toolTipMargin` support for `Showcase.withWidget`.
- Feature [#520](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/520) - Added
  `targetTooltipGap` to manage space between tooltip and target widget.
- Improvement [#530](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/530) -
  Upgraded minimum dart sdk version to 3.0.0 and utilised Dart 3 features accordingly.
- Deprecate [#531](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/531) -
  Update deprecated `ShowCaseWidget` removal version.
- Improvement [#505](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/505) -
  Fixed example app to run in flutter version `v3.32.5`.
- Feature [#538](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/538) - Add
  autoPlayDelay to Showcase widget.
- Breaking [#541](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/541) -
  Removed height and width from `Showcase.withWidget` constructor, as it is not required anymore.
- Improvement [#555](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/555)
  Expose `onFinish` callback via ShowCaseView.get.
- Fixed [#564](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/564) -
  Apply textScaler to tooltip widgets.
- Improvement [#570](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/570) -
  Enable tooltip actions to be placed horizontally inside the tooltip.

## [4.0.1]

- Fixed [#493](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/493) -
  ShowCase.withWidget not showing issue

## [4.0.0]

- [BREAKING] Fixed [#457](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/457) -
  titleAlignment property does not work
- Feature [#466](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/466) - Added Action
  widget for tooltip
- Feature [#475](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/475) - Add
  feasibility to change margin of tooltip with `toolTipMargin`.
- Feature [#478](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/478) - Added
  feasibility to change auto scroll widget alignment `scrollAlignment`.
- Feature [#386](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/386) - Added
  `enableAutoScroll` to `showcase`.
- Fixed [#489](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/489) - Fixed
  mounter issue inside the `_scrollIntoView` function
- Feature [#395](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/395) - Added
  `globalFloatingActionWidget` and `hideFloatingActionWidgetForShowcase` for global
  static fixed widget
- Fixed [#486](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/486) - Improved
  AnchoredOverlayKey key initialization
- Fixed [#464](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/464) - StateError Bad
  state: RenderBox was not laid out: RenderTransform

## [3.0.0]

- [BREAKING] Fixed [#434](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/434) removed
  deprecated text style after Flutter 3.22
  follow [migration guide](https://docs.flutter.dev/release/breaking-changes/3-19-deprecations#texttheme)
- Updated minimum support to dart sdk 2.18.0
- Fixed [#449](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/449) - Null check
  operator used on a null value
- [BREAKING] Improvement [#400](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/400) -
  remove Builder widget
- Fixed [#435](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/435) - Extra padding
  when add targetShapeBorder

## [2.1.1]

- Fixed [#425](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/425) - Unhandled
  breaking change in v2.1.0
- Fixed [#428](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/428) - _
  ShowcaseState.recalculateRootWidgetSize null value

## [2.1.0]

- Feature [#420](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/420) - Dart SDK Upgrade
- Fixed [#419](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/419) - Suppress Text
  Scale Factor Warning
- Improvement [#413](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/413) - Improved
  `Showcase` class
- Fixed [#369](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/369) - Fixed ToolTip
  Slide Transition
- Fixed [#388](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/388) - Can't scroll
  horizontal list with showcase
- Fixed [#366](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/366) - Null check
  operator used on a null value
- Fixed [#389](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/389) - Ignore extra
  `_nextIfAny` function operations
- Fixed [#409](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/409) - Fixed target hit
  area.
- Improvement [#370](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/370) - Improved
  `GetPosition` class.
- Feature [#387](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/387) - Provided
  barrier click disable functionality for a particular showcase.
- Fixed [#383](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/383) - Targeted widget
  focusing issue when we applying size constraint on root widget(MaterialApp).

## [2.0.3]

- Feature [#148](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/148) - Add
  feasibility to add `textDirection` of `title` and `description`.
- Feature [#272](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/272) - Add barrier
  click callback.
- Fixed [#360](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/360) - child
  constructor invocation to get rid out of flutter lint warning.

## [2.0.2]

- Fixed [#335](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/335) - Flutter
  inspector makes screen grey
- Fixed [#346](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/346) - Dont respond to
  any clicks in target.

## [2.0.1]

- Feature [#306](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/306) - Added support of
  manual vertical tooltip position.
- Fixed [#318](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/318) - Add support for
  enable/disable showcase globally.
- Fixed [#316](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/316) - Add title and
  description padding
- Fixed [#330](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/330) - Overlay not
  showing in flutter 3.7.0
- Fixed [#288](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/288) - Take in account
  view insets (such as keyboard)
- Fixed [#334](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/334) - Move code line
  to resolve no context issue
- Add PR title validation workflow

## [2.0.0+1]

- Fixed [#237](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/261) - Feature added to
  enable/disable default gesture of ShowcaseView child using `disableDefaultTargetGestures`
  parameter
- Fixed [#206](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/206) - getLeft and
  getRight return wrong result when in middle with a little offset
- Fixed issue of duplicate key found in example.
- Fixed [#253](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/253) - Add TextAlign
  attribute for title and description
- `pull_request_template.md.` file updated with proper document
- `CONTRIBUTING.md` file updated with proper document
- Fixed [#268](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/268) - Added smooth
  scale transition when tooltip appear on the screen
- Updated parameter name of `ShowCaseWidget` and `Showcase` class

## [1.1.8]

- Fixed [#237](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/237) - Feature added to
  enable/disable overlay click using `disableBarrierInteraction` parameters
- ToolTip BorderRadius setting support

## [1.1.7]

- Fixed [#235](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/235) - 1.1.6 scrolling
  behavior in PageView.
- Fixed [#242](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/242) - Error when
  display showcase on FloatingActionBar inside a TabBar (with more than 1 tab).

## [1.1.6]

- Fixed [#62](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/62) - While using
  ShowCase widget, not scrolling to respective widget when it's not visible.
- Fixed [#131](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/131) - Support of other
  gestures onTargetLongPress and onTargetDoubleTap
- Fixed [#140](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/140) - disableAnimation
  at ShowcaseWidget level
- Fixed [#71](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/71) - Highlight Not
  working when widget is not visible on screen
- Add flutter 3.0 support.

## [1.1.5]

- Fixed [#173](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/173) - showArrow not
  working
- Fixed [#150](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/150) - Add condition
  for determine state is active
- Fixed [#121](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/121) -
  SlideTransition widget in tooltip_widget.dart is constantly rebuilding even after the showcasing
  is supposed to have stopped
- Fixed [#152](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/152) - Calculation of
  tooltip position
- Fixed [#182](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/182) - Not providing
  blurValue causes Exception: Please provide ShowCaseView context
- Fixed [#162](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/162) - Add feature to
  move back
- Fixed [#181](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/181) - Add feature to
  go to previous item

## [1.1.4]

- Add glassmorphism effect in showcase background.
- Fixed [#166](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/166) - shapeBorder need
  to be more customisable
- Fixed [#163](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/163) - Null check
  operator used on a null value

## [1.1.3]

- Fixed [#158](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/158) - Arrow animation
  is not synchronized with tooltip

## [1.1.2]

- Fixed [#78](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/78) - Exception:
  BoxConstraints has NaN values #78
- Fixed [#139](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/139) - Weird position
  #139
- Fixed [#138](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/138) - show Unhandled
  Exception: Null check operator used on a null value error

## [1.1.1]

- Fixed [#92](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/92) - Showcase in
  ReorderableListView show at incorrect position
- License update from BSD 2-Clause "Simplified" to MIT

## [1.1.0]

- Fixed [#103](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/103) - add overlay
  padding.
- Fixed [#105](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/105) - showcase not
  showing text in one line even if it is not so big.
- Fixed [#56](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/56) - Landscape mode
  issue
- Fixed [#86](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/86) - Showcase isn't
  rendering responsively

## [1.0.0]

- Fixed [#95](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/95) - Migrated to null
  safety.
- Fixed [#74](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/74) - Long text
  description is hidden.
- Fixed [#76](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/76) - Overlay is not
  displayed properly on web.
- Fixed [#81](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/81) - Crash on hot
  reload.
- Fixed [#84](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/84) - Background dim
  does not work in some screens.
- Fixed [#90](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/90) - ListView Item
  Support.

## [0.1.6]

- [Feature #63](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/63) method callback
  after individual showcase start and end
- [Fix #57](https://github.com/SimformSolutionsPvtLtd/showcaseview/issues/57) Position of the
  Showcase.withWidget is different on iPhone 11
- [Feature #49](https://github.com/SimformSolutionsPvtLtd/showcaseview/pull/49) Add autoplay tooltip
  on showcase view plugin.

## [0.1.5]

- Refactor usage of deprecated methods
- Add support for `disableAnimation` option.

## [0.1.4]

- Added onFinish method [#17](https://github.com/simformsolutions/showcaseview/issues/17).

## [0.1.3]

- Feature [#10](https://github.com/simformsolutions/showcaseview/issues/10) - Updated syntax to pass
  new context to ShowCaseWidget
  Added onTargetTap callback feature.

## [0.1.2]

- Fixed issue [#6](https://github.com/simformsolutions/showcaseview/issues/6).

## [0.1.1]

- Fixed maintenance issues.

## [0.1.0]

- Initial release on 22nd August, 2019.
