public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct OwnershipEvidenceAttributes: Hashable, Sendable, JSON.Coded {
        public var evidenceVersions: [JSON]?

        public init(evidenceVersions: [JSON]? = nil) {
            self.evidenceVersions = evidenceVersions
        }
    }
}
