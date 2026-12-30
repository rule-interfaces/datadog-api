public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidateV2Attributes: Hashable, Sendable, JSON.Coded {
        public var apiKeyId: String
        public var apiKeyScopes: [String]
        public var valid: Bool
        public var orgUuid: String?

        public init(apiKeyId: String, apiKeyScopes: [String], valid: Bool, orgUuid: String? = nil) {
            self.apiKeyId = apiKeyId
            self.apiKeyScopes = apiKeyScopes
            self.valid = valid
            self.orgUuid = orgUuid
        }
    }
}
