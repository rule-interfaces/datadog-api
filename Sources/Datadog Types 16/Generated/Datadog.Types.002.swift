public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsScanOptionsListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AwsScanOptionsData]?

        public init(data: [Datadog.AwsScanOptionsData]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsScanOptionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AwsScanOptionsData?

        public init(data: Datadog.AwsScanOptionsData? = nil) {
            self.data = data
        }
    }
}
