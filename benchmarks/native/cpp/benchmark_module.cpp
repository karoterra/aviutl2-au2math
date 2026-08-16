#ifndef NOMINMAX
#define NOMINMAX
#endif

#include <Windows.h>

#include <aviutl2_sdk/module2.h>
#include <aviutl2_sdk/logger2.h>

#include <cmath>
#include <string>
#include <format>

#define AU2_API extern "C" __declspec(dllexport)

LOG_HANDLE* g_logger = nullptr;

struct Vec2 {
    double x;
    double y;
};

void script_nop(SCRIPT_MODULE_PARAM* param) {
    // Do nothing
}

void push_result_vec2(SCRIPT_MODULE_PARAM* param, Vec2* vec);

Vec2* vec2_new(double x, double y) {
    Vec2* vec = new Vec2();
    vec->x = x;
    vec->y = y;
    return vec;
}

void vec2_method_abs(SCRIPT_MODULE_PARAM* param) {
    Vec2* vec = (Vec2*)param->userdata;
    Vec2* result = vec2_new(std::abs(vec->x), std::abs(vec->y));
    push_result_vec2(param, result);
}

double sign(double value) {
    return (value > 0) - (value < 0);
}

void vec2_method_sign(SCRIPT_MODULE_PARAM* param) {
    Vec2* vec = (Vec2*)param->userdata;
    Vec2* result = vec2_new(sign(vec->x), sign(vec->y));
    push_result_vec2(param, result);
}

void vec2_method_length(SCRIPT_MODULE_PARAM* param) {
    Vec2* vec = (Vec2*)param->userdata;
    double length = std::sqrt(vec->x * vec->x + vec->y * vec->y);
    param->push_result_double(length);
}

void vec2_method_length_squared(SCRIPT_MODULE_PARAM* param) {
    Vec2* vec = (Vec2*)param->userdata;
    double length_squared = vec->x * vec->x + vec->y * vec->y;
    param->push_result_double(length_squared);
}

void vec2_method_normalize(SCRIPT_MODULE_PARAM* param) {
    Vec2* vec = (Vec2*)param->userdata;
    double length = std::sqrt(vec->x * vec->x + vec->y * vec->y);
    if (length != 0) {
        Vec2* normalized = vec2_new(vec->x / length, vec->y / length);
        push_result_vec2(param, normalized);
    } else {
        Vec2* normalized = vec2_new(0, 0);
        push_result_vec2(param, normalized);
    }
}

void vec2_meta_unm(SCRIPT_MODULE_PARAM* param) {
    Vec2* vec = (Vec2*)param->userdata;
    Vec2* result = vec2_new(-vec->x, -vec->y);
    push_result_vec2(param, result);
}

void vec2_meta_index(SCRIPT_MODULE_PARAM* param) {
    if (param->get_param_num() != 2) return;
    auto key = param->get_param_string(1);
    Vec2* vec = (Vec2*)param->userdata;

    if (strcmp(key, "x") == 0) {
        param->push_result_double(vec->x);
    } else if (strcmp(key, "y") == 0) {
        param->push_result_double(vec->y);
    } else if (strcmp(key, "abs") == 0) {
        param->push_result_function(vec2_method_abs, vec);
    } else if (strcmp(key, "sign") == 0) {
        param->push_result_function(vec2_method_sign, vec);
    } else if (strcmp(key, "length") == 0) {
        param->push_result_function(vec2_method_length, vec);
    } else if (strcmp(key, "length_squared") == 0) {
        param->push_result_function(vec2_method_length_squared, vec);
    } else if (strcmp(key, "normalize") == 0) {
        param->push_result_function(vec2_method_normalize, vec);
    }
}

void vec2_meta_newindex(SCRIPT_MODULE_PARAM* param) {
    if (param->get_param_num() != 3) return;

    Vec2* vec = (Vec2*)param->userdata;
    const char* key = param->get_param_string(1);
    double value = param->get_param_double(2);

    if (strcmp(key, "x") == 0) {
        vec->x = value;
    } else if (strcmp(key, "y") == 0) {
        vec->y = value;
    } else {
        param->set_error("Invalid key for vec2: must be 'x' or 'y'");
    }
}

void vec2_meta_tostring(SCRIPT_MODULE_PARAM* param) {
    Vec2* vec = (Vec2*)param->userdata;
    std::string s = std::format("Vec2({}, {})", vec->x, vec->y);
    param->push_result_string(s.c_str());
}

void vec2_meta_gc(SCRIPT_MODULE_PARAM* param) {
    delete (Vec2*)param->userdata;
}

META_METHOD_FUNCTION g_vec2_meta_methods[] = {
    {"__unm", vec2_meta_unm},
    {"__index", vec2_meta_index},
    {"__newindex", vec2_meta_newindex},
    {"__tostring", vec2_meta_tostring},
    {"__gc", vec2_meta_gc},
    { nullptr, nullptr }
};

META_METHOD_FUNCTION g_vec2_noalloc_meta_methods[] = {
    {"__unm", vec2_meta_unm},
    {"__index", vec2_meta_index},
    {"__newindex", vec2_meta_newindex},
    {"__tostring", vec2_meta_tostring},
    {"__gc", script_nop}, // Do not delete the static instance
    { nullptr, nullptr }
};

void push_result_vec2(SCRIPT_MODULE_PARAM* param, Vec2* vec) {
    param->push_result_meta_table(g_vec2_meta_methods, vec);
}

void module_vec2(SCRIPT_MODULE_PARAM* param) {
    if (param->get_param_num() < 2) {
        param->set_error("vec2 function requires 2 parameters");
        return;
    }

    double x = param->get_param_double(0);
    double y = param->get_param_double(1);

    Vec2* vec = vec2_new(x, y);
    push_result_vec2(param, vec);
}

void module_vec2_noalloc(SCRIPT_MODULE_PARAM* param) {
    if (param->get_param_num() < 2) {
        param->set_error("vec2_noalloc function requires 2 parameters");
        return;
    }

    double x = param->get_param_double(0);
    double y = param->get_param_double(1);

    static Vec2 vec_storage; // Static storage for the Vec2 instance
    Vec2* vec = &vec_storage;
    vec->x = x;
    vec->y = y;

    param->push_result_meta_table(g_vec2_noalloc_meta_methods, vec);
}

void module_nop(SCRIPT_MODULE_PARAM* param) {
    // Do nothing
}

void module_return_double(SCRIPT_MODULE_PARAM* param) {
    if (param->get_param_num() < 2) {
        param->set_error("return_double function requires 2 parameters");
        return;
    }

    double x = param->get_param_double(0);
    double y = param->get_param_double(1);
    param->push_result_double(x + y);
}

AU2_API void InitializeLogger(LOG_HANDLE* logger) {
    g_logger = logger;
}

AU2_API DWORD RequiredVersion() {
    return 2010400;
}

SCRIPT_MODULE_FUNCTION g_functions[] = {
    { L"vec2", module_vec2 },
    { L"vec2_noalloc", module_vec2_noalloc },
    { L"nop", module_nop },
    { L"return_double", module_return_double },
    {nullptr, nullptr},
};

SCRIPT_MODULE_TABLE g_module_table = {
    L"Benchmark Module",
    g_functions
};

AU2_API SCRIPT_MODULE_TABLE* GetScriptModuleTable() {
    return &g_module_table;
}
