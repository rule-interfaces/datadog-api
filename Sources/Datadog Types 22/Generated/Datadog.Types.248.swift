public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetRespDataAttributes: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var name: String
        public var position: Int32
        public var rules: [Datadog.RulesetRespDataAttributesRulesItems]
        public var version: Int64
        public var created: Datadog.RulesetRespDataAttributesCreated?
        public var lastModifiedUserUuid: String?
        public var modified: Datadog.RulesetRespDataAttributesModified?
        public var processingStatus: String?

        public init(
            enabled: Bool,
            name: String,
            position: Int32,
            rules: [Datadog.RulesetRespDataAttributesRulesItems],
            version: Int64,
            created: Datadog.RulesetRespDataAttributesCreated? = nil,
            lastModifiedUserUuid: String? = nil,
            modified: Datadog.RulesetRespDataAttributesModified? = nil,
            processingStatus: String? = nil
        ) {
            self.enabled = enabled
            self.name = name
            self.position = position
            self.rules = rules
            self.version = version
            self.created = created
            self.lastModifiedUserUuid = lastModifiedUserUuid
            self.modified = modified
            self.processingStatus = processingStatus
        }
    }
}
