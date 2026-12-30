public import Coder
public import Datadog_Types_1
public import Datadog_Types_15
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnitCostUpdateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.UnitCostRequestAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.UnitCostUpdateRequestData.TypeValue

        public init(attributes: Datadog.UnitCostRequestAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .unitCost
        }

        private init(attributes: Datadog.UnitCostRequestAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.UnitCostUpdateRequestData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.UnitCostUpdateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UnitCostUpdateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unitCost = "unit_cost"
    }
}
