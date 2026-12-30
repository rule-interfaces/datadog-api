public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpsgenieAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OpsgenieAccountResponseData

        public init(data: Datadog.OpsgenieAccountResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpsgenieServicesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.OpsgenieServiceResponseData]

        public init(data: [Datadog.OpsgenieServiceResponseData]) {
            self.data = data
        }
    }
}
