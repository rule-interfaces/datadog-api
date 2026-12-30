public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSCcmConfigResponseData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.AWSCcmConfigResponseData.TypeValue
        public var attributes: Datadog.AWSCcmConfigResponseAttributes?
        public var id: String?

        public init(attributes: Datadog.AWSCcmConfigResponseAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .ccmConfig
        }

        private init(type: Datadog.AWSCcmConfigResponseData.TypeValue, attributes: Datadog.AWSCcmConfigResponseAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.AWSCcmConfigResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AWSCcmConfigResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ccmConfig = "ccm_config"
    }
}
