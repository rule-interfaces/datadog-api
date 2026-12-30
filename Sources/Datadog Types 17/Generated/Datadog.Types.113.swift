public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalOrgData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GlobalOrgAttributes
        public let type: Datadog.GlobalOrgData.TypeValue

        public init(attributes: Datadog.GlobalOrgAttributes) {
            self.attributes = attributes
            self.type = .globalUserOrgs
        }

        private init(attributes: Datadog.GlobalOrgAttributes, type: Datadog.GlobalOrgData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.GlobalOrgData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GlobalOrgData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case globalUserOrgs = "global_user_orgs"
    }
}
