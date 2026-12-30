public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityFilterUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityFilterUpdateAttributes
        public let type: Datadog.SecurityFilterUpdateData.TypeValue

        public init(attributes: Datadog.SecurityFilterUpdateAttributes) {
            self.attributes = attributes
            self.type = .securityFilters
        }

        private init(attributes: Datadog.SecurityFilterUpdateAttributes, type: Datadog.SecurityFilterUpdateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityFilterUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityFilterUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case securityFilters = "security_filters"
    }
}
