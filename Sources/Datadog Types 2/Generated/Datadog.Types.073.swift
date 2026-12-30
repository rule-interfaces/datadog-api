public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CycloneDXVulnerabilityAnalysis: Hashable, Sendable, JSON.Coded {
        public var state: String?

        public init(state: String? = nil) {
            self.state = state
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CycloneDXVulnerabilityRating: Hashable, Sendable, JSON.Coded {
        public var score: Double?
        public var severity: String?
        public var vector: String?

        public init(score: Double? = nil, severity: String? = nil, vector: String? = nil) {
            self.score = score
            self.severity = severity
            self.vector = vector
        }
    }
}
