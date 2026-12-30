public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.UserUpdateAttributes
        public var id: String
        public let type: Datadog.UserUpdateData.TypeValue

        public init(attributes: Datadog.UserUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .users
        }

        private init(attributes: Datadog.UserUpdateAttributes, id: String, type: Datadog.UserUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.UserUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UserUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case users
    }
}
