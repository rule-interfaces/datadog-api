import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataScalarColumn: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.DataScalarColumn.TypeValue.number)
        public let type: Datadog.DataScalarColumn.TypeValue
        public var meta: Datadog.ScalarMeta?
        public var name: String?
        public var values: [Double?]?

        public init(meta: Datadog.ScalarMeta? = nil, name: String? = nil, values: [Double?]? = nil) {
            self.meta = meta
            self.name = name
            self.values = values
            self.type = .number
        }

        private init(type: Datadog.DataScalarColumn.TypeValue, meta: Datadog.ScalarMeta?, name: String?, values: [Double?]?) {
            self.type = type
            self.meta = meta
            self.name = name
            self.values = values
        }
    }
}

extension Datadog.DataScalarColumn.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DataScalarColumn {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case number
    }
}
