public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatuspageAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.StatuspageAccountResponseAttributes
        public let type: Datadog.StatuspageAccountResponseData.TypeValue

        public init(attributes: Datadog.StatuspageAccountResponseAttributes) {
            self.attributes = attributes
            self.type = .statuspageAccount
        }

        private init(attributes: Datadog.StatuspageAccountResponseAttributes, type: Datadog.StatuspageAccountResponseData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.StatuspageAccountResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.StatuspageAccountResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case statuspageAccount = "statuspage-account"
    }
}
