public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsOnDemandListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AwsOnDemandData]?

        public init(data: [Datadog.AwsOnDemandData]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsOnDemandResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AwsOnDemandData?

        public init(data: Datadog.AwsOnDemandData? = nil) {
            self.data = data
        }
    }
}
