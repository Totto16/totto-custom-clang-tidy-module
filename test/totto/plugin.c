// REQUIRES: plugins
// RUN: clang-tidy -checks='-*,totto*' --list-checks -load %llvmshlibdir/TottoTidyModuleDynamic%pluginext | FileCheck --check-prefix=CHECK-LIST %s
// CHECK-LIST: Enabled checks:
// CHECK-LIST-NEXT:    totto-const-correctness-c
// CHECK-LIST-NEXT:    totto-function-passing-type
// CHECK-LIST-NEXT:    totto-use-fixed-width-types-var
