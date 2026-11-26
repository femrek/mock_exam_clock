//
//  Generated file. Do not edit.
//

// clang-format off

#include "generated_plugin_registrant.h"

#include <audioplayers_windows/audioplayers_windows_plugin.h>
#include <objectbox_flutter_libs/objectbox_flutter_libs_plugin_c_api.h>

void RegisterPlugins(flutter::PluginRegistry* registry) {
  AudioplayersWindowsPluginRegisterWithRegistrar(
      registry->GetRegistrarForPlugin("AudioplayersWindowsPlugin"));
  ObjectboxFlutterLibsPluginCApiRegisterWithRegistrar(
      registry->GetRegistrarForPlugin("ObjectboxFlutterLibsPluginCApi"));
}
