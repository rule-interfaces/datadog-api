public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationshipToOutcome: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RelationshipToOutcomeData?

        public init(data: Datadog.RelationshipToOutcomeData? = nil) {
            self.data = data
        }
    }
}
