public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityFilterCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityFilterCreateAttributes
        public let type: Datadog.SecurityFilterCreateData.TypeValue

        public init(attributes: Datadog.SecurityFilterCreateAttributes) {
            self.attributes = attributes
            self.type = .securityFilters
        }

        private init(attributes: Datadog.SecurityFilterCreateAttributes, type: Datadog.SecurityFilterCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityFilterCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityFilterCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case securityFilters = "security_filters"
    }
}
