public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebIntegrationAccountResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var settings: JSON?

        public init(name: String, settings: JSON? = nil) {
            self.name = name
            self.settings = settings
        }
    }
}
