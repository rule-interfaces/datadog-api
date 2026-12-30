public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedDashboardIncludedUser: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SharedDashboardIncludedUserAttributes
        public var id: String
        public let type: Datadog.SharedDashboardIncludedUser.TypeValue

        public init(attributes: Datadog.SharedDashboardIncludedUserAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .user
        }

        private init(attributes: Datadog.SharedDashboardIncludedUserAttributes, id: String, type: Datadog.SharedDashboardIncludedUser.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SharedDashboardIncludedUser.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SharedDashboardIncludedUser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}
