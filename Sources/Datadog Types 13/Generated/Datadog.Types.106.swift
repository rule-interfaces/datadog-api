public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipEvidenceData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OwnershipEvidenceAttributes
        public var id: String
        public let type: Datadog.OwnershipEvidenceData.TypeValue

        public init(attributes: Datadog.OwnershipEvidenceAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .ownershipEvidence
        }

        private init(attributes: Datadog.OwnershipEvidenceAttributes, id: String, type: Datadog.OwnershipEvidenceData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OwnershipEvidenceData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OwnershipEvidenceData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ownershipEvidence = "ownership_evidence"
    }
}
