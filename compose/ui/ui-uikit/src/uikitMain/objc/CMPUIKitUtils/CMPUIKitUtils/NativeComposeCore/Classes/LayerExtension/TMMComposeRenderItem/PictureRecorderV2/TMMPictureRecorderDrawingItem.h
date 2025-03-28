//
//  TMMPictureRecorderDrawingItem.h
//  UIKitCanvas
//
//  Created by krauschen on 2025/2/23.
//

#import <UIKit/UIKit.h>
#import "TMMNativeEnums.h"

#ifdef __cplusplus

namespace TMM {

struct DrawingItem {
    /// 相同类型且、同一类型下的指令顺序一致 item hash 一致
    uint64_t itemHash = 0;
    
    /// 指令绘制内容的 hash
    uint64_t contentsHash = 0;
    
    /// 一次 save 和 restore 中 clip 的出现的次序
    int clipIndex = 0;
    
    /// 当前指令的类型
    TMMNativeDrawingType drawingType = TMMNativeDrawingTypeNone;
    
    static const DrawingItem DrawingPopItem;
};

}

#endif
