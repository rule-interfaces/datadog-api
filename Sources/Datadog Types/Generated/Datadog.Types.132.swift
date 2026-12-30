public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchSLOResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SearchSLOResponseDataAttributes?
        public var type: String?

        public init(attributes: Datadog.SearchSLOResponseDataAttributes? = nil, type: String? = nil) {
            self.attributes = attributes
            self.type = type
        }
    }
}
