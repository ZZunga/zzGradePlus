import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

class zzGradePlusApp extends Application.AppBase {
    private var _view as zzGradePlusView?;

    const APP_VERSION = "1.0.4";

    function initialize() { AppBase.initialize(); }

    function getInitialView() as [WatchUi.Views] or [WatchUi.Views, WatchUi.InputDelegates] {
        // 업데이트한 기기의 설정 화면에도 새 버전이 보이게 덮어쓴다
        if (Application.Properties.getValue("appVersion") != APP_VERSION) {
            Application.Properties.setValue("appVersion", APP_VERSION);
        }
        _view = new zzGradePlusView();
        return [_view];
    }

    // 기기가 주간 <-> 야간으로 바뀔 때 (API 4.1.2 이상)
    function onNightModeChanged() as Void {
        if (_view != null) { _view.readNightMode(); }
        WatchUi.requestUpdate();
    }

    function onSettingsChanged() as Void {
        if (_view != null) { _view.readSettings(); }
        WatchUi.requestUpdate();
    }
}
