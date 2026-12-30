public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityDataScannerUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var isEnabled: Bool
        public var description: String?
        public var key: Datadog.ApplicationSecurityDataScannerCondition?
        public var name: String?
        public var tags: Datadog.ApplicationSecurityDataScannerTags?
        public var value: Datadog.ApplicationSecurityDataScannerCondition?

        public init(
            isEnabled: Bool,
            description: String? = nil,
            key: Datadog.ApplicationSecurityDataScannerCondition? = nil,
            name: String? = nil,
            tags: Datadog.ApplicationSecurityDataScannerTags? = nil,
            value: Datadog.ApplicationSecurityDataScannerCondition? = nil
        ) {
            self.isEnabled = isEnabled
            self.description = description
            self.key = key
            self.name = name
            self.tags = tags
            self.value = value
        }
    }
}
