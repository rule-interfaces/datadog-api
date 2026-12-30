public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OCIConfig: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OCIConfigAttributes
        public var id: String
        public let type: Datadog.OCIConfig.TypeValue

        public init(attributes: Datadog.OCIConfigAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .ociConfig
        }

        private init(attributes: Datadog.OCIConfigAttributes, id: String, type: Datadog.OCIConfig.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OCIConfig.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OCIConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ociConfig = "oci_config"
    }
}
