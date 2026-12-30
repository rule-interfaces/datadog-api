public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CycloneDXVulnerabilityAdvisory: Hashable, Sendable, JSON.Coded {
        public var url: String?

        public init(url: String? = nil) {
            self.url = url
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CycloneDXVulnerabilityAffects: Hashable, Sendable, JSON.Coded {
        public var ref: String

        public init(ref: String) {
            self.ref = ref
        }
    }
}
