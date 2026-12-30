import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseTypeResource: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.CaseTypeResource.TypeValue.caseType)
        public let type: Datadog.CaseTypeResource.TypeValue
        public var attributes: Datadog.CaseTypeResourceAttributes?
        public var id: String?

        public init(attributes: Datadog.CaseTypeResourceAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .caseType
        }

        private init(type: Datadog.CaseTypeResource.TypeValue, attributes: Datadog.CaseTypeResourceAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.CaseTypeResource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseTypeResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case caseType = "case_type"
    }
}
