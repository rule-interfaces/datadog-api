import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityFindingsData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SecurityFindingsData.TypeValue.finding)
        public let type: Datadog.SecurityFindingsData.TypeValue
        public var attributes: Datadog.SecurityFindingsAttributes?
        public var id: String?

        public init(attributes: Datadog.SecurityFindingsAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .finding
        }

        private init(type: Datadog.SecurityFindingsData.TypeValue, attributes: Datadog.SecurityFindingsAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.SecurityFindingsData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityFindingsData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case finding
    }
}
