public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HeatgridTextFormatReplaceAll: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.HeatgridTextFormatReplaceAll.TypeValue
        public var with: String

        public init(with: String) {
            self.with = with
            self.type = .all
        }

        private init(type: Datadog.HeatgridTextFormatReplaceAll.TypeValue, with: String) {
            self.type = type
            self.with = with
        }
    }
}

extension Datadog.HeatgridTextFormatReplaceAll.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.HeatgridTextFormatReplaceAll {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case all
    }
}
