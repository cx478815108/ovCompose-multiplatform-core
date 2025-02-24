//
// Created by krauschen on 2024/3/16.
//
// Node APIs are not fully supported. To solve the compilation error of the interface cannot be found,
// please include "napi/native_api.h".

#ifndef SKIKOBRIDGE_COMPOSE_TRACE_H
#define SKIKOBRIDGE_COMPOSE_TRACE_H

extern void skikobridge_performance_sync_trace_start(const char *scene);

extern void skikobridge_performance_sync_trace_end();

#endif //SKIKOBRIDGE_COMPOSE_TRACE_H
