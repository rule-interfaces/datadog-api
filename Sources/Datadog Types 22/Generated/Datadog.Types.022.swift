public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureEmbedGetResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecureEmbedGetResponseData

        public init(data: Datadog.SecureEmbedGetResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureEmbedUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecureEmbedUpdateResponseData

        public init(data: Datadog.SecureEmbedUpdateResponseData) {
            self.data = data
        }
    }
}
