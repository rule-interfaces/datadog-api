public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityDataScannerCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var tags: Datadog.ApplicationSecurityDataScannerTags
        public var description: String?
        public var key: Datadog.ApplicationSecurityDataScannerCondition?
        public var value: Datadog.ApplicationSecurityDataScannerCondition?

        public init(
            name: String,
            tags: Datadog.ApplicationSecurityDataScannerTags,
            description: String? = nil,
            key: Datadog.ApplicationSecurityDataScannerCondition? = nil,
            value: Datadog.ApplicationSecurityDataScannerCondition? = nil
        ) {
            self.name = name
            self.tags = tags
            self.description = description
            self.key = key
            self.value = value
        }
    }
}
