public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgAuthorizedClientsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.OrgAuthorizedClientData]
        public var meta: Datadog.ResponseMetaAttributes

        public init(data: [Datadog.OrgAuthorizedClientData], meta: Datadog.ResponseMetaAttributes) {
            self.data = data
            self.meta = meta
        }
    }
}
