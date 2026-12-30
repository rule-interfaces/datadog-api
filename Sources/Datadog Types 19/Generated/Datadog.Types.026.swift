public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatuspageAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.StatuspageAccountResponseData

        public init(data: Datadog.StatuspageAccountResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatuspageUrlSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.StatuspageUrlSettingResponseData]

        public init(data: [Datadog.StatuspageUrlSettingResponseData]) {
            self.data = data
        }
    }
}
