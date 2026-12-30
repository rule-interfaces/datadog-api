public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionConnectionData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ActionConnectionAttributes
        public let type: Datadog.ActionConnectionData.TypeValue
        public var id: String?

        public init(attributes: Datadog.ActionConnectionAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .actionConnection
        }

        private init(attributes: Datadog.ActionConnectionAttributes, type: Datadog.ActionConnectionData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.ActionConnectionData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ActionConnectionData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case actionConnection = "action_connection"
    }
}
