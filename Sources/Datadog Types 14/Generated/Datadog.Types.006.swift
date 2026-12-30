public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatuspageAccountCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.StatuspageAccountCreateAttributes
        public let type: Datadog.StatuspageAccountCreateData.TypeValue

        public init(attributes: Datadog.StatuspageAccountCreateAttributes) {
            self.attributes = attributes
            self.type = .statuspageAccount
        }

        private init(attributes: Datadog.StatuspageAccountCreateAttributes, type: Datadog.StatuspageAccountCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.StatuspageAccountCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.StatuspageAccountCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case statuspageAccount = "statuspage-account"
    }
}
