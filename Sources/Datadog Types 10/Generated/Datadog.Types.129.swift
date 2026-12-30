public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CycloneDXVulnerabilityReference: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var source: Datadog.CycloneDXVulnerabilityReferenceSource?

        public init(id: String? = nil, source: Datadog.CycloneDXVulnerabilityReferenceSource? = nil) {
            self.id = id
            self.source = source
        }
    }
}
