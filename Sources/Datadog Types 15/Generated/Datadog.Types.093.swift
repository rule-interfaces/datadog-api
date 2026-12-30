public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSCcmConfigValidationResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AWSCcmConfigValidationResponseAttributes
        public var id: String
        public let type: Datadog.AWSCcmConfigValidationResponseData.TypeValue

        public init(attributes: Datadog.AWSCcmConfigValidationResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .ccmConfigValidation
        }

        private init(attributes: Datadog.AWSCcmConfigValidationResponseAttributes, id: String, type: Datadog.AWSCcmConfigValidationResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AWSCcmConfigValidationResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AWSCcmConfigValidationResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ccmConfigValidation = "ccm_config_validation"
    }
}
