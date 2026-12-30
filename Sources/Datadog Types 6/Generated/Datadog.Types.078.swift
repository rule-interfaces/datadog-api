import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevertCustomRuleRevisionRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        @Named("currentRevision")
        public var currentRevision: String?
        @Named("revertToRevision")
        public var revertToRevision: String?

        public init(currentRevision: String? = nil, revertToRevision: String? = nil) {
            self.currentRevision = currentRevision
            self.revertToRevision = revertToRevision
        }
    }
}
