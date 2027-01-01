public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemediationGroupCaseRelationshipData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.RemediationGroupCaseRelationshipData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .cases
        }

        private init(id: String, type: Datadog.RemediationGroupCaseRelationshipData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RemediationGroupCaseRelationshipData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RemediationGroupCaseRelationshipData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cases
    }
}
