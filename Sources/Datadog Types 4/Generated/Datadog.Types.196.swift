public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationMonitor: Hashable, Sendable, JSON.Coded {
        public var autoResolveEnabled: Bool?
        public var caseTypeId: String?
        public var enabled: Bool?
        public var handle: String?

        public init(autoResolveEnabled: Bool? = nil, caseTypeId: String? = nil, enabled: Bool? = nil, handle: String? = nil) {
            self.autoResolveEnabled = autoResolveEnabled
            self.caseTypeId = caseTypeId
            self.enabled = enabled
            self.handle = handle
        }
    }
}
