public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRecoveryCreateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMRecoveryCreateResponseData

        public init(data: Datadog.RUMRecoveryCreateResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRecoveryCancelResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMRecoveryCancelResponseData

        public init(data: Datadog.RUMRecoveryCancelResponseData) {
            self.data = data
        }
    }
}
