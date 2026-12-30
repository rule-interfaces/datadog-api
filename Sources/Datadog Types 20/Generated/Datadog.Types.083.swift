public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSCcmConfigRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AWSCcmConfigRequestAttributes
        public let type: Datadog.AWSCcmConfigRequestData.TypeValue

        public init(attributes: Datadog.AWSCcmConfigRequestAttributes) {
            self.attributes = attributes
            self.type = .ccmConfig
        }

        private init(attributes: Datadog.AWSCcmConfigRequestAttributes, type: Datadog.AWSCcmConfigRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AWSCcmConfigRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AWSCcmConfigRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ccmConfig = "ccm_config"
    }
}
