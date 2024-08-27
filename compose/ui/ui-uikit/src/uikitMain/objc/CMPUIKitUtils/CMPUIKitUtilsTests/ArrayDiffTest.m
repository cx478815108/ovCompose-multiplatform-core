//
//  NativeDemoViewController.m
//  NativeCompose
//
//  Created by krauscehn on 2024/8/27.
//

#import <XCTest/XCTest.h>
#import "TMMNativePictureRecorder.h"
#import "TMMNativeDrawingCommand.h"
#import "TMMComposeAdaptivedCanvasLayer.h"

typedef void(^TMMDrawCommandUpdateBlock)(TMMComposeAdaptivedCanvasLayer *hostingLayer, __kindof CALayer *layerForDrawing);

void AddCommand(TMMPictureRecorderRef ref,
                TMMNativeDrawingType drawingType,
                uint64_t updateHash,
                _Nullable TMMDrawingLayerUpdateBlock update) {
    TMMPictureRecorderAddCommand(ref, drawingType, updateHash, update);
}

void AddDrawLayer(TMMPictureRecorderRef ref, CALayer *layer) {
    TMMPictureRecorderAddDrawLayerCommand(ref, layer, nil);
}

@interface Tests : XCTestCase

@end

@implementation Tests

- (void)setUp
{
    [super setUp];
    // Put setup code here. This method is called before the invocation of each test method in the class.
}

- (void)tearDown
{
    // Put teardown code here. This method is called after the invocation of each test method in the class.
    [super tearDown];
}

/// 该 case 测试 diff 末尾新增节点
- (void)testAddCommand
{
    __block int invokeACount = 0;
    __block int invokeBCount = 0;
    __block int invokeCCount = 0;
    __block int invokeDCount = 0;
    __block int invokeECount = 0;
    TMMPictureRecorderRef recorder = TMMPictureRecorderCreate();
    TMMComposeAdaptivedCanvasLayer *hostingLayer = [TMMComposeAdaptivedCanvasLayer layer];
    TMMPictureRecorderStartRecording(recorder);
    // type:rect sequenceId:0
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x11, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeACount += 1;
    });
    // type:rect sequenceId:1
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x12, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeBCount += 1;
    });
    // type:rect sequenceId:2
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x13, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeCCount += 1;
    });
    TMMPictureRecorderFinishRecording(recorder, hostingLayer);
    XCTAssertTrue(hostingLayer.sublayers.count == 3);
    XCTAssertTrue(invokeACount == 1);
    XCTAssertTrue(invokeBCount == 1);
    XCTAssertTrue(invokeCCount == 1);
    
    // 调用次数恢复为0
    invokeACount = 0;
    invokeBCount = 0;
    invokeCCount = 0;
    invokeDCount = 0;
    invokeECount = 0;
    TMMPictureRecorderStartRecording(recorder);
    // type:rect sequenceId:0
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x11, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeACount += 1;
    });
    // type:rect sequenceId:1
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x12, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeBCount += 1;
    });
    // type:rect sequenceId:2
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x13, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeCCount += 1;
    });
    // type:line sequenceId:0
    AddCommand(recorder, TMMNativeDrawingTypeLine, 0x13, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeDCount += 1;
    });
    // type:oval sequenceId:0
    AddCommand(recorder, TMMNativeDrawingTypeOval, 0x13, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeECount += 1;
    });
    TMMPictureRecorderFinishRecording(recorder, hostingLayer);
    XCTAssertTrue(hostingLayer.sublayers.count == 5);
    XCTAssertTrue(invokeACount == 0);
    XCTAssertTrue(invokeBCount == 0);
    XCTAssertTrue(invokeCCount == 0);
    XCTAssertTrue(invokeDCount == 1);
    XCTAssertTrue(invokeECount == 1);
    
    TMMPictureRecorderRelease(recorder);
}

/// 该 case 测试 diff 中间新增节点
- (void)testAddCommand2
{
    __block int invokeACount = 0;
    __block int invokeBCount = 0;
    __block int invokeCCount = 0;
    __block int invokeDCount = 0;
    TMMPictureRecorderRef recorder = TMMPictureRecorderCreate();
    TMMComposeAdaptivedCanvasLayer *hostingLayer = [TMMComposeAdaptivedCanvasLayer layer];
    TMMPictureRecorderStartRecording(recorder);
    // type:rect sequenceId:0
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x11, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeACount += 1;
    });
    // type:rect sequenceId:1
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x12, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeBCount += 1;
    });
    // type:rect sequenceId:2
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x13, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeCCount += 1;
    });
    TMMPictureRecorderFinishRecording(recorder, hostingLayer);
    XCTAssertTrue(hostingLayer.sublayers.count == 3);
    XCTAssertTrue(invokeACount == 1);
    XCTAssertTrue(invokeBCount == 1);
    XCTAssertTrue(invokeCCount == 1);
    
    // 调用次数恢复为0
    invokeACount = 0;
    invokeBCount = 0;
    invokeCCount = 0;
    invokeDCount = 0;
    TMMPictureRecorderStartRecording(recorder);
    // type:rect sequenceId:0
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x11, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeACount += 1;
    });
    // type:rect sequenceId:1
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x12, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeBCount += 1;
    });
    // type:rect sequenceId:0
    AddCommand(recorder, TMMNativeDrawingTypeOval, 0x19, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeDCount += 1;
    });
    // type:rect sequenceId:2
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x13, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeCCount += 1;
    });
    TMMPictureRecorderFinishRecording(recorder, hostingLayer);
    
    // 精准 diff 出在下标为 2 的位置需要新增且回调，其他的都不需要回调更新
    XCTAssertTrue(hostingLayer.sublayers.count == 4);
    XCTAssertTrue(invokeACount == 0);
    XCTAssertTrue(invokeBCount == 0);
    XCTAssertTrue(invokeCCount == 0);
    XCTAssertTrue(invokeDCount == 1);
    
    // 调用次数恢复为0
    invokeACount = 0;
    invokeBCount = 0;
    invokeCCount = 0;
    invokeDCount = 0;
    
    // 删除 第二个 Rect
    TMMPictureRecorderStartRecording(recorder);
    // type:rect sequenceId:0
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x11, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        // 这里不应该回调
        invokeACount += 1;
    });
    // type:rect sequenceId:0 注意这里是 oval 的 sequenceId 会从 0 开始
    AddCommand(recorder, TMMNativeDrawingTypeOval, 0x19, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        // 这里不应该回调
        invokeDCount += 1;
    });
    // type:rect sequenceId:1
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x13, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        // 这里需要回调，因为对于序列号为1，且tyep 为 Rect 的位置，hash从0x12 变成了 0x13，因此需要更新了
        invokeCCount += 1;
    });
    TMMPictureRecorderFinishRecording(recorder, hostingLayer);
    
    XCTAssertTrue(hostingLayer.sublayers.count == 3);
    XCTAssertTrue(invokeACount == 0);
    XCTAssertTrue(invokeDCount == 0);
    XCTAssertTrue(invokeCCount == 1);
    
    TMMPictureRecorderRelease(recorder);
}

/// 该 case 测试 diff 删除末尾数据
- (void)testDecreaseCommand
{
    TMMPictureRecorderRef recorder = TMMPictureRecorderCreate();
    TMMComposeAdaptivedCanvasLayer *hostingLayer = [TMMComposeAdaptivedCanvasLayer layer];
    
    TMMPictureRecorderStartRecording(recorder);
    // type:rect sequenceId:1
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x11, nil);
    // type:rect sequenceId:2
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x12, nil);
    // type:rect sequenceId:3
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x13, nil);
    TMMPictureRecorderFinishRecording(recorder, hostingLayer);
    XCTAssertTrue(hostingLayer.sublayers.count == 3);
    
    /**
     对于
     第一次：[drawRect(0x11), drawRect(0x12),  drawRect(0x13)]
     第二次：[drawRect(0x11), drawRect(0x12)] 第二次的 layer 属性都不应该更新，也就是 block 都不应该回调
     因此 invokeACount 和 invokeBCount 都要为 0
     */
    TMMPictureRecorderStartRecording(recorder);
    // type:rect sequenceId:1
    __block int invokeACount = 0;
    __block int invokeBCount = 0;
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x11, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeACount += 1;
    });
    // type:rect sequenceId:2
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x12, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeBCount += 1;
    });
    TMMPictureRecorderFinishRecording(recorder, hostingLayer);
    XCTAssertTrue(hostingLayer.sublayers.count == 2);
    XCTAssertTrue(invokeACount == 0);
    XCTAssertTrue(invokeBCount == 0);
    
    TMMPictureRecorderRelease(recorder);
}

/// 该 case 测试去掉中间节点
- (void)testDecreaseCommand2
{
    TMMPictureRecorderRef recorder = TMMPictureRecorderCreate();
    TMMComposeAdaptivedCanvasLayer *hostingLayer = [TMMComposeAdaptivedCanvasLayer layer];
    
    TMMPictureRecorderStartRecording(recorder);
    // type:rect sequenceId:1
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x11, nil);
    // type:rect sequenceId:2
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x12, nil);
    // type:rect sequenceId:3
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x13, nil);
    TMMPictureRecorderFinishRecording(recorder, hostingLayer);
    XCTAssertTrue(hostingLayer.sublayers.count == 3);
    
    /**
     对于
     第一次：[drawRect(sequenceId=0, updateHash=0x11), drawRect(sequenceId=1, updateHash=0x12),  drawRect(sequenceId=2, updateHash=0x13)]
     第二次：[drawRect(sequenceId=0, updateHash=0x11), drawRect(sequenceId=1, updateHash=0x12)]
     注意：这和绘制的顺序有关，并不是简单的删除掉最后一个就行，整体的更新操作是：
     1. 先删除旧的最后一个
     2. 旧数组的第 1 个参数需要更新为新数组的第 1 个参数
     因为旧的最后一个的 sequenceId 为 3在新的数组里面是没有的，再更新新的最后一个
     */
    TMMPictureRecorderStartRecording(recorder);
    __block int invokeACount = 0;
    __block int invokeBCount = 0;
    // type:rect sequenceId:1
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x11, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeACount += 1;
    });
    // type:rect sequenceId:2
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x13, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeBCount += 1;
    });
    TMMPictureRecorderFinishRecording(recorder, hostingLayer);
    XCTAssertTrue(hostingLayer.sublayers.count == 2);
    XCTAssertTrue(invokeACount == 0);
    XCTAssertTrue(invokeBCount == 1);
    
    invokeACount = 0;
    invokeBCount = 0;
    /**
     对于
     上一次：[drawRect(sequenceId=0, updateHash=0x11), drawRect(sequenceId=1, updateHash=0x13)]
     最新：[drawRect(sequenceId=0, updateHash=0x11), drawRect(sequenceId=1, updateHash=0x12)]
     注意：这和绘制的顺序有关，并不是简单的删除掉最后一个就行，整体的更新操作是：
     1. 先删除旧的最后一个
     2. 旧数组的第 1 个参数需要更新为新数组的第 1 个参数
     因为旧的最后一个的 sequenceId 为 3在新的数组里面是没有的，再更新新的最后一个
     */
    TMMPictureRecorderStartRecording(recorder);
    // type:rect sequenceId:1
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x15, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeACount += 1;
    });
    // type:rect sequenceId:2
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x19, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeBCount += 1;
    });
    TMMPictureRecorderFinishRecording(recorder, hostingLayer);
    XCTAssertTrue(hostingLayer.sublayers.count == 2);
    XCTAssertTrue(invokeACount == 1);
    XCTAssertTrue(invokeBCount == 1);
    
    TMMPictureRecorderRelease(recorder);
}

- (void)testUpdateCommand {
    TMMPictureRecorderRef recorder = TMMPictureRecorderCreate();
    TMMComposeAdaptivedCanvasLayer *hostingLayer = [TMMComposeAdaptivedCanvasLayer layer];
    
    TMMPictureRecorderStartRecording(recorder);
    // type:rect sequenceId:1
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x11, nil);
    // type:shaderRect sequenceId:1
    AddCommand(recorder, TMMNativeDrawingTypeShaderRect, 0x12, nil);
    // type:rect sequenceId:2
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x13, nil);
    TMMPictureRecorderFinishRecording(recorder, hostingLayer);
    XCTAssertTrue(hostingLayer.sublayers.count == 3);
    
    // 删除旧的第 1 个，插入新的第 1 个
    __block int invokeACount = 0;
    __block int invokeBCount = 0;
    __block int invokeCCount = 0;
    TMMPictureRecorderStartRecording(recorder);
    // type:rect sequenceId:0
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x11, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeACount += 1;
    });
    // type:line sequenceId:0
    AddCommand(recorder, TMMNativeDrawingTypeLine, 0x12, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeBCount += 1;
    });
    // type:rect sequenceId:1
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x13, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeCCount += 1;
    });
    TMMPictureRecorderFinishRecording(recorder, hostingLayer);
    XCTAssertTrue(hostingLayer.sublayers.count == 3);
    
    XCTAssertTrue(invokeACount == 0);
    XCTAssertTrue(invokeBCount == 1);
    XCTAssertTrue(invokeCCount == 0);
}

- (void)testUpdateCommand2 {
    TMMPictureRecorderRef recorder = TMMPictureRecorderCreate();
    TMMComposeAdaptivedCanvasLayer *hostingLayer = [TMMComposeAdaptivedCanvasLayer layer];
    
    TMMPictureRecorderStartRecording(recorder);
    // type:rect sequenceId:1
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x11, nil);
    // type:shaderRect sequenceId:1
    AddCommand(recorder, TMMNativeDrawingTypeShaderRect, 0x12, nil);
    // type:rect sequenceId:2
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x13, nil);
    TMMPictureRecorderFinishRecording(recorder, hostingLayer);
    XCTAssertTrue(hostingLayer.sublayers.count == 3);
    
    __block int invokeACount = 0;
    __block int invokeBCount = 0;
    __block int invokeCCount = 0;
    TMMPictureRecorderStartRecording(recorder);
    // type:rect sequenceId:0
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x13, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeACount += 1;
    });
    // type:line sequenceId:0
    AddCommand(recorder, TMMNativeDrawingTypeShaderRect, 0x14, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeBCount += 1;
    });
    // type:rect sequenceId:1
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x19, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeCCount += 1;
    });
    TMMPictureRecorderFinishRecording(recorder, hostingLayer);
    XCTAssertTrue(hostingLayer.sublayers.count == 3);
    
    XCTAssertTrue(invokeACount == 1);
    XCTAssertTrue(invokeBCount == 1);
    XCTAssertTrue(invokeCCount == 1);
}

- (void)testMoveCommand {
    TMMPictureRecorderRef recorder = TMMPictureRecorderCreate();
    TMMComposeAdaptivedCanvasLayer *hostingLayer = [TMMComposeAdaptivedCanvasLayer layer];
    
    TMMPictureRecorderStartRecording(recorder);
    /*
     [line(sequenceId:0 hash:0x11), shaderRect(sequenceId:0 hash:0x14), rect(sequenceId:0 hash:0x11)]
     [rect(sequenceId:0 hash:0x11), shaderRect(sequenceId:0 hash:0x12)]
     */
    // type:line sequenceId:0
    AddCommand(recorder, TMMNativeDrawingTypeLine, 0x11, nil);
    // type:shaderRect sequenceId:1
    AddCommand(recorder, TMMNativeDrawingTypeShaderRect, 0x12, nil);
    // type:rect sequenceId:0
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x11, nil);
    TMMPictureRecorderFinishRecording(recorder, hostingLayer);
    XCTAssertTrue(hostingLayer.sublayers.count == 3);
    
    __block int invokeACount = 0;
    __block int invokeBCount = 0;
    TMMPictureRecorderStartRecording(recorder);
    // type:rect sequenceId:0
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x11, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        // 位置调换，参数未更新，不需要回调
        invokeACount += 1;
    });
    // type:rect sequenceId:0
    AddCommand(recorder, TMMNativeDrawingTypeLine, 0x19, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        // 位置调换，参数更新，需要回调
        invokeBCount += 1;
    });
    TMMPictureRecorderFinishRecording(recorder, hostingLayer);
    XCTAssertTrue(hostingLayer.sublayers.count == 2);
    XCTAssertTrue(invokeACount == 0);
    XCTAssertTrue(invokeBCount == 1);
    
    TMMNativeDrawingCommand *command0 = TMMPictureRecorderGetCommandAtIndex(recorder, 0);
    XCTAssertTrue(command0.updateHash == 0x11);
    XCTAssertTrue(command0.drawingType == TMMNativeDrawingTypeRect);
    XCTAssertTrue(command0.sequenceId == 0);
    
    TMMNativeDrawingCommand *command1 = TMMPictureRecorderGetCommandAtIndex(recorder, 1);
    XCTAssertTrue(command1.updateHash == 0x19);
    XCTAssertTrue(command1.drawingType == TMMNativeDrawingTypeLine);
    XCTAssertTrue(command1.sequenceId == 0);
}

- (void)testMoveCommand2 {
    TMMPictureRecorderRef recorder = TMMPictureRecorderCreate();
    TMMComposeAdaptivedCanvasLayer *hostingLayer = [TMMComposeAdaptivedCanvasLayer layer];
    
    TMMPictureRecorderStartRecording(recorder);
    /*
     [rect(sequenceId:0 hash:0x11), shaderRect(sequenceId:0 hash:0x12)]
     [line(sequenceId:0 hash:0x11), shaderRect(sequenceId:0 hash:0x14), rect(sequenceId:0 hash:0x11)]
     
     // 步骤一：insert line
     [line(sequenceId:0 hash:0x11), rect(sequenceId:0 hash:0x11), shaderRect(sequenceId:0 hash:0x12)]
     // 步骤二：0 与 2 互换
     [line(sequenceId:0 hash:0x11), shaderRect(sequenceId:0 hash:0x12), rect(sequenceId:0 hash:0x11)]
     */
    // type:rect sequenceId:0
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x11, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
    });
    // type:shaderRect sequenceId:1
    AddCommand(recorder, TMMNativeDrawingTypeShaderRect, 0x12, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {

    });
    TMMPictureRecorderFinishRecording(recorder, hostingLayer);
    XCTAssertTrue(hostingLayer.sublayers.count == 2);
    
    NSArray <CALayer *> *subLayers = [hostingLayer.sublayers mutableCopy];
    __block int invokeACount = 0;
    __block int invokeBCount = 0;
    __block int invokeCCount = 0;
    TMMPictureRecorderStartRecording(recorder);
    // type:rect sequenceId:0
    AddCommand(recorder, TMMNativeDrawingTypeLine, 0x11, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        // 新插入的需要回调
        invokeACount += 1;
    });
    // type:line sequenceId:0
    AddCommand(recorder, TMMNativeDrawingTypeShaderRect, 0x14, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        // 仅仅只是 hash 变了，需要回调
        invokeBCount += 1;
    });
    // type:rect sequenceId:0
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x11, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        // 只是位置平移，hash 也没有变，不需要回调
        invokeCCount += 1;
    });
    TMMPictureRecorderFinishRecording(recorder, hostingLayer);
    XCTAssertTrue(hostingLayer.sublayers.count == 3);
    XCTAssertTrue(invokeACount == 1);
    XCTAssertTrue(invokeBCount == 1);
    XCTAssertTrue(invokeCCount == 0);
    
    TMMNativeDrawingCommand *command0 = TMMPictureRecorderGetCommandAtIndex(recorder, 0);
    XCTAssertTrue(command0.updateHash == 0x11);
    XCTAssertTrue(command0.drawingType == TMMNativeDrawingTypeLine);
    XCTAssertTrue(command0.sequenceId == 0);
    
    TMMNativeDrawingCommand *command1 = TMMPictureRecorderGetCommandAtIndex(recorder, 1);
    XCTAssertTrue(command1.updateHash == 0x14);
    XCTAssertTrue(command1.drawingType == TMMNativeDrawingTypeShaderRect);
    XCTAssertTrue(command1.sequenceId == 0);
    
    TMMNativeDrawingCommand *command2 = TMMPictureRecorderGetCommandAtIndex(recorder, 2);
    XCTAssertTrue(command2.updateHash == 0x11);
    XCTAssertTrue(command2.drawingType == TMMNativeDrawingTypeRect);
    XCTAssertTrue(command2.sequenceId == 0);
    
    // 重要断言，证明 layer 的位置也被改变了
    NSArray *subLayers2 = hostingLayer.sublayers;
    XCTAssertTrue(subLayers2[2] == subLayers[0]);
}

- (void)testDrawLayers {
    TMMPictureRecorderRef recorder = TMMPictureRecorderCreate();
    TMMComposeAdaptivedCanvasLayer *hostingLayer = [TMMComposeAdaptivedCanvasLayer layer];
    CALayer *drawLayer1 = [CALayer layer];
    [hostingLayer addSublayer:drawLayer1];
    
    CALayer *drawLayer2 = [CALayer layer];
    [hostingLayer addSublayer:drawLayer2];
    
    TMMPictureRecorderStartRecording(recorder);
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x11, nil);
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x11, nil);
    AddDrawLayer(recorder, drawLayer1);
    AddCommand(recorder, TMMNativeDrawingTypeShaderRect, 0x12, nil);
    AddDrawLayer(recorder, drawLayer2);
    TMMPictureRecorderFinishRecording(recorder, hostingLayer);
    
    XCTAssert([hostingLayer sublayers].count == 5);
    XCTAssert([hostingLayer sublayers][2] == drawLayer1);
    XCTAssert([hostingLayer sublayers][4] == drawLayer2);
    
    __block int invokeACount = 0;
    __block int invokeBCount = 0;
    TMMPictureRecorderStartRecording(recorder);
    AddCommand(recorder, TMMNativeDrawingTypeRect, 0x18, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeACount += 1;
    });
    AddDrawLayer(recorder, drawLayer2);
    AddDrawLayer(recorder, drawLayer1);
    AddCommand(recorder, TMMNativeDrawingTypeShaderRect, 0x19, ^(TMMComposeAdaptivedCanvasLayer * _Nonnull hostingLayer, CALayer * _Nonnull layerForDrawing) {
        invokeBCount += 1;
    });
    TMMPictureRecorderFinishRecording(recorder, hostingLayer);
    XCTAssert([hostingLayer sublayers].count == 4);
    XCTAssert(invokeACount == 1);
    XCTAssert(invokeBCount == 1);
    XCTAssert([hostingLayer sublayers][1] == drawLayer2);
    XCTAssert([hostingLayer sublayers][2] == drawLayer1);
}

@end
