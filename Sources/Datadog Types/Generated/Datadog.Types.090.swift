public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ServiceLevelObjective]?
        public var errors: [String]?
        public var metadata: Datadog.SLOListResponseMetadata?

        public init(data: [Datadog.ServiceLevelObjective]? = nil, errors: [String]? = nil, metadata: Datadog.SLOListResponseMetadata? = nil) {
            self.data = data
            self.errors = errors
            self.metadata = metadata
        }
    }
}
