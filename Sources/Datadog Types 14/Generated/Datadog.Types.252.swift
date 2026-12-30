public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretRuleDataAttributesMatchValidation: Hashable, Sendable, JSON.Coded {
        public var endpoint: String?
        public var hosts: [String]?
        public var httpMethod: String?
        public var invalidHttpStatusCode: [Datadog.SecretRuleDataAttributesMatchValidationInvalidHttpStatusCodeItems]?
        public var requestHeaders: [String: String]?
        public var timeoutSeconds: Int64?
        public var type: String?
        public var validHttpStatusCode: [Datadog.SecretRuleDataAttributesMatchValidationValidHttpStatusCodeItems]?

        public init(
            endpoint: String? = nil,
            hosts: [String]? = nil,
            httpMethod: String? = nil,
            invalidHttpStatusCode: [Datadog.SecretRuleDataAttributesMatchValidationInvalidHttpStatusCodeItems]? = nil,
            requestHeaders: [String: String]? = nil,
            timeoutSeconds: Int64? = nil,
            type: String? = nil,
            validHttpStatusCode: [Datadog.SecretRuleDataAttributesMatchValidationValidHttpStatusCodeItems]? = nil
        ) {
            self.endpoint = endpoint
            self.hosts = hosts
            self.httpMethod = httpMethod
            self.invalidHttpStatusCode = invalidHttpStatusCode
            self.requestHeaders = requestHeaders
            self.timeoutSeconds = timeoutSeconds
            self.type = type
            self.validHttpStatusCode = validHttpStatusCode
        }
    }
}
