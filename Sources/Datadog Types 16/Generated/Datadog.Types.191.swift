import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostByOrg: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.CostByOrg.TypeValue.costByOrg)
        public let type: Datadog.CostByOrg.TypeValue
        public var attributes: Datadog.CostByOrgAttributes?
        public var id: String?

        public init(attributes: Datadog.CostByOrgAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .costByOrg
        }

        private init(type: Datadog.CostByOrg.TypeValue, attributes: Datadog.CostByOrgAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.CostByOrg.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CostByOrg {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case costByOrg = "cost_by_org"
    }
}
