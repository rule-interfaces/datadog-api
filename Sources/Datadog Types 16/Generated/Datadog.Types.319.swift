import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatastoreTriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("datastoreTrigger")
        public var datastoreTrigger: Datadog.DatastoreTrigger
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(datastoreTrigger: Datadog.DatastoreTrigger, startStepNames: [String]? = nil) {
            self.datastoreTrigger = datastoreTrigger
            self.startStepNames = startStepNames
        }
    }
}
