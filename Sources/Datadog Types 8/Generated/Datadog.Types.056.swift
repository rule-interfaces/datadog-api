import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsBrowserTestRumSettings: Hashable, Sendable, JSON.Coded {
        @Named("isEnabled")
        public var isEnabled: Bool
        @Named("applicationId")
        public var applicationId: String?
        @Named("clientTokenId")
        public var clientTokenId: Int64?

        public init(isEnabled: Bool, applicationId: String? = nil, clientTokenId: Int64? = nil) {
            self.isEnabled = isEnabled
            self.applicationId = applicationId
            self.clientTokenId = clientTokenId
        }
    }
}
