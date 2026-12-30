public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnerabilityRelationshipsAffects: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.VulnerabilityRelationshipsAffectsData

        public init(data: Datadog.VulnerabilityRelationshipsAffectsData) {
            self.data = data
        }
    }
}
