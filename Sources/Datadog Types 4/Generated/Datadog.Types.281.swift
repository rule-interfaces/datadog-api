public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueBitsInvestigationReference: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.IssueBitsInvestigationReference.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .bitsInvestigation
        }

        private init(id: String, type: Datadog.IssueBitsInvestigationReference.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IssueBitsInvestigationReference.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IssueBitsInvestigationReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bitsInvestigation = "bits_investigation"
    }
}
