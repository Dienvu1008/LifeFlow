#include "flutter_window.h"

#include <optional>

#include <flutter/standard_method_codec.h>

#include "flutter/generated_plugin_registrant.h"

namespace {

// An icon from PNG bytes (Vista+ icons may hold PNG data); nullptr on failure.
HICON IconFromPng(const std::vector<uint8_t>& png) {
  if (png.empty()) return nullptr;
  return CreateIconFromResourceEx(const_cast<PBYTE>(png.data()),
                                  static_cast<DWORD>(png.size()), TRUE,
                                  0x00030000, 0, 0, LR_DEFAULTCOLOR);
}

const std::vector<uint8_t>* BytesAt(const flutter::EncodableMap& map,
                                    const char* key) {
  auto it = map.find(flutter::EncodableValue(key));
  if (it == map.end()) return nullptr;
  return std::get_if<std::vector<uint8_t>>(&it->second);
}

}  // namespace

FlutterWindow::FlutterWindow(const flutter::DartProject& project)
    : project_(project) {}

FlutterWindow::~FlutterWindow() {}

bool FlutterWindow::OnCreate() {
  if (!Win32Window::OnCreate()) {
    return false;
  }

  RECT frame = GetClientArea();

  // The size here must match the window dimensions to avoid unnecessary surface
  // creation / destruction in the startup path.
  flutter_controller_ = std::make_unique<flutter::FlutterViewController>(
      frame.right - frame.left, frame.bottom - frame.top, project_);
  // Ensure that basic setup of the controller was successful.
  if (!flutter_controller_->engine() || !flutter_controller_->view()) {
    return false;
  }
  RegisterPlugins(flutter_controller_->engine());
  icon_channel_ = std::make_unique<flutter::MethodChannel<flutter::EncodableValue>>(
      flutter_controller_->engine()->messenger(), "app.lifeflow/window_icon",
      &flutter::StandardMethodCodec::GetInstance());
  icon_channel_->SetMethodCallHandler(
      [this](const flutter::MethodCall<flutter::EncodableValue>& call,
             std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result) {
        if (call.method_name() != "set") {
          result->NotImplemented();
          return;
        }
        const auto* args = std::get_if<flutter::EncodableMap>(call.arguments());
        const auto* small_png = args ? BytesAt(*args, "small") : nullptr;
        const auto* big_png = args ? BytesAt(*args, "big") : nullptr;
        if (!small_png || !big_png) {
          result->Error("bad_args", "expected {small, big} PNG bytes");
          return;
        }
        SetWindowIcons(*small_png, *big_png);
        result->Success();
      });
  SetChildContent(flutter_controller_->view()->GetNativeWindow());

  flutter_controller_->engine()->SetNextFrameCallback([&]() {
    this->Show();
  });

  // Flutter can complete the first frame before the "show window" callback is
  // registered. The following call ensures a frame is pending to ensure the
  // window is shown. It is a no-op if the first frame hasn't completed yet.
  flutter_controller_->ForceRedraw();

  return true;
}

void FlutterWindow::SetWindowIcons(const std::vector<uint8_t>& small_png,
                                   const std::vector<uint8_t>& big_png) {
  HICON small_icon = IconFromPng(small_png);
  HICON big_icon = IconFromPng(big_png);
  if (!small_icon || !big_icon) {
    if (small_icon) DestroyIcon(small_icon);
    if (big_icon) DestroyIcon(big_icon);
    return;  // keep the current icons
  }
  HWND hwnd = GetHandle();
  SendMessage(hwnd, WM_SETICON, ICON_SMALL, reinterpret_cast<LPARAM>(small_icon));
  SendMessage(hwnd, WM_SETICON, ICON_BIG, reinterpret_cast<LPARAM>(big_icon));
  DestroyWindowIcons();  // the previous ones, no longer in use
  small_icon_ = small_icon;
  big_icon_ = big_icon;
}

void FlutterWindow::DestroyWindowIcons() {
  if (small_icon_) DestroyIcon(small_icon_);
  if (big_icon_) DestroyIcon(big_icon_);
  small_icon_ = nullptr;
  big_icon_ = nullptr;
}

void FlutterWindow::OnDestroy() {
  icon_channel_ = nullptr;
  // The window is going away; its class icon (app_icon.ico) is not ours.
  DestroyWindowIcons();
  if (flutter_controller_) {
    flutter_controller_ = nullptr;
  }

  Win32Window::OnDestroy();
}

LRESULT
FlutterWindow::MessageHandler(HWND hwnd, UINT const message,
                              WPARAM const wparam,
                              LPARAM const lparam) noexcept {
  // Give Flutter, including plugins, an opportunity to handle window messages.
  if (flutter_controller_) {
    std::optional<LRESULT> result =
        flutter_controller_->HandleTopLevelWindowProc(hwnd, message, wparam,
                                                      lparam);
    if (result) {
      return *result;
    }
  }

  switch (message) {
    case WM_FONTCHANGE:
      flutter_controller_->engine()->ReloadSystemFonts();
      break;
  }

  return Win32Window::MessageHandler(hwnd, message, wparam, lparam);
}
