public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsArchiveOrderDefinition: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LogsArchiveOrderAttributes
        public let type: Datadog.LogsArchiveOrderDefinition.TypeValue

        public init(attributes: Datadog.LogsArchiveOrderAttributes) {
            self.attributes = attributes
            self.type = .archiveOrder
        }

        private init(attributes: Datadog.LogsArchiveOrderAttributes, type: Datadog.LogsArchiveOrderDefinition.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LogsArchiveOrderDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsArchiveOrderDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case archiveOrder = "archive_order"
    }
}
