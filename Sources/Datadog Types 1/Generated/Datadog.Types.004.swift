public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseEmpty: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CaseEmpty.TypeValue

        public init() {
            self.type = .`case`
        }

        private init(type: Datadog.CaseEmpty.TypeValue) {
            self.type = type
        }
    }
}

extension Datadog.CaseEmpty.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseEmpty {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `case`
    }
}
