public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionConnectionDataUpdate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ActionConnectionAttributesUpdate
        public let type: Datadog.ActionConnectionDataUpdate.TypeValue

        public init(attributes: Datadog.ActionConnectionAttributesUpdate) {
            self.attributes = attributes
            self.type = .actionConnection
        }

        private init(attributes: Datadog.ActionConnectionAttributesUpdate, type: Datadog.ActionConnectionDataUpdate.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ActionConnectionDataUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ActionConnectionDataUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case actionConnection = "action_connection"
    }
}
