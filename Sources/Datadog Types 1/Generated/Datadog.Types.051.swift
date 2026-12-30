public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudIntegrationAccountCreateAttributes: Hashable, Sendable, JSON.Coded {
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
