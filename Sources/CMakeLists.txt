# CoreModel, without its macros: their declarations need the compiler plugin,
# built for the build machine (SWIFTPM_ENABLE_MACROS in Package.swift).
# CoreDataModel is Core Data's, on Apple's platforms only.

coremodel_add_library(CoreModel)
