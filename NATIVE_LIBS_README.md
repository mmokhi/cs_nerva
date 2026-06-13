# Native library payload — NOT in git

The compiled Nerva wallet2 libraries (libnerva_libwallet2_api_c.so / .dll /
NervaWallet.framework) are produced by the monero_c `nerva` build target and
dropped into the cs_nerva_flutter_libs_* packages at publish time. They are
intentionally absent from source control. See ../CS_NERVA_BUILD.md.
