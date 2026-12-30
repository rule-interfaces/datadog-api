public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckCanDeleteSLOResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CheckCanDeleteSLOResponseData?
        public var errors: [String: String]?

        public init(data: Datadog.CheckCanDeleteSLOResponseData? = nil, errors: [String: String]? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}
