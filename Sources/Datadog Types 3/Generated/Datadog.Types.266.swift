public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPublicProtocolResponseDataAttributesTargetingRulesItemsConditionsItems: Hashable, Sendable, JSON.Coded {
        public var attribute: String?
        public var `operator`: String?
        public var orderPosition: Int64?
        public var savedFilterId: String?
        public var value: [String]?

        public init(attribute: String? = nil, operator: String? = nil, orderPosition: Int64? = nil, savedFilterId: String? = nil, value: [String]? = nil) {
            self.attribute = attribute
            self.`operator` = `operator`
            self.orderPosition = orderPosition
            self.savedFilterId = savedFilterId
            self.value = value
        }
    }
}
