//
//  TMMPictureRecorderDebug.h
//  UIKitCanvas
//
//  Created by krauschen on 2025/2/25.
//

#import <Foundation/Foundation.h>

#ifdef __cplusplus
#ifdef COCOAPODS

/// 仅仅给单元测试
struct PictureRecorderDebugTrace {
    int diffDrawCommandsCount = 0;
    int prepareForNextRecordingCount = 0;
};

#endif
#endif

#ifdef COCOAPODS
#define MARK_DIFF_DRAW_COMMAND_CALL trace.diffDrawCommandsCount += 1;
#define MARK_PREPARE_FOR_NEXT_RECORDING_CALL trace.prepareForNextRecordingCount += 1;
#else
#define MARK_DIFF_DRAW_COMMAND_CALL
#define MARK_PREPARE_FOR_NEXT_RECORDING_CALL
#endif
