public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSCcmConfigValidationRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AWSCcmConfigValidationRequestAttributes
        public let type: Datadog.AWSCcmConfigValidationRequestData.TypeValue

        public init(attributes: Datadog.AWSCcmConfigValidationRequestAttributes) {
            self.attributes = attributes
            self.type = .ccmConfigValidation
        }

        private init(attributes: Datadog.AWSCcmConfigValidationRequestAttributes, type: Datadog.AWSCcmConfigValidationRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AWSCcmConfigValidationRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AWSCcmConfigValidationRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ccmConfigValidation = "ccm_config_validation"
    }
}
