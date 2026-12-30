public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CycloneDXVulnerability: Hashable, Sendable, JSON.Coded {
        public var affects: [Datadog.CycloneDXVulnerabilityAffects]
        public var id: String
        public var ratings: [Datadog.CycloneDXVulnerabilityRating]
        public var advisories: [Datadog.CycloneDXVulnerabilityAdvisory]?
        public var analysis: Datadog.CycloneDXVulnerabilityAnalysis?
        public var cwes: [Int64]?
        public var description: String?
        public var detail: String?
        public var references: [Datadog.CycloneDXVulnerabilityReference]?

        public init(
            affects: [Datadog.CycloneDXVulnerabilityAffects],
            id: String,
            ratings: [Datadog.CycloneDXVulnerabilityRating],
            advisories: [Datadog.CycloneDXVulnerabilityAdvisory]? = nil,
            analysis: Datadog.CycloneDXVulnerabilityAnalysis? = nil,
            cwes: [Int64]? = nil,
            description: String? = nil,
            detail: String? = nil,
            references: [Datadog.CycloneDXVulnerabilityReference]? = nil
        ) {
            self.affects = affects
            self.id = id
            self.ratings = ratings
            self.advisories = advisories
            self.analysis = analysis
            self.cwes = cwes
            self.description = description
            self.detail = detail
            self.references = references
        }
    }
}
