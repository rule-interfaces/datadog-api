public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FastlyServicesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.FastlyServiceData]?

        public init(data: [Datadog.FastlyServiceData]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FastlyServiceResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FastlyServiceData?

        public init(data: Datadog.FastlyServiceData? = nil) {
            self.data = data
        }
    }
}
