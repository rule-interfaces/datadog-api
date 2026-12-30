import Coder_Macros
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppTriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("appTrigger")
        public var appTrigger: JSON
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(appTrigger: JSON, startStepNames: [String]? = nil) {
            self.appTrigger = appTrigger
            self.startStepNames = startStepNames
        }
    }
}
