public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnerabilityRelationships: Hashable, Sendable, JSON.Coded {
        public var affects: Datadog.VulnerabilityRelationshipsAffects

        public init(affects: Datadog.VulnerabilityRelationshipsAffects) {
            self.affects = affects
        }
    }
}
