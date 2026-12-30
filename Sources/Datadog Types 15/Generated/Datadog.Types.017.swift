public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountFiltersPatchData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AccountFiltersPatchRequestAttributes
        public let type: Datadog.AccountFiltersPatchData.TypeValue

        public init(attributes: Datadog.AccountFiltersPatchRequestAttributes) {
            self.attributes = attributes
            self.type = .accountFiltersPatchRequest
        }

        private init(attributes: Datadog.AccountFiltersPatchRequestAttributes, type: Datadog.AccountFiltersPatchData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AccountFiltersPatchData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AccountFiltersPatchData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accountFiltersPatchRequest = "account_filters_patch_request"
    }
}
