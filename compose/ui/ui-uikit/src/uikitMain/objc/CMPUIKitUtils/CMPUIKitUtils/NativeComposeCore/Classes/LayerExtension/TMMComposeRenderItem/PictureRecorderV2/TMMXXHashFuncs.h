//
//  TMMXXHashFuncs.h
//  UIKitCanvas
//
//  Created by krauschen on 2025/2/27.
//

#import <Foundation/Foundation.h>

#ifdef __cplusplus

#import "xxhash.h"
#import <type_traits>

namespace TMM {

template<typename... Floats>
OS_ALWAYS_INLINE auto hashFloats(Floats... floats)
-> std::enable_if_t<(std::is_same_v<Floats, float> && ...), uint64_t>
{
    const float data[] = {floats...};
    return XXH64(data, sizeof(data), 0);
}

OS_ALWAYS_INLINE uint64_t hashMerge(NSUInteger a, NSUInteger b) noexcept;
OS_ALWAYS_INLINE uint64_t hashMerge(NSUInteger a, NSUInteger b, NSUInteger c) noexcept;

}

#endif
