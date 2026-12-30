public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseTypeUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CaseTypeUpdate.TypeValue
        public var attributes: Datadog.CaseTypeResourceAttributes?

        public init(attributes: Datadog.CaseTypeResourceAttributes? = nil) {
            self.attributes = attributes
            self.type = .caseType
        }

        private init(type: Datadog.CaseTypeUpdate.TypeValue, attributes: Datadog.CaseTypeResourceAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.CaseTypeUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseTypeUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case caseType = "case_type"
    }
}
