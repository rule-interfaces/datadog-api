public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnassignSeatsUserRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var productCode: String
        public var userUuids: [String]

        public init(productCode: String, userUuids: [String]) {
            self.productCode = productCode
            self.userUuids = userUuids
        }
    }
}
