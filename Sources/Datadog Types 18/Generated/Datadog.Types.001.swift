public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublishAppResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.Deployment?

        public init(data: Datadog.Deployment? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OCIConfigsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.OCIConfig]

        public init(data: [Datadog.OCIConfig]) {
            self.data = data
        }
    }
}
