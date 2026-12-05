#ifndef RUNNER_FLUTTER_WINDOW_H_
#define RUNNER_FLUTTER_WINDOW_H_

#include <flutter/dart_project.h>
#include <flutter/flutter_view_controller.h>
#include <flutter/method_channel.h>
#include <flutter/encodable_value.h>

#include <memory>
#include <vector>

#include "win32_window.h"

// A window that does nothing but host a Flutter view.
class FlutterWindow : public Win32Window {
 public:
  // Creates a new FlutterWindow hosting a Flutter view running |project|.
  explicit FlutterWindow(const flutter::DartProject& project);
  virtual ~FlutterWindow();

 protected:
  // Win32Window:
  bool OnCreate() override;
  void OnDestroy() override;
  LRESULT MessageHandler(HWND window, UINT const message, WPARAM const wparam,
                         LPARAM const lparam) noexcept override;

 private:
  // The project to run.
  flutter::DartProject project_;

  // The Flutter instance hosted by this window.
  std::unique_ptr<flutter::FlutterViewController> flutter_controller_;

  // UX3 (ADR-0110): the live window icon. Dart (lib/app_icon/window_icon.dart)
  // sends PNGs each minute; the icons set with WM_SETICON are owned here.
  std::unique_ptr<flutter::MethodChannel<flutter::EncodableValue>> icon_channel_;
  HICON small_icon_ = nullptr;
  HICON big_icon_ = nullptr;
  void SetWindowIcons(const std::vector<uint8_t>& small_png,
                      const std::vector<uint8_t>& big_png);
  void DestroyWindowIcons();
};

#endif  // RUNNER_FLUTTER_WINDOW_H_
