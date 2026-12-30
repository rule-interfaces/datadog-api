public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CircleCIAPIKey: Hashable, Sendable, JSON.Coded {
        public var apiToken: Datadog.CircleCIAPIKeyApiToken
        public let type: Datadog.CircleCIAPIKey.TypeValue

        public init(apiToken: Datadog.CircleCIAPIKeyApiToken) {
            self.apiToken = apiToken
            self.type = .circleCiapiKey
        }

        private init(apiToken: Datadog.CircleCIAPIKeyApiToken, type: Datadog.CircleCIAPIKey.TypeValue) {
            self.apiToken = apiToken
            self.type = type
        }
    }
}

extension Datadog.CircleCIAPIKey.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CircleCIAPIKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case circleCiapiKey = "CircleCIAPIKey"
    }
}
