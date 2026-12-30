public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationKeyCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ApplicationKeyCreateAttributes
        public let type: Datadog.ApplicationKeyCreateData.TypeValue

        public init(attributes: Datadog.ApplicationKeyCreateAttributes) {
            self.attributes = attributes
            self.type = .applicationKeys
        }

        private init(attributes: Datadog.ApplicationKeyCreateAttributes, type: Datadog.ApplicationKeyCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ApplicationKeyCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ApplicationKeyCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applicationKeys = "application_keys"
    }
}
