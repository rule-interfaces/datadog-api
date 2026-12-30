public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SLOResponseData?
        public var errors: [String]?

        public init(data: Datadog.SLOResponseData? = nil, errors: [String]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
