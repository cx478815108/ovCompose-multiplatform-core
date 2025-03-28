//
//  TMMPictureRecorderDiffer.h
//  UIKitCanvas
//
//  Created by krauschen on 2025/2/21.
//

#import <Foundation/Foundation.h>
#import "TMMPictureRecorderDrawingItem.h"

#ifdef __cplusplus

#import <stack>
#import <vector>

NS_ASSUME_NONNULL_BEGIN

namespace TMM {

struct RangeIndexs {
    NSInteger from;
    NSInteger to;
};

struct DiffResult {
    std::vector<NSInteger> deletsItems;
    std::vector<NSInteger> updatedItems;
    std::vector<NSInteger> insertItems;
    std::vector<RangeIndexs> movedItems;
};

DiffResult diffDrawCommands(const std::vector<DrawingItem> &oldArray, const std::vector<DrawingItem> &newArray);

};

NS_ASSUME_NONNULL_END

#endif
