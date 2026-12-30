import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityFilter: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SecurityFilter.TypeValue.securityFilters)
        public let type: Datadog.SecurityFilter.TypeValue
        public var attributes: Datadog.SecurityFilterAttributes?
        public var id: String?

        public init(attributes: Datadog.SecurityFilterAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .securityFilters
        }

        private init(type: Datadog.SecurityFilter.TypeValue, attributes: Datadog.SecurityFilterAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.SecurityFilter.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityFilter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case securityFilters = "security_filters"
    }
}
