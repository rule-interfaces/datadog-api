public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetInstanceResetAttributes: Hashable, Sendable, JSON.Coded {
        public var instanceKey: String
        public var reason: String?

        public init(instanceKey: String, reason: String? = nil) {
            self.instanceKey = instanceKey
            self.reason = reason
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRestrictedDetailsMeta: Hashable, Sendable, JSON.Coded {
        public var restrictedDetails: Bool

        public init(restrictedDetails: Bool) {
            self.restrictedDetails = restrictedDetails
        }
    }
}
