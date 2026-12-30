public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgConfigRead: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OrgConfigReadAttributes
        public var id: String
        public let type: Datadog.OrgConfigRead.TypeValue

        public init(attributes: Datadog.OrgConfigReadAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .orgConfigs
        }

        private init(attributes: Datadog.OrgConfigReadAttributes, id: String, type: Datadog.OrgConfigRead.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OrgConfigRead.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OrgConfigRead {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orgConfigs = "org_configs"
    }
}
