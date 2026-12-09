#include <android/NeuralNetworks.h>
#include <inttypes.h>
#include <stdio.h>

int main(void) {
  uint32_t count = 0;
  int status = ANeuralNetworks_getDeviceCount(&count);
  printf("device_count_status=%d device_count=%u\n", status, count);
  if (status != ANEURALNETWORKS_NO_ERROR) return 1;
  for (uint32_t i = 0; i < count; ++i) {
    ANeuralNetworksDevice* device = NULL;
    const char* name = NULL;
    const char* version = NULL;
    int32_t type = -1;
    int64_t feature_level = -1;
    status = ANeuralNetworks_getDevice(i, &device);
    if (status != ANEURALNETWORKS_NO_ERROR) {
      printf("index=%u get_device_error=%d\n", i, status);
      continue;
    }
    int name_status = ANeuralNetworksDevice_getName(device, &name);
    int type_status = ANeuralNetworksDevice_getType(device, &type);
    int version_status = ANeuralNetworksDevice_getVersion(device, &version);
    int level_status = ANeuralNetworksDevice_getFeatureLevel(device, &feature_level);
    printf("index=%u name=%s type=%d version=%s feature_level=%" PRId64
           " statuses=%d,%d,%d,%d\n", i, name ? name : "unavailable", type,
           version ? version : "unavailable", feature_level,
           name_status, type_status, version_status, level_status);
  }
  return 0;
}
