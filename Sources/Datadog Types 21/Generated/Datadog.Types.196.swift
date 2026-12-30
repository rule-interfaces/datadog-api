public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIoCIndicatorResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GetIoCIndicatorResponseAttributes?
        public var id: String?
        public var type: String?

        @inline(never)
        public init(attributes: Datadog.GetIoCIndicatorResponseAttributes? = nil, id: String? = nil, type: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}
