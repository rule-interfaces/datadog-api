public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignalEntitiesAttributes: Hashable, Sendable, JSON.Coded {
        public var identities: [JSON]

        public init(identities: [JSON]) {
            self.identities = identities
        }
    }
}
