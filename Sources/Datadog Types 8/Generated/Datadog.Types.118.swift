public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeseriesAnomalyInvestigationResultsWarning: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var name: String

        public init(message: String, name: String) {
            self.message = message
            self.name = name
        }
    }
}
