public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBackfilledDegradationRequestDataRelationships: Hashable, Sendable, JSON.Coded {
        public var template: Datadog.CreateBackfilledDegradationRequestDataRelationshipsTemplate?

        public init(template: Datadog.CreateBackfilledDegradationRequestDataRelationshipsTemplate? = nil) {
            self.template = template
        }
    }
}
