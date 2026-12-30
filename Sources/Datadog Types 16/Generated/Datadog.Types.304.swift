public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CircleCIAPIKeyUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CircleCIAPIKeyUpdate.TypeValue
        public var apiToken: Datadog.CircleCIAPIKeyUpdateApiToken?

        public init(apiToken: Datadog.CircleCIAPIKeyUpdateApiToken? = nil) {
            self.apiToken = apiToken
            self.type = .circleCiapiKey
        }

        private init(type: Datadog.CircleCIAPIKeyUpdate.TypeValue, apiToken: Datadog.CircleCIAPIKeyUpdateApiToken?) {
            self.type = type
            self.apiToken = apiToken
        }
    }
}

extension Datadog.CircleCIAPIKeyUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CircleCIAPIKeyUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case circleCiapiKey = "CircleCIAPIKey"
    }
}
