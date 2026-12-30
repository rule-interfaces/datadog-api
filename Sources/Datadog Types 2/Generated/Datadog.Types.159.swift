public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CycloneDXVulnerabilityReferenceSource: Hashable, Sendable, JSON.Coded {
        public var url: String?

        public init(url: String? = nil) {
            self.url = url
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityContextPage: Hashable, Sendable, JSON.Coded {
        public var nextToken: String

        public init(nextToken: String) {
            self.nextToken = nextToken
        }
    }
}
