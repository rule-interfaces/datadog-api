public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSnapshotResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateSnapshotDataResponse

        public init(data: Datadog.CreateSnapshotDataResponse) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiMemoryViolationResultsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AiMemoryViolationResultResponseData]

        public init(data: [Datadog.AiMemoryViolationResultResponseData]) {
            self.data = data
        }
    }
}
