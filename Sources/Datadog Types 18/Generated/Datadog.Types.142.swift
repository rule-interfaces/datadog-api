public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchDegradationRequestDataRelationships: Hashable, Sendable, JSON.Coded {
        public var template: Datadog.PatchDegradationRequestDataRelationshipsTemplate?

        public init(template: Datadog.PatchDegradationRequestDataRelationshipsTemplate? = nil) {
            self.template = template
        }
    }
}
