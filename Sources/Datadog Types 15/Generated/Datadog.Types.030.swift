public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatuspageAccountUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.StatuspageAccountUpdateAttributes
        public let type: Datadog.StatuspageAccountUpdateData.TypeValue

        public init(attributes: Datadog.StatuspageAccountUpdateAttributes) {
            self.attributes = attributes
            self.type = .statuspageAccount
        }

        private init(attributes: Datadog.StatuspageAccountUpdateAttributes, type: Datadog.StatuspageAccountUpdateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.StatuspageAccountUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.StatuspageAccountUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case statuspageAccount = "statuspage-account"
    }
}
