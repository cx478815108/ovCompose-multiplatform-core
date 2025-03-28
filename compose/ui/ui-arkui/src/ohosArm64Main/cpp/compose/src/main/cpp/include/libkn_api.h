#ifndef KONAN_LIBKN_H
#define KONAN_LIBKN_H
#ifdef __cplusplus
extern "C" {
#endif
#ifdef __cplusplus
typedef bool            libkn_KBoolean;
#else
typedef _Bool           libkn_KBoolean;
#endif
typedef unsigned short     libkn_KChar;
typedef signed char        libkn_KByte;
typedef short              libkn_KShort;
typedef int                libkn_KInt;
typedef long long          libkn_KLong;
typedef unsigned char      libkn_KUByte;
typedef unsigned short     libkn_KUShort;
typedef unsigned int       libkn_KUInt;
typedef unsigned long long libkn_KULong;
typedef float              libkn_KFloat;
typedef double             libkn_KDouble;
typedef float __attribute__ ((__vector_size__ (16))) libkn_KVector128;
typedef void*              libkn_KNativePtr;
struct libkn_KType;
typedef struct libkn_KType libkn_KType;

typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_kotlin_Byte;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_kotlin_Short;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_kotlin_Int;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_kotlin_Long;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_kotlin_Float;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_kotlin_Double;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_kotlin_Char;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_kotlin_Boolean;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_kotlin_Unit;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_kotlin_UByte;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_kotlin_UShort;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_kotlin_UInt;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_kotlin_ULong;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_androidx_compose_runtime_ProvidableCompositionLocal;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tencent_compose_ui_arkui_ArkViewController;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tencent_compose_ui_interop_Context;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_kotlin_Any;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_kotlin_reflect_KProperty;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tencent_compose_ui_interop_InterfaceOrientation;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tencent_compose_ui_interop_InterfaceOrientation_Portrait;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tencent_compose_ui_interop_InterfaceOrientation_PortraitUpsideDown;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tencent_compose_ui_interop_InterfaceOrientation_LandscapeLeft;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tencent_compose_ui_interop_InterfaceOrientation_LandscapeRight;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tencent_compose_ui_interop_UIContext;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tencent_compose_ui_platform_ClipboardProxy;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tencent_compose_ui_platform_OhosTextToolbar;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_androidx_compose_ui_platform_TextToolbarStatus;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_androidx_compose_ui_geometry_Rect;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_kotlin_Function0;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tencent_compose_ui_platform_TextToolbarActionCallback;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tencent_compose_ui_window_ToolbarActionItem;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_kotlin_collections_MutableList;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tencent_compose_ui_platform_TextToolbarActionItem;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tencent_compose_ui_platform_TextToolbarActionItem_Copy;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tencent_compose_ui_platform_TextToolbarActionItem_Paste;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tencent_compose_ui_platform_TextToolbarActionItem_Cut;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tencent_compose_ui_platform_TextToolbarActionItem_SelectAll;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tencent_compose_ui_scene_ComposeSceneRender;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_kotlin_Function2;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tencent_compose_ui_window_ComposeArkViewControllerConfiguration;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tencent_compose_ui_window_OverlayToolbarDelegate;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tencent_compose_ui_window_ToolbarActionCallback;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tencent_harmony_Environment;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tencent_harmony_Environment_Companion;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tencent_harmony_Log;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_kotlin_Function3;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_kotlin_Throwable;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tencent_tmm_kotlin_stdblit_platform_ext_UUIDCache;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tencent_tmm_kotlin_stdblit_platform_ext_UUIDCache_Companion;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tmm_compose_dispatcher_AsyncWorkDispatcher;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_kotlinx_coroutines_MainCoroutineDispatcher;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_kotlin_coroutines_CoroutineContext;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_kotlinx_coroutines_Runnable;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_kotlin_ByteArray;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tmm_examples_DropdownItem;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tmm_examples_fallingballs_Game;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_androidx_compose_runtime_snapshots_SnapshotStateList;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tmm_examples_fallingballs_PieceData;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tmm_examples_visualeffects_DoubleRocket;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tmm_examples_visualeffects_Particle;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_kotlin_Array;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tmm_examples_visualeffects_Rocket;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tmm_examples_visualeffects_SnowFlake;
typedef struct {
  libkn_KNativePtr pinned;
} libkn_kref_com_tmm_examples_visualeffects_Star;

extern void androidx_compose_ui_arkui_ArkUIViewController_aboutToAppear(void* controllerRef);
extern void androidx_compose_ui_arkui_ArkUIViewController_aboutToDisappear(void* controllerRef);
extern void androidx_compose_ui_arkui_ArkUIViewController_cancelSyncRefresh(void* controllerRef, libkn_KInt refreshId);
extern void androidx_compose_ui_arkui_ArkUIViewController_dispatchHoverEvent(void* controllerRef);
extern void androidx_compose_ui_arkui_ArkUIViewController_dispatchMouseEvent(void* controllerRef);
extern libkn_KBoolean androidx_compose_ui_arkui_ArkUIViewController_dispatchTouchEvent(void* controllerRef, void* nativeTouchEvent, libkn_KBoolean ignoreInteropView);
extern const char* androidx_compose_ui_arkui_ArkUIViewController_getId(void* controllerRef);
extern void* androidx_compose_ui_arkui_ArkUIViewController_getXComponentRender(void* controllerRef);
extern void androidx_compose_ui_arkui_ArkUIViewController_keyboardWillHide(void* controllerRef);
extern void androidx_compose_ui_arkui_ArkUIViewController_keyboardWillShow(void* controllerRef, libkn_KFloat keyboardHeight);
extern libkn_KBoolean androidx_compose_ui_arkui_ArkUIViewController_onBackPress(void* controllerRef);
extern void androidx_compose_ui_arkui_ArkUIViewController_onFinalize(void* controllerRef);
extern void androidx_compose_ui_arkui_ArkUIViewController_onFocusEvent(void* controllerRef);
extern void androidx_compose_ui_arkui_ArkUIViewController_onFrame(void* controllerRef, libkn_KLong timestamp, libkn_KLong targetTimestamp);
extern void androidx_compose_ui_arkui_ArkUIViewController_onKeyEvent(void* controllerRef);
extern void androidx_compose_ui_arkui_ArkUIViewController_onPageHide(void* controllerRef);
extern void androidx_compose_ui_arkui_ArkUIViewController_onPageShow(void* controllerRef);
extern void androidx_compose_ui_arkui_ArkUIViewController_onSurfaceChanged(void* controllerRef, libkn_KInt width, libkn_KInt height);
extern void androidx_compose_ui_arkui_ArkUIViewController_onSurfaceCreated(void* controllerRef, libkn_KInt width, libkn_KInt height);
extern void androidx_compose_ui_arkui_ArkUIViewController_onSurfaceDestroyed(void* controllerRef);
extern void androidx_compose_ui_arkui_ArkUIViewController_onSurfaceHide(void* controllerRef);
extern void androidx_compose_ui_arkui_ArkUIViewController_onSurfaceShow(void* controllerRef);
extern libkn_KInt androidx_compose_ui_arkui_ArkUIViewController_requestSyncRefresh(void* controllerRef);
extern const char* androidx_compose_ui_arkui_ArkUIViewController_sendMessage(void* controllerRef, const char* type, const char* message);
extern void androidx_compose_ui_arkui_ArkUIViewController_setContext(void* controllerRef, void* context);
extern void androidx_compose_ui_arkui_ArkUIViewController_setEnv(void* controllerRef, void* env);
extern void androidx_compose_ui_arkui_ArkUIViewController_setId(void* controllerRef, const char* id);
extern void androidx_compose_ui_arkui_ArkUIViewController_setMessenger(void* controllerRef, void* messenger);
extern void androidx_compose_ui_arkui_ArkUIViewController_setRootView(void* controllerRef, void* backRootView, void* foreRootView, void* touchableRootView);
extern void androidx_compose_ui_arkui_ArkUIViewController_setUIContext(void* controllerRef, void* uiContext);
extern void androidx_compose_ui_arkui_ArkUIViewController_setXComponentRender(void* controllerRef, void* render);
extern void androidx_compose_ui_arkui_init(void* env, void* exports);
extern void androidx_compose_ui_arkui_ArkViewController_aboutToAppear(void* controllerPtr);
extern void androidx_compose_ui_arkui_ArkViewController_aboutToDisappear(void* controllerPtr);
extern void androidx_compose_ui_arkui_ArkViewController_dispatchHoverEvent(void* controllerPtr);
extern void androidx_compose_ui_arkui_ArkViewController_dispatchMouseEvent(void* controllerPtr);
extern libkn_KBoolean androidx_compose_ui_arkui_ArkViewController_dispatchTouchEvent(void* controllerPtr, void* nativeTouchEvent, libkn_KBoolean ignoreInteropView);
extern const char* androidx_compose_ui_arkui_ArkViewController_getId(void* controllerPtr);
extern void* androidx_compose_ui_arkui_ArkViewController_getXComponentRender(void* controllerPtr);
extern void androidx_compose_ui_arkui_ArkViewController_keyboardWillHide(void* controllerPtr);
extern void androidx_compose_ui_arkui_ArkViewController_keyboardWillShow(void* controllerPtr, libkn_KFloat keyboardHeight);
extern libkn_KBoolean androidx_compose_ui_arkui_ArkViewController_onBackPress(void* controllerPtr);
extern void androidx_compose_ui_arkui_ArkViewController_onFinalize(void* controllerPtr);
extern void androidx_compose_ui_arkui_ArkViewController_onFocusEvent(void* controllerPtr);
extern void androidx_compose_ui_arkui_ArkViewController_onFrame(void* controllerPtr, libkn_KLong timestamp, libkn_KLong targetTimestamp);
extern void androidx_compose_ui_arkui_ArkViewController_onKeyEvent(void* controllerPtr);
extern void androidx_compose_ui_arkui_ArkViewController_onPageHide(void* controllerPtr);
extern void androidx_compose_ui_arkui_ArkViewController_onPageShow(void* controllerPtr);
extern void androidx_compose_ui_arkui_ArkViewController_onSurfaceChanged(void* controllerPtr, libkn_KInt width, libkn_KInt height);
extern void androidx_compose_ui_arkui_ArkViewController_onSurfaceCreated(void* controllerPtr, libkn_KInt width, libkn_KInt height);
extern void androidx_compose_ui_arkui_ArkViewController_onSurfaceDestroyed(void* controllerPtr);
extern void androidx_compose_ui_arkui_ArkViewController_onSurfaceHide(void* controllerPtr);
extern void androidx_compose_ui_arkui_ArkViewController_onSurfaceShow(void* controllerPtr);
extern void androidx_compose_ui_arkui_ArkViewController_setContext(void* controllerPtr, void* context);
extern void androidx_compose_ui_arkui_ArkViewController_setEnv(void* controllerPtr, void* env);
extern void androidx_compose_ui_arkui_ArkViewController_setId(void* controllerPtr, const char* id);
extern void androidx_compose_ui_arkui_ArkViewController_setRootView(void* controllerPtr, void* backRootView, void* foreRootView, void* touchableRootView);
extern void androidx_compose_ui_arkui_ArkViewController_setUIContext(void* controllerPtr, void* uiContext);
extern void androidx_compose_ui_arkui_ArkViewController_setXComponentRender(void* controllerPtr, void* render);
extern void com_tencent_tmm_knoi_initEnv(void* env, void* value, libkn_KBoolean debug);
extern void com_tencent_tmm_knoi_initBridge();
extern void test_2();
extern void* ComposeControllerCreate(void* env, void* jsArkUIRootView);
extern void ComposeControllerDidReceiveRenderNodeDraw(void* controllerPtr);
extern void ComposeControllerDispose(void* controllerPtr);
extern void ComposeControllerInitContent(void* controllerPtr);
extern libkn_KBoolean ComposeControllerSendPointerEvent(void* controllerPtr, void* nativeTouchEvent, libkn_KBoolean ignoreInteropView);
extern void ComposeControllerSetLogEnabled(libkn_KBoolean isEnabled);
extern void ComposeControllerSetSize(void* controllerPtr, libkn_KInt componentWidth, libkn_KInt componentHeight);
extern void* createExamplesArkUIViewController(void* env);
extern void* createExamplesArkUIViewControllerWrapped(void* env);

typedef struct {
  /* Service functions. */
  void (*DisposeStablePointer)(libkn_KNativePtr ptr);
  void (*DisposeString)(const char* string);
  libkn_KBoolean (*IsInstance)(libkn_KNativePtr ref, const libkn_KType* type);
  libkn_kref_kotlin_Byte (*createNullableByte)(libkn_KByte);
  libkn_KByte (*getNonNullValueOfByte)(libkn_kref_kotlin_Byte);
  libkn_kref_kotlin_Short (*createNullableShort)(libkn_KShort);
  libkn_KShort (*getNonNullValueOfShort)(libkn_kref_kotlin_Short);
  libkn_kref_kotlin_Int (*createNullableInt)(libkn_KInt);
  libkn_KInt (*getNonNullValueOfInt)(libkn_kref_kotlin_Int);
  libkn_kref_kotlin_Long (*createNullableLong)(libkn_KLong);
  libkn_KLong (*getNonNullValueOfLong)(libkn_kref_kotlin_Long);
  libkn_kref_kotlin_Float (*createNullableFloat)(libkn_KFloat);
  libkn_KFloat (*getNonNullValueOfFloat)(libkn_kref_kotlin_Float);
  libkn_kref_kotlin_Double (*createNullableDouble)(libkn_KDouble);
  libkn_KDouble (*getNonNullValueOfDouble)(libkn_kref_kotlin_Double);
  libkn_kref_kotlin_Char (*createNullableChar)(libkn_KChar);
  libkn_KChar (*getNonNullValueOfChar)(libkn_kref_kotlin_Char);
  libkn_kref_kotlin_Boolean (*createNullableBoolean)(libkn_KBoolean);
  libkn_KBoolean (*getNonNullValueOfBoolean)(libkn_kref_kotlin_Boolean);
  libkn_kref_kotlin_Unit (*createNullableUnit)(void);
  libkn_kref_kotlin_UByte (*createNullableUByte)(libkn_KUByte);
  libkn_KUByte (*getNonNullValueOfUByte)(libkn_kref_kotlin_UByte);
  libkn_kref_kotlin_UShort (*createNullableUShort)(libkn_KUShort);
  libkn_KUShort (*getNonNullValueOfUShort)(libkn_kref_kotlin_UShort);
  libkn_kref_kotlin_UInt (*createNullableUInt)(libkn_KUInt);
  libkn_KUInt (*getNonNullValueOfUInt)(libkn_kref_kotlin_UInt);
  libkn_kref_kotlin_ULong (*createNullableULong)(libkn_KULong);
  libkn_KULong (*getNonNullValueOfULong)(libkn_kref_kotlin_ULong);

  /* User functions. */
  struct {
    struct {
      struct {
        struct {
          struct {
            struct {
              struct {
                void (*_Export_ArkUIViewController_aboutToAppear)(void* controllerRef);
                void (*_Export_ArkUIViewController_aboutToDisappear)(void* controllerRef);
                void (*_Export_ArkUIViewController_cancelSyncRefresh)(void* controllerRef, libkn_KInt refreshId);
                void (*_Export_ArkUIViewController_dispatchHoverEvent)(void* controllerRef);
                void (*_Export_ArkUIViewController_dispatchMouseEvent)(void* controllerRef);
                libkn_KBoolean (*_Export_ArkUIViewController_dispatchTouchEvent)(void* controllerRef, void* nativeTouchEvent, libkn_KBoolean ignoreInteropView);
                const char* (*_Export_ArkUIViewController_getId)(void* controllerRef);
                void* (*_Export_ArkUIViewController_getXComponentRender)(void* controllerRef);
                void (*_Export_ArkUIViewController_keyboardWillHide)(void* controllerRef);
                void (*_Export_ArkUIViewController_keyboardWillShow)(void* controllerRef, libkn_KFloat keyboardHeight);
                libkn_KBoolean (*_Export_ArkUIViewController_onBackPress)(void* controllerRef);
                void (*_Export_ArkUIViewController_onFinalize)(void* controllerRef);
                void (*_Export_ArkUIViewController_onFocusEvent)(void* controllerRef);
                void (*_Export_ArkUIViewController_onFrame)(void* controllerRef, libkn_KLong timestamp, libkn_KLong targetTimestamp);
                void (*_Export_ArkUIViewController_onKeyEvent)(void* controllerRef);
                void (*_Export_ArkUIViewController_onPageHide)(void* controllerRef);
                void (*_Export_ArkUIViewController_onPageShow)(void* controllerRef);
                void (*_Export_ArkUIViewController_onSurfaceChanged)(void* controllerRef, libkn_KInt width, libkn_KInt height);
                void (*_Export_ArkUIViewController_onSurfaceCreated)(void* controllerRef, libkn_KInt width, libkn_KInt height);
                void (*_Export_ArkUIViewController_onSurfaceDestroyed)(void* controllerRef);
                void (*_Export_ArkUIViewController_onSurfaceHide)(void* controllerRef);
                void (*_Export_ArkUIViewController_onSurfaceShow)(void* controllerRef);
                libkn_KInt (*_Export_ArkUIViewController_requestSyncRefresh)(void* controllerRef);
                const char* (*_Export_ArkUIViewController_sendMessage)(void* controllerRef, const char* type, const char* message);
                void (*_Export_ArkUIViewController_setContext)(void* controllerRef, void* context);
                void (*_Export_ArkUIViewController_setEnv)(void* controllerRef, void* env);
                void (*_Export_ArkUIViewController_setId)(void* controllerRef, const char* id);
                void (*_Export_ArkUIViewController_setMessenger)(void* controllerRef, void* messenger);
                void (*_Export_ArkUIViewController_setRootView)(void* controllerRef, void* backRootView, void* foreRootView, void* touchableRootView);
                void (*_Export_ArkUIViewController_setUIContext)(void* controllerRef, void* uiContext);
                void (*_Export_ArkUIViewController_setXComponentRender)(void* controllerRef, void* render);
                void (*_Export_ArkUIViewInitializer_init)(void* env, void* exports);
              } arkui;
            } ui;
          } export_;
        } compose;
      } androidx;
      struct {
        struct {
          struct {
            libkn_kref_androidx_compose_runtime_ProvidableCompositionLocal (*get_LocalLifecycleOwner)();
          } lifecycle;
        } support;
        struct {
          struct {
            struct {
              struct {
                struct {
                  libkn_KType* (*_type)(void);
                  void (*aboutToAppear)(libkn_kref_com_tencent_compose_ui_arkui_ArkViewController thiz);
                  void (*aboutToDisappear)(libkn_kref_com_tencent_compose_ui_arkui_ArkViewController thiz);
                  void (*dispatchHoverEvent)(libkn_kref_com_tencent_compose_ui_arkui_ArkViewController thiz);
                  void (*dispatchMouseEvent)(libkn_kref_com_tencent_compose_ui_arkui_ArkViewController thiz);
                  libkn_KBoolean (*dispatchTouchEvent)(libkn_kref_com_tencent_compose_ui_arkui_ArkViewController thiz, void* nativeTouchEvent, libkn_KBoolean ignoreInteropView);
                  void (*invalidate)(libkn_kref_com_tencent_compose_ui_arkui_ArkViewController thiz);
                  void (*keyboardWillHide)(libkn_kref_com_tencent_compose_ui_arkui_ArkViewController thiz);
                  void (*keyboardWillShow)(libkn_kref_com_tencent_compose_ui_arkui_ArkViewController thiz, libkn_KFloat keyboardHeight);
                  libkn_KBoolean (*onBackPress)(libkn_kref_com_tencent_compose_ui_arkui_ArkViewController thiz);
                  void (*onDraw)(libkn_kref_com_tencent_compose_ui_arkui_ArkViewController thiz, libkn_KLong timestamp, libkn_KLong targetTimestamp);
                  void (*onFinalize)(libkn_kref_com_tencent_compose_ui_arkui_ArkViewController thiz);
                  void (*onFocusEvent)(libkn_kref_com_tencent_compose_ui_arkui_ArkViewController thiz);
                  void (*onFrame)(libkn_kref_com_tencent_compose_ui_arkui_ArkViewController thiz, libkn_KLong timestamp, libkn_KLong targetTimestamp);
                  void (*onKeyEvent)(libkn_kref_com_tencent_compose_ui_arkui_ArkViewController thiz);
                  void (*onPageHide)(libkn_kref_com_tencent_compose_ui_arkui_ArkViewController thiz);
                  void (*onPageShow)(libkn_kref_com_tencent_compose_ui_arkui_ArkViewController thiz);
                  void (*onSurfaceChanged)(libkn_kref_com_tencent_compose_ui_arkui_ArkViewController thiz, libkn_KInt width, libkn_KInt height);
                  void (*onSurfaceCreated)(libkn_kref_com_tencent_compose_ui_arkui_ArkViewController thiz, libkn_KInt width, libkn_KInt height);
                  void (*onSurfaceDestroyed)(libkn_kref_com_tencent_compose_ui_arkui_ArkViewController thiz);
                  void (*onSurfaceHide)(libkn_kref_com_tencent_compose_ui_arkui_ArkViewController thiz);
                  void (*onSurfaceShow)(libkn_kref_com_tencent_compose_ui_arkui_ArkViewController thiz);
                } ArkViewController;
                void (*_ArkViewController_aboutToAppear)(void* controllerPtr);
                void (*_ArkViewController_aboutToDisappear)(void* controllerPtr);
                void (*_ArkViewController_dispatchHoverEvent)(void* controllerPtr);
                void (*_ArkViewController_dispatchMouseEvent)(void* controllerPtr);
                libkn_KBoolean (*_ArkViewController_dispatchTouchEvent)(void* controllerPtr, void* nativeTouchEvent, libkn_KBoolean ignoreInteropView);
                const char* (*_ArkViewController_getId)(void* controllerPtr);
                void* (*_ArkViewController_getXComponentRender)(void* controllerPtr);
                void (*_ArkViewController_keyboardWillHide)(void* controllerPtr);
                void (*_ArkViewController_keyboardWillShow)(void* controllerPtr, libkn_KFloat keyboardHeight);
                libkn_KBoolean (*_ArkViewController_onBackPress)(void* controllerPtr);
                void (*_ArkViewController_onFinalize)(void* controllerPtr);
                void (*_ArkViewController_onFocusEvent)(void* controllerPtr);
                void (*_ArkViewController_onFrame)(void* controllerPtr, libkn_KLong timestamp, libkn_KLong targetTimestamp);
                void (*_ArkViewController_onKeyEvent)(void* controllerPtr);
                void (*_ArkViewController_onPageHide)(void* controllerPtr);
                void (*_ArkViewController_onPageShow)(void* controllerPtr);
                void (*_ArkViewController_onSurfaceChanged)(void* controllerPtr, libkn_KInt width, libkn_KInt height);
                void (*_ArkViewController_onSurfaceCreated)(void* controllerPtr, libkn_KInt width, libkn_KInt height);
                void (*_ArkViewController_onSurfaceDestroyed)(void* controllerPtr);
                void (*_ArkViewController_onSurfaceHide)(void* controllerPtr);
                void (*_ArkViewController_onSurfaceShow)(void* controllerPtr);
                void (*_ArkViewController_setContext)(void* controllerPtr, void* context);
                void (*_ArkViewController_setEnv)(void* controllerPtr, void* env);
                void (*_ArkViewController_setId)(void* controllerPtr, const char* id);
                void (*_ArkViewController_setRootView)(void* controllerPtr, void* backRootView, void* foreRootView, void* touchableRootView);
                void (*_ArkViewController_setUIContext)(void* controllerPtr, void* uiContext);
                void (*_ArkViewController_setXComponentRender)(void* controllerPtr, void* render);
              } arkui;
              struct {
                struct {
                  libkn_KType* (*_type)(void);
                  void (*dispose)(libkn_kref_com_tencent_compose_ui_interop_Context thiz);
                  void* (*getValue)(libkn_kref_com_tencent_compose_ui_interop_Context thiz, libkn_kref_kotlin_Any thisRef, libkn_kref_kotlin_reflect_KProperty property);
                } Context;
                struct {
                  struct {
                    libkn_kref_com_tencent_compose_ui_interop_InterfaceOrientation (*get)(); /* enum entry for Portrait. */
                  } Portrait;
                  struct {
                    libkn_kref_com_tencent_compose_ui_interop_InterfaceOrientation (*get)(); /* enum entry for PortraitUpsideDown. */
                  } PortraitUpsideDown;
                  struct {
                    libkn_kref_com_tencent_compose_ui_interop_InterfaceOrientation (*get)(); /* enum entry for LandscapeLeft. */
                  } LandscapeLeft;
                  struct {
                    libkn_kref_com_tencent_compose_ui_interop_InterfaceOrientation (*get)(); /* enum entry for LandscapeRight. */
                  } LandscapeRight;
                  libkn_KType* (*_type)(void);
                } InterfaceOrientation;
                struct {
                  libkn_KType* (*_type)(void);
                  void (*dispose)(libkn_kref_com_tencent_compose_ui_interop_UIContext thiz);
                  void* (*getValue)(libkn_kref_com_tencent_compose_ui_interop_UIContext thiz, libkn_kref_kotlin_Any thisRef, libkn_kref_kotlin_reflect_KProperty property);
                } UIContext;
                libkn_kref_androidx_compose_runtime_ProvidableCompositionLocal (*get_LocalArkViewController)();
                libkn_kref_androidx_compose_runtime_ProvidableCompositionLocal (*get_LocalContext)();
                libkn_kref_androidx_compose_runtime_ProvidableCompositionLocal (*get_LocalInterfaceOrientation)();
                libkn_kref_androidx_compose_runtime_ProvidableCompositionLocal (*get_LocalLifecycleOwner)();
                libkn_kref_androidx_compose_runtime_ProvidableCompositionLocal (*get_LocalNapiEnv)();
                libkn_kref_androidx_compose_runtime_ProvidableCompositionLocal (*get_LocalUIContext)();
              } interop;
              struct {
                struct {
                  libkn_KType* (*_type)(void);
                  libkn_kref_com_tencent_compose_ui_platform_ClipboardProxy (*ClipboardProxy)();
                  const char* (*getText)(libkn_kref_com_tencent_compose_ui_platform_ClipboardProxy thiz);
                  libkn_KBoolean (*hasText)(libkn_kref_com_tencent_compose_ui_platform_ClipboardProxy thiz);
                  void (*setText)(libkn_kref_com_tencent_compose_ui_platform_ClipboardProxy thiz, const char* text);
                } ClipboardProxy;
                struct {
                  libkn_KType* (*_type)(void);
                  libkn_kref_com_tencent_compose_ui_platform_OhosTextToolbar (*OhosTextToolbar)();
                  libkn_kref_androidx_compose_ui_platform_TextToolbarStatus (*get_status)(libkn_kref_com_tencent_compose_ui_platform_OhosTextToolbar thiz);
                  void (*set_status)(libkn_kref_com_tencent_compose_ui_platform_OhosTextToolbar thiz, libkn_kref_androidx_compose_ui_platform_TextToolbarStatus set);
                  void (*hide)(libkn_kref_com_tencent_compose_ui_platform_OhosTextToolbar thiz);
                  void (*showMenu)(libkn_kref_com_tencent_compose_ui_platform_OhosTextToolbar thiz, libkn_kref_androidx_compose_ui_geometry_Rect rect, libkn_kref_kotlin_Function0 onCopyRequested, libkn_kref_kotlin_Function0 onPasteRequested, libkn_kref_kotlin_Function0 onCutRequested, libkn_kref_kotlin_Function0 onSelectAllRequested);
                } OhosTextToolbar;
                struct {
                  libkn_KType* (*_type)(void);
                  libkn_kref_com_tencent_compose_ui_platform_TextToolbarActionCallback (*TextToolbarActionCallback)(libkn_kref_kotlin_Function0 onDismissRequest, libkn_kref_kotlin_Function0 onCopyRequested, libkn_kref_kotlin_Function0 onPasteRequested, libkn_kref_kotlin_Function0 onCutRequested, libkn_kref_kotlin_Function0 onSelectAllRequested);
                  libkn_kref_kotlin_Function0 (*get_onCopyRequested)(libkn_kref_com_tencent_compose_ui_platform_TextToolbarActionCallback thiz);
                  void (*set_onCopyRequested)(libkn_kref_com_tencent_compose_ui_platform_TextToolbarActionCallback thiz, libkn_kref_kotlin_Function0 set);
                  libkn_kref_kotlin_Function0 (*get_onCutRequested)(libkn_kref_com_tencent_compose_ui_platform_TextToolbarActionCallback thiz);
                  void (*set_onCutRequested)(libkn_kref_com_tencent_compose_ui_platform_TextToolbarActionCallback thiz, libkn_kref_kotlin_Function0 set);
                  libkn_kref_kotlin_Function0 (*get_onDismissRequest)(libkn_kref_com_tencent_compose_ui_platform_TextToolbarActionCallback thiz);
                  libkn_kref_kotlin_Function0 (*get_onPasteRequested)(libkn_kref_com_tencent_compose_ui_platform_TextToolbarActionCallback thiz);
                  void (*set_onPasteRequested)(libkn_kref_com_tencent_compose_ui_platform_TextToolbarActionCallback thiz, libkn_kref_kotlin_Function0 set);
                  libkn_kref_kotlin_Function0 (*get_onSelectAllRequested)(libkn_kref_com_tencent_compose_ui_platform_TextToolbarActionCallback thiz);
                  void (*set_onSelectAllRequested)(libkn_kref_com_tencent_compose_ui_platform_TextToolbarActionCallback thiz, libkn_kref_kotlin_Function0 set);
                  void (*onActionItemClicked)(libkn_kref_com_tencent_compose_ui_platform_TextToolbarActionCallback thiz, libkn_kref_com_tencent_compose_ui_window_ToolbarActionItem item);
                  void (*onCreateActionItems)(libkn_kref_com_tencent_compose_ui_platform_TextToolbarActionCallback thiz, libkn_kref_kotlin_collections_MutableList actionItems);
                } TextToolbarActionCallback;
                struct {
                  struct {
                    libkn_kref_com_tencent_compose_ui_platform_TextToolbarActionItem (*get)(); /* enum entry for Copy. */
                  } Copy;
                  struct {
                    libkn_kref_com_tencent_compose_ui_platform_TextToolbarActionItem (*get)(); /* enum entry for Paste. */
                  } Paste;
                  struct {
                    libkn_kref_com_tencent_compose_ui_platform_TextToolbarActionItem (*get)(); /* enum entry for Cut. */
                  } Cut;
                  struct {
                    libkn_kref_com_tencent_compose_ui_platform_TextToolbarActionItem (*get)(); /* enum entry for SelectAll. */
                  } SelectAll;
                  libkn_KType* (*_type)(void);
                  const char* (*get_title)(libkn_kref_com_tencent_compose_ui_platform_TextToolbarActionItem thiz);
                } TextToolbarActionItem;
              } platform;
              struct {
                struct {
                  libkn_KType* (*_type)(void);
                  libkn_kref_com_tencent_compose_ui_scene_ComposeSceneRender (*ComposeSceneRender)(libkn_kref_kotlin_Function2 onDraw);
                  libkn_kref_kotlin_Function2 (*get_onDraw)(libkn_kref_com_tencent_compose_ui_scene_ComposeSceneRender thiz);
                  void (*close)(libkn_kref_com_tencent_compose_ui_scene_ComposeSceneRender thiz);
                  void (*draw)(libkn_kref_com_tencent_compose_ui_scene_ComposeSceneRender thiz, libkn_KLong timestamp);
                  void (*drawByPictureRecorder)(libkn_kref_com_tencent_compose_ui_scene_ComposeSceneRender thiz, libkn_KLong timestamp);
                  void (*setSize)(libkn_kref_com_tencent_compose_ui_scene_ComposeSceneRender thiz, libkn_KInt width, libkn_KInt height);
                } ComposeSceneRender;
              } scene;
              struct {
                struct {
                  libkn_KType* (*_type)(void);
                  libkn_kref_com_tencent_compose_ui_window_ComposeArkViewControllerConfiguration (*ComposeArkViewControllerConfiguration)();
                } ComposeArkViewControllerConfiguration;
                struct {
                  libkn_KType* (*_type)(void);
                  libkn_kref_com_tencent_compose_ui_window_OverlayToolbarDelegate (*_instance)();
                  libkn_kref_com_tencent_compose_ui_window_ToolbarActionCallback (*get_actionCallback)(libkn_kref_com_tencent_compose_ui_window_OverlayToolbarDelegate thiz);
                  void (*set_actionCallback)(libkn_kref_com_tencent_compose_ui_window_OverlayToolbarDelegate thiz, libkn_kref_com_tencent_compose_ui_window_ToolbarActionCallback set);
                  void (*hide)(libkn_kref_com_tencent_compose_ui_window_OverlayToolbarDelegate thiz);
                  void (*show)(libkn_kref_com_tencent_compose_ui_window_OverlayToolbarDelegate thiz, libkn_kref_androidx_compose_ui_geometry_Rect rect, libkn_kref_com_tencent_compose_ui_window_ToolbarActionCallback actionCallback);
                } OverlayToolbarDelegate;
                struct {
                  libkn_KType* (*_type)(void);
                  libkn_kref_kotlin_Function0 (*get_onDismissRequest)(libkn_kref_com_tencent_compose_ui_window_ToolbarActionCallback thiz);
                  void (*onActionItemClicked)(libkn_kref_com_tencent_compose_ui_window_ToolbarActionCallback thiz, libkn_kref_com_tencent_compose_ui_window_ToolbarActionItem item);
                  void (*onCreateActionItems)(libkn_kref_com_tencent_compose_ui_window_ToolbarActionCallback thiz, libkn_kref_kotlin_collections_MutableList actionItems);
                } ToolbarActionCallback;
                struct {
                  libkn_KType* (*_type)(void);
                  const char* (*get_title)(libkn_kref_com_tencent_compose_ui_window_ToolbarActionItem thiz);
                } ToolbarActionItem;
              } window;
            } ui;
            void* (*createBackHandlerController)();
            void* (*createBouncingBallsAppController)();
            void* (*createExamplesController)();
            void* (*createFallingBallsController)();
            void* (*createHelloWorldController)();
          } compose;
          struct {
            struct {
              struct {
                libkn_KType* (*_type)(void);
                libkn_kref_com_tencent_harmony_Environment_Companion (*_instance)();
                void* (*get_current)(libkn_kref_com_tencent_harmony_Environment_Companion thiz);
                void (*init)(libkn_kref_com_tencent_harmony_Environment_Companion thiz, void* env);
                libkn_KBoolean (*isMainThread)(libkn_kref_com_tencent_harmony_Environment_Companion thiz);
              } Companion;
              libkn_KType* (*_type)(void);
              void* (*get_current)(libkn_kref_com_tencent_harmony_Environment thiz);
              libkn_KBoolean (*isMainThread)(libkn_kref_com_tencent_harmony_Environment thiz);
            } Environment;
            struct {
              libkn_KType* (*_type)(void);
              libkn_kref_com_tencent_harmony_Log (*_instance)();
              void (*d)(libkn_kref_com_tencent_harmony_Log thiz, const char* tag, const char* log);
              void (*e)(libkn_kref_com_tencent_harmony_Log thiz, const char* tag, const char* log);
              void (*w)(libkn_kref_com_tencent_harmony_Log thiz, const char* tag, const char* log);
            } Log;
          } harmony;
          struct {
            struct {
              struct {
                struct {
                  libkn_KLong (*currentNanoTime)();
                } utils;
              } sample;
            } compose;
            struct {
              void (*initBridge)();
              void (*initEnvExport)(void* env, void* value, libkn_KBoolean debug);
              void (*initialize)();
              void (*preInitEnv)(void* env, libkn_KBoolean debug);
            } knoi;
            struct {
              struct {
                struct {
                  libkn_KType* (*_type)(void);
                  libkn_kref_com_tencent_tmm_kotlin_stdblit_platform_ext_UUIDCache_Companion (*_instance)();
                  const char* (*getUUID)(libkn_kref_com_tencent_tmm_kotlin_stdblit_platform_ext_UUIDCache_Companion thiz, libkn_KLong address);
                } Companion;
                libkn_KType* (*_type)(void);
                libkn_kref_com_tencent_tmm_kotlin_stdblit_platform_ext_UUIDCache (*UUIDCache)();
              } UUIDCache;
              const char* (*get_TAG)();
              const char* (*get_UUID_UNKNOWN)();
              libkn_kref_kotlin_Function3 (*get_logProxy)();
              void (*set_logProxy)(libkn_kref_kotlin_Function3 set);
              void (*registerDefaultUnhandledExceptionHook)();
              void (*setLogProxy)(libkn_kref_kotlin_Function3 logImpl);
              void (*test)();
              void (*test5)();
              const char* (*getStackTraceForReport)(libkn_kref_kotlin_Throwable thiz);
              void (*printStacks)(libkn_kref_kotlin_Throwable thiz);
              const char* (*stacksToString)(libkn_kref_kotlin_Throwable thiz);
            } kotlin_stdblit_platform_ext;
          } tmm;
        } tencent;
        struct {
          struct {
            struct {
              struct {
                libkn_KType* (*_type)(void);
                libkn_kref_com_tmm_compose_dispatcher_AsyncWorkDispatcher (*AsyncWorkDispatcher)(libkn_KBoolean immediately);
                libkn_kref_kotlinx_coroutines_MainCoroutineDispatcher (*get_immediate)(libkn_kref_com_tmm_compose_dispatcher_AsyncWorkDispatcher thiz);
                void (*dispatch)(libkn_kref_com_tmm_compose_dispatcher_AsyncWorkDispatcher thiz, libkn_kref_kotlin_coroutines_CoroutineContext context, libkn_kref_kotlinx_coroutines_Runnable block);
                libkn_KBoolean (*isDispatchNeeded)(libkn_kref_com_tmm_compose_dispatcher_AsyncWorkDispatcher thiz, libkn_kref_kotlin_coroutines_CoroutineContext context);
              } AsyncWorkDispatcher;
            } dispatcher;
            void* (*composeControllerCreate)(void* env, void* jsArkUIRootView);
            void (*composeControllerDidReceiveRenderNodeDraw)(void* controllerPtr);
            void (*composeControllerDispose)(void* controllerPtr);
            void (*composeControllerInitContent)(void* controllerPtr);
            libkn_KBoolean (*composeControllerSendPointerEvent)(void* controllerPtr, void* nativeTouchEvent, libkn_KBoolean ignoreInteropView);
            void (*composeControllerSetLogEnabled)(libkn_KBoolean isEnabled);
            void (*composeControllerSetSize)(void* controllerPtr, libkn_KInt componentWidth, libkn_KInt componentHeight);
          } compose;
          struct {
            void (*initNativeResourceManager)(void* manager);
            libkn_kref_kotlin_ByteArray (*readFile)();
            libkn_KBoolean (*get_EnableLogger)();
            libkn_KLong (*calculatePiTime)();
            void (*testVsync)();
          } demo;
          struct {
            struct {
              libkn_KType* (*_type)(void);
              libkn_kref_com_tmm_examples_DropdownItem (*DropdownItem)(const char* text);
              const char* (*get_text)(libkn_kref_com_tmm_examples_DropdownItem thiz);
              const char* (*component1)(libkn_kref_com_tmm_examples_DropdownItem thiz);
              libkn_kref_com_tmm_examples_DropdownItem (*copy)(libkn_kref_com_tmm_examples_DropdownItem thiz, const char* text);
              libkn_KBoolean (*equals)(libkn_kref_com_tmm_examples_DropdownItem thiz, libkn_kref_kotlin_Any other);
              libkn_KInt (*hashCode)(libkn_kref_com_tmm_examples_DropdownItem thiz);
              const char* (*toString)(libkn_kref_com_tmm_examples_DropdownItem thiz);
            } DropdownItem;
            struct {
              struct {
                libkn_KType* (*_type)(void);
                libkn_kref_com_tmm_examples_fallingballs_Game (*Game)();
                libkn_KLong (*get_elapsed)(libkn_kref_com_tmm_examples_fallingballs_Game thiz);
                void (*set_elapsed)(libkn_kref_com_tmm_examples_fallingballs_Game thiz, libkn_KLong set);
                libkn_KBoolean (*get_finished)(libkn_kref_com_tmm_examples_fallingballs_Game thiz);
                void (*set_finished)(libkn_kref_com_tmm_examples_fallingballs_Game thiz, libkn_KBoolean set);
                libkn_KFloat (*get_height)(libkn_kref_com_tmm_examples_fallingballs_Game thiz);
                void (*set_height)(libkn_kref_com_tmm_examples_fallingballs_Game thiz, libkn_KFloat set);
                libkn_KFloat (*get_numBlocks)(libkn_kref_com_tmm_examples_fallingballs_Game thiz);
                void (*set_numBlocks)(libkn_kref_com_tmm_examples_fallingballs_Game thiz, libkn_KFloat set);
                libkn_KBoolean (*get_paused)(libkn_kref_com_tmm_examples_fallingballs_Game thiz);
                void (*set_paused)(libkn_kref_com_tmm_examples_fallingballs_Game thiz, libkn_KBoolean set);
                libkn_kref_androidx_compose_runtime_snapshots_SnapshotStateList (*get_pieces)(libkn_kref_com_tmm_examples_fallingballs_Game thiz);
                libkn_KInt (*get_score)(libkn_kref_com_tmm_examples_fallingballs_Game thiz);
                void (*set_score)(libkn_kref_com_tmm_examples_fallingballs_Game thiz, libkn_KInt set);
                libkn_KBoolean (*get_started)(libkn_kref_com_tmm_examples_fallingballs_Game thiz);
                void (*set_started)(libkn_kref_com_tmm_examples_fallingballs_Game thiz, libkn_KBoolean set);
                libkn_KFloat (*get_width)(libkn_kref_com_tmm_examples_fallingballs_Game thiz);
                void (*set_width)(libkn_kref_com_tmm_examples_fallingballs_Game thiz, libkn_KFloat set);
                void (*clicked)(libkn_kref_com_tmm_examples_fallingballs_Game thiz, libkn_kref_com_tmm_examples_fallingballs_PieceData piece);
                void (*start)(libkn_kref_com_tmm_examples_fallingballs_Game thiz);
                void (*update)(libkn_kref_com_tmm_examples_fallingballs_Game thiz, libkn_KLong deltaTimeNanos);
              } Game;
              struct {
                libkn_KType* (*_type)(void);
                libkn_kref_com_tmm_examples_fallingballs_PieceData (*PieceData)(libkn_kref_com_tmm_examples_fallingballs_Game game, libkn_KFloat velocity, libkn_KULong color);
                libkn_KBoolean (*get_clicked)(libkn_kref_com_tmm_examples_fallingballs_PieceData thiz);
                void (*set_clicked)(libkn_kref_com_tmm_examples_fallingballs_PieceData thiz, libkn_KBoolean set);
                libkn_KULong (*get_color)(libkn_kref_com_tmm_examples_fallingballs_PieceData thiz);
                libkn_kref_com_tmm_examples_fallingballs_Game (*get_game)(libkn_kref_com_tmm_examples_fallingballs_PieceData thiz);
                libkn_KFloat (*get_position)(libkn_kref_com_tmm_examples_fallingballs_PieceData thiz);
                void (*set_position)(libkn_kref_com_tmm_examples_fallingballs_PieceData thiz, libkn_KFloat set);
                libkn_KFloat (*get_velocity)(libkn_kref_com_tmm_examples_fallingballs_PieceData thiz);
                void (*click)(libkn_kref_com_tmm_examples_fallingballs_PieceData thiz);
                libkn_kref_com_tmm_examples_fallingballs_Game (*component1)(libkn_kref_com_tmm_examples_fallingballs_PieceData thiz);
                libkn_KFloat (*component2)(libkn_kref_com_tmm_examples_fallingballs_PieceData thiz);
                libkn_KULong (*component3)(libkn_kref_com_tmm_examples_fallingballs_PieceData thiz);
                libkn_kref_com_tmm_examples_fallingballs_PieceData (*copy)(libkn_kref_com_tmm_examples_fallingballs_PieceData thiz, libkn_kref_com_tmm_examples_fallingballs_Game game, libkn_KFloat velocity, libkn_KULong color);
                libkn_KBoolean (*equals)(libkn_kref_com_tmm_examples_fallingballs_PieceData thiz, libkn_kref_kotlin_Any other);
                libkn_KInt (*hashCode)(libkn_kref_com_tmm_examples_fallingballs_PieceData thiz);
                const char* (*toString)(libkn_kref_com_tmm_examples_fallingballs_PieceData thiz);
                void (*update)(libkn_kref_com_tmm_examples_fallingballs_PieceData thiz, libkn_KLong dt);
              } PieceData;
            } fallingballs;
            struct {
              struct {
                libkn_KType* (*_type)(void);
                libkn_kref_com_tmm_examples_visualeffects_DoubleRocket (*DoubleRocket)(libkn_kref_com_tmm_examples_visualeffects_Particle particle);
                libkn_kref_com_tmm_examples_visualeffects_Particle (*get_particle)(libkn_kref_com_tmm_examples_visualeffects_DoubleRocket thiz);
                libkn_kref_kotlin_Array (*get_rockets)(libkn_kref_com_tmm_examples_visualeffects_DoubleRocket thiz);
                void (*set_rockets)(libkn_kref_com_tmm_examples_visualeffects_DoubleRocket thiz, libkn_kref_kotlin_Array set);
                libkn_KInt (*get_state)(libkn_kref_com_tmm_examples_visualeffects_DoubleRocket thiz);
                void (*set_state)(libkn_kref_com_tmm_examples_visualeffects_DoubleRocket thiz, libkn_KInt set);
                void (*move)(libkn_kref_com_tmm_examples_visualeffects_DoubleRocket thiz, libkn_KLong timeElapsed, libkn_KLong deltaNanos);
              } DoubleRocket;
              struct {
                libkn_KType* (*_type)(void);
                libkn_kref_com_tmm_examples_visualeffects_Particle (*Particle)(libkn_KDouble x, libkn_KDouble y, libkn_KDouble vx, libkn_KDouble vy, libkn_KULong color, libkn_KInt type);
                libkn_KULong (*get_color)(libkn_kref_com_tmm_examples_visualeffects_Particle thiz);
                libkn_KInt (*get_type)(libkn_kref_com_tmm_examples_visualeffects_Particle thiz);
                libkn_KDouble (*get_vx)(libkn_kref_com_tmm_examples_visualeffects_Particle thiz);
                void (*set_vx)(libkn_kref_com_tmm_examples_visualeffects_Particle thiz, libkn_KDouble set);
                libkn_KDouble (*get_vy)(libkn_kref_com_tmm_examples_visualeffects_Particle thiz);
                void (*set_vy)(libkn_kref_com_tmm_examples_visualeffects_Particle thiz, libkn_KDouble set);
                libkn_KDouble (*get_x)(libkn_kref_com_tmm_examples_visualeffects_Particle thiz);
                void (*set_x)(libkn_kref_com_tmm_examples_visualeffects_Particle thiz, libkn_KDouble set);
                libkn_KDouble (*get_y)(libkn_kref_com_tmm_examples_visualeffects_Particle thiz);
                void (*set_y)(libkn_kref_com_tmm_examples_visualeffects_Particle thiz, libkn_KDouble set);
                void (*gravity)(libkn_kref_com_tmm_examples_visualeffects_Particle thiz, libkn_KLong deltaNanos);
                void (*move)(libkn_kref_com_tmm_examples_visualeffects_Particle thiz, libkn_KLong deltaNanos);
              } Particle;
              struct {
                libkn_KType* (*_type)(void);
                libkn_kref_com_tmm_examples_visualeffects_Rocket (*Rocket)(libkn_kref_com_tmm_examples_visualeffects_Particle particle, libkn_KULong color, libkn_KLong startTime);
                libkn_KULong (*get_color)(libkn_kref_com_tmm_examples_visualeffects_Rocket thiz);
                libkn_KBoolean (*get_exploded)(libkn_kref_com_tmm_examples_visualeffects_Rocket thiz);
                void (*set_exploded)(libkn_kref_com_tmm_examples_visualeffects_Rocket thiz, libkn_KBoolean set);
                libkn_kref_com_tmm_examples_visualeffects_Particle (*get_particle)(libkn_kref_com_tmm_examples_visualeffects_Rocket thiz);
                libkn_kref_kotlin_Array (*get_parts)(libkn_kref_com_tmm_examples_visualeffects_Rocket thiz);
                void (*set_parts)(libkn_kref_com_tmm_examples_visualeffects_Rocket thiz, libkn_kref_kotlin_Array set);
                libkn_KLong (*get_startTime)(libkn_kref_com_tmm_examples_visualeffects_Rocket thiz);
                libkn_KBoolean (*checkDone)(libkn_kref_com_tmm_examples_visualeffects_Rocket thiz);
                void (*checkExplode)(libkn_kref_com_tmm_examples_visualeffects_Rocket thiz, libkn_KLong timeElapsed);
                void (*move)(libkn_kref_com_tmm_examples_visualeffects_Rocket thiz, libkn_KLong timeElapsed, libkn_KLong deltaNanos);
              } Rocket;
              struct {
                libkn_KType* (*_type)(void);
                libkn_kref_com_tmm_examples_visualeffects_SnowFlake (*SnowFlake)(libkn_KFloat x, libkn_KFloat y, libkn_KFloat scale, libkn_KDouble v, libkn_KFloat alpha, libkn_KFloat angle, libkn_KInt rotate, libkn_KDouble phase);
                libkn_KFloat (*get_alpha)(libkn_kref_com_tmm_examples_visualeffects_SnowFlake thiz);
                void (*set_alpha)(libkn_kref_com_tmm_examples_visualeffects_SnowFlake thiz, libkn_KFloat set);
                libkn_KFloat (*get_angle)(libkn_kref_com_tmm_examples_visualeffects_SnowFlake thiz);
                void (*set_angle)(libkn_kref_com_tmm_examples_visualeffects_SnowFlake thiz, libkn_KFloat set);
                libkn_KDouble (*get_phase)(libkn_kref_com_tmm_examples_visualeffects_SnowFlake thiz);
                void (*set_phase)(libkn_kref_com_tmm_examples_visualeffects_SnowFlake thiz, libkn_KDouble set);
                libkn_KInt (*get_rotate)(libkn_kref_com_tmm_examples_visualeffects_SnowFlake thiz);
                void (*set_rotate)(libkn_kref_com_tmm_examples_visualeffects_SnowFlake thiz, libkn_KInt set);
                libkn_KFloat (*get_scale)(libkn_kref_com_tmm_examples_visualeffects_SnowFlake thiz);
                libkn_KDouble (*get_v)(libkn_kref_com_tmm_examples_visualeffects_SnowFlake thiz);
                void (*set_v)(libkn_kref_com_tmm_examples_visualeffects_SnowFlake thiz, libkn_KDouble set);
                libkn_KFloat (*get_x)(libkn_kref_com_tmm_examples_visualeffects_SnowFlake thiz);
                void (*set_x)(libkn_kref_com_tmm_examples_visualeffects_SnowFlake thiz, libkn_KFloat set);
                libkn_KFloat (*get_y)(libkn_kref_com_tmm_examples_visualeffects_SnowFlake thiz);
                void (*set_y)(libkn_kref_com_tmm_examples_visualeffects_SnowFlake thiz, libkn_KFloat set);
                libkn_KFloat (*component1)(libkn_kref_com_tmm_examples_visualeffects_SnowFlake thiz);
                libkn_KFloat (*component2)(libkn_kref_com_tmm_examples_visualeffects_SnowFlake thiz);
                libkn_KFloat (*component3)(libkn_kref_com_tmm_examples_visualeffects_SnowFlake thiz);
                libkn_KDouble (*component4)(libkn_kref_com_tmm_examples_visualeffects_SnowFlake thiz);
                libkn_KFloat (*component5)(libkn_kref_com_tmm_examples_visualeffects_SnowFlake thiz);
                libkn_KFloat (*component6)(libkn_kref_com_tmm_examples_visualeffects_SnowFlake thiz);
                libkn_KInt (*component7)(libkn_kref_com_tmm_examples_visualeffects_SnowFlake thiz);
                libkn_KDouble (*component8)(libkn_kref_com_tmm_examples_visualeffects_SnowFlake thiz);
                libkn_kref_com_tmm_examples_visualeffects_SnowFlake (*copy)(libkn_kref_com_tmm_examples_visualeffects_SnowFlake thiz, libkn_KFloat x, libkn_KFloat y, libkn_KFloat scale, libkn_KDouble v, libkn_KFloat alpha, libkn_KFloat angle, libkn_KInt rotate, libkn_KDouble phase);
                libkn_KBoolean (*equals)(libkn_kref_com_tmm_examples_visualeffects_SnowFlake thiz, libkn_kref_kotlin_Any other);
                libkn_KInt (*hashCode)(libkn_kref_com_tmm_examples_visualeffects_SnowFlake thiz);
                const char* (*toString)(libkn_kref_com_tmm_examples_visualeffects_SnowFlake thiz);
              } SnowFlake;
              struct {
                libkn_KType* (*_type)(void);
                libkn_kref_com_tmm_examples_visualeffects_Star (*Star)(libkn_KFloat x, libkn_KFloat y, libkn_KULong color, libkn_KFloat size);
                libkn_KULong (*get_color)(libkn_kref_com_tmm_examples_visualeffects_Star thiz);
                libkn_KFloat (*get_size)(libkn_kref_com_tmm_examples_visualeffects_Star thiz);
                libkn_KFloat (*get_x)(libkn_kref_com_tmm_examples_visualeffects_Star thiz);
                libkn_KFloat (*get_y)(libkn_kref_com_tmm_examples_visualeffects_Star thiz);
                libkn_KFloat (*component1)(libkn_kref_com_tmm_examples_visualeffects_Star thiz);
                libkn_KFloat (*component2)(libkn_kref_com_tmm_examples_visualeffects_Star thiz);
                libkn_KULong (*component3)(libkn_kref_com_tmm_examples_visualeffects_Star thiz);
                libkn_KFloat (*component4)(libkn_kref_com_tmm_examples_visualeffects_Star thiz);
                libkn_kref_com_tmm_examples_visualeffects_Star (*copy)(libkn_kref_com_tmm_examples_visualeffects_Star thiz, libkn_KFloat x, libkn_KFloat y, libkn_KULong color, libkn_KFloat size);
                libkn_KBoolean (*equals)(libkn_kref_com_tmm_examples_visualeffects_Star thiz, libkn_kref_kotlin_Any other);
                libkn_KInt (*hashCode)(libkn_kref_com_tmm_examples_visualeffects_Star thiz);
                const char* (*toString)(libkn_kref_com_tmm_examples_visualeffects_Star thiz);
              } Star;
              const char* (*get_HNYString)();
              libkn_KInt (*get_height)();
              libkn_kref_com_tmm_examples_visualeffects_DoubleRocket (*get_rocket)();
              libkn_KInt (*get_rocketPartsCount)();
              libkn_KInt (*get_snowCount)();
              libkn_KInt (*get_starCount)();
              libkn_KInt (*get_width)();
              libkn_KFloat (*alphaHNY)(libkn_KInt i, libkn_KLong timeElapsed);
              libkn_KULong (*blend)(libkn_KULong color1, libkn_KULong color2, libkn_KFloat fraction);
              libkn_KULong (*colorHNY)(libkn_KLong timeElapsed);
              libkn_KFloat (*flickeringAlpha)(libkn_KLong time);
              libkn_KInt (*period)(libkn_KLong timeElapsed, libkn_KInt periodLength, libkn_KInt speed);
              void (*prepareStarsAndSnowFlakes)(libkn_kref_androidx_compose_runtime_snapshots_SnapshotStateList stars, libkn_kref_androidx_compose_runtime_snapshots_SnapshotStateList snowFlakes);
              libkn_KFloat (*random)();
            } visualeffects;
            const char* (*toFixed)(libkn_KDouble thiz, libkn_KInt digits);
          } examples;
        } tmm;
      } com;
      const char* (*toFixed)(libkn_KDouble thiz, libkn_KInt digits);
      void* (*createExamplesArkUIViewController_)(void* env);
      void* (*createExamplesArkUIViewControllerWrapped_)(void* env);
    } root;
  } kotlin;
} libkn_ExportedSymbols;
extern libkn_ExportedSymbols* libkn_symbols(void);
#ifdef __cplusplus
}  /* extern "C" */
#endif
#endif  /* KONAN_LIBKN_H */
