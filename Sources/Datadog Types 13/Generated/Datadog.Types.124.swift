public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Organization: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.Organization.TypeValue
        public var attributes: Datadog.OrganizationAttributes?
        public var id: String?

        public init(attributes: Datadog.OrganizationAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .orgs
        }

        private init(type: Datadog.Organization.TypeValue, attributes: Datadog.OrganizationAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.Organization.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.Organization {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orgs
    }
}
