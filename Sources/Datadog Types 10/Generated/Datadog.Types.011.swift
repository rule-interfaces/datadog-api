public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseTypeCreate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CaseTypeResourceAttributes
        public let type: Datadog.CaseTypeCreate.TypeValue

        public init(attributes: Datadog.CaseTypeResourceAttributes) {
            self.attributes = attributes
            self.type = .caseType
        }

        private init(attributes: Datadog.CaseTypeResourceAttributes, type: Datadog.CaseTypeCreate.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CaseTypeCreate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseTypeCreate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case caseType = "case_type"
    }
}
