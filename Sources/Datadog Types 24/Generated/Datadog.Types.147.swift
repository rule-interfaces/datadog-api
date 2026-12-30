public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsDowntimeResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SyntheticsDowntimeData

        public init(data: Datadog.SyntheticsDowntimeData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsDowntimesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SyntheticsDowntimeData]

        public init(data: [Datadog.SyntheticsDowntimeData]) {
            self.data = data
        }
    }
}
