public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebIntegrationAccountCreateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var secrets: JSON
        public var settings: JSON

        public init(name: String, secrets: JSON, settings: JSON) {
            self.name = name
            self.secrets = secrets
            self.settings = settings
        }
    }
}
