public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDegradationRequestDataRelationships: Hashable, Sendable, JSON.Coded {
        public var template: Datadog.CreateDegradationRequestDataRelationshipsTemplate?

        public init(template: Datadog.CreateDegradationRequestDataRelationshipsTemplate? = nil) {
            self.template = template
        }
    }
}
