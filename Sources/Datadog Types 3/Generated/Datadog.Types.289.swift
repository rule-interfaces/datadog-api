import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupScalarColumn: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.GroupScalarColumn.TypeValue.group)
        public let type: Datadog.GroupScalarColumn.TypeValue
        public var name: String?
        public var values: [[String]]?

        public init(name: String? = nil, values: [[String]]? = nil) {
            self.name = name
            self.values = values
            self.type = .group
        }

        private init(type: Datadog.GroupScalarColumn.TypeValue, name: String?, values: [[String]]?) {
            self.type = type
            self.name = name
            self.values = values
        }
    }
}

extension Datadog.GroupScalarColumn.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GroupScalarColumn {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case group
    }
}
