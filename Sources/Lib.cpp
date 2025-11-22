#include "Lib.hpp"
#include <iostream>
#include <pxr/pxr.h>
#include "pxr/base/tf/diagnostic.h"
#include "Math/Math-Swift.h"

void LibClass::libFunction() {
    std::cout << "Lib function called!" << std::endl;
    std::cout << "TF Diagnostic Test Message" << std::endl;
    std::cout << PXR_MAJOR_VERSION << "." << PXR_MINOR_VERSION << "." << PXR_PATCH_VERSION << std::endl;

    // auto result = Math.add(3, 4);
    // auto mathInst = Math::Math();
    // auto result = Math::add(3, 4);

    // std::cout << "Math.add(3, 4) = " << result << std::endl;
}
