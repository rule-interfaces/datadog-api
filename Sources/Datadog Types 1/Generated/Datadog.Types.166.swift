public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignSeatsUserResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var assignedIds: [String]?
        public var productCode: String?

        public init(assignedIds: [String]? = nil, productCode: String? = nil) {
            self.assignedIds = assignedIds
            self.productCode = productCode
        }
    }
}
