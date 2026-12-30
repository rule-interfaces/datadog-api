public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnerabilityRisks: Hashable, Sendable, JSON.Coded {
        public var exploitAvailable: Bool
        public var exploitSources: [String]
        public var exploitationProbability: Bool
        public var pocExploitAvailable: Bool
        public var epss: Datadog.EPSS?

        public init(exploitAvailable: Bool, exploitSources: [String], exploitationProbability: Bool, pocExploitAvailable: Bool, epss: Datadog.EPSS? = nil) {
            self.exploitAvailable = exploitAvailable
            self.exploitSources = exploitSources
            self.exploitationProbability = exploitationProbability
            self.pocExploitAvailable = pocExploitAvailable
            self.epss = epss
        }
    }
}
