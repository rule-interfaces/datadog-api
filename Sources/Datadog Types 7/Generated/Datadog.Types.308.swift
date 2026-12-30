import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SoftwareCatalogTriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("softwareCatalogTrigger")
        public var softwareCatalogTrigger: JSON
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(softwareCatalogTrigger: JSON, startStepNames: [String]? = nil) {
            self.softwareCatalogTrigger = softwareCatalogTrigger
            self.startStepNames = startStepNames
        }
    }
}
