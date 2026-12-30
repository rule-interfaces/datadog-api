public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAuthorizedClientsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.UserAuthorizedClientData]
        public var meta: Datadog.ResponseMetaAttributes

        public init(data: [Datadog.UserAuthorizedClientData], meta: Datadog.ResponseMetaAttributes) {
            self.data = data
            self.meta = meta
        }
    }
}
