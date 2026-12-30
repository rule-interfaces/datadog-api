public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataDeletionResponseMeta: Hashable, Sendable, JSON.Coded {
        public var availableSlots: Int64?
        public var countProduct: [String: Int64]?
        public var countStatus: [String: Int64]?
        public var maxConcurrentRequests: Int64?
        public var nextPage: String?
        public var product: String?
        public var requestStatus: String?

        public init(
            availableSlots: Int64? = nil,
            countProduct: [String: Int64]? = nil,
            countStatus: [String: Int64]? = nil,
            maxConcurrentRequests: Int64? = nil,
            nextPage: String? = nil,
            product: String? = nil,
            requestStatus: String? = nil
        ) {
            self.availableSlots = availableSlots
            self.countProduct = countProduct
            self.countStatus = countStatus
            self.maxConcurrentRequests = maxConcurrentRequests
            self.nextPage = nextPage
            self.product = product
            self.requestStatus = requestStatus
        }
    }
}
