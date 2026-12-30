public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityDataScannerAttributes: Hashable, Sendable, JSON.Coded {
        public var isDefault: Bool
        public var isEnabled: Bool
        public var name: String
        public var description: String?
        public var key: Datadog.ApplicationSecurityDataScannerCondition?
        public var metadata: Datadog.ApplicationSecurityDataScannerMetadata?
        public var tags: Datadog.ApplicationSecurityDataScannerTags?
        public var value: Datadog.ApplicationSecurityDataScannerCondition?

        public init(
            isDefault: Bool,
            isEnabled: Bool,
            name: String,
            description: String? = nil,
            key: Datadog.ApplicationSecurityDataScannerCondition? = nil,
            metadata: Datadog.ApplicationSecurityDataScannerMetadata? = nil,
            tags: Datadog.ApplicationSecurityDataScannerTags? = nil,
            value: Datadog.ApplicationSecurityDataScannerCondition? = nil
        ) {
            self.isDefault = isDefault
            self.isEnabled = isEnabled
            self.name = name
            self.description = description
            self.key = key
            self.metadata = metadata
            self.tags = tags
            self.value = value
        }
    }
}
