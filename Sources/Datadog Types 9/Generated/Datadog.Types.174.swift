public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhooksAuthMethodAttributes: Hashable, Sendable, JSON.Coded {
        public var `protocol`: String?

        public init(protocol: String? = nil) {
            self.`protocol` = `protocol`
        }
    }
}
