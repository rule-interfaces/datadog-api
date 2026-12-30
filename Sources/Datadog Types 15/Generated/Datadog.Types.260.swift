import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct APITriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("apiTrigger")
        public var apiTrigger: Datadog.APITrigger
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(apiTrigger: Datadog.APITrigger, startStepNames: [String]? = nil) {
            self.apiTrigger = apiTrigger
            self.startStepNames = startStepNames
        }
    }
}
