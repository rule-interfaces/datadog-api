public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OrgGroupCreateAttributes
        public let type: Datadog.OrgGroupCreateData.TypeValue

        public init(attributes: Datadog.OrgGroupCreateAttributes) {
            self.attributes = attributes
            self.type = .orgGroups
        }

        private init(attributes: Datadog.OrgGroupCreateAttributes, type: Datadog.OrgGroupCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.OrgGroupCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OrgGroupCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orgGroups = "org_groups"
    }
}
