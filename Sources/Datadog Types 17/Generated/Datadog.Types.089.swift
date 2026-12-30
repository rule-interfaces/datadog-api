public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GcpUcConfigResponseData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.GcpUcConfigResponseData.TypeValue
        public var attributes: Datadog.GcpUcConfigResponseDataAttributes?
        public var id: String?

        public init(attributes: Datadog.GcpUcConfigResponseDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .gcpUcConfig
        }

        private init(type: Datadog.GcpUcConfigResponseData.TypeValue, attributes: Datadog.GcpUcConfigResponseDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.GcpUcConfigResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GcpUcConfigResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gcpUcConfig = "gcp_uc_config"
    }
}
