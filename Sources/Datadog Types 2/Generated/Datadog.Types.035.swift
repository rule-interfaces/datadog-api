public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostTagMetadataMonth: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.CostTagMetadataMonth.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .costTagMetadataMonth
        }

        private init(id: String, type: Datadog.CostTagMetadataMonth.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CostTagMetadataMonth.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CostTagMetadataMonth {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case costTagMetadataMonth = "cost_tag_metadata_month"
    }
}
