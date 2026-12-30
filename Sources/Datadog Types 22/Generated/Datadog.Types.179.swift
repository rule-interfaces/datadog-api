public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityFilterVersion: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityFilterVersionAttributes
        public var id: String
        public let type: Datadog.SecurityFilterVersion.TypeValue

        public init(attributes: Datadog.SecurityFilterVersionAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .securityFiltersConfiguration
        }

        private init(attributes: Datadog.SecurityFilterVersionAttributes, id: String, type: Datadog.SecurityFilterVersion.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityFilterVersion.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityFilterVersion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case securityFiltersConfiguration = "security_filters_configuration"
    }
}
