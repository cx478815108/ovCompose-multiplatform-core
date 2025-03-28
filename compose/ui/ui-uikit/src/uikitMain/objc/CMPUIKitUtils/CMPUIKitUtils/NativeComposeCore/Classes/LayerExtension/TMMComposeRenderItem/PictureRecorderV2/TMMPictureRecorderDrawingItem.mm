//
//  TMMPictureRecorderDrawingItem.m
//  UIKitCanvas
//
//  Created by krauschen on 2025/2/23.
//

#import "TMMPictureRecorderDrawingItem.h"

namespace TMM {

const DrawingItem DrawingItem::DrawingPopItem = DrawingItem{
    .drawingType = TMMNativeDrawingTypePop,
    .contentsHash = TMMNativeDrawingTypePop,
    .itemHash = TMMNativeDrawingTypePop
};

}
