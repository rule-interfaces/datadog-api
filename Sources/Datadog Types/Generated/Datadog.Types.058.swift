public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScalarFormulaQueryResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ScalarResponse?
        public var errors: String?

        public init(data: Datadog.ScalarResponse? = nil, errors: String? = nil) {
            self.data = data
            self.errors = errors
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMSdkConfigResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMSdkConfigData

        public init(data: Datadog.RUMSdkConfigData) {
            self.data = data
        }
    }
}
