public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.TagData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .tag
        }

        private init(id: String, type: Datadog.TagData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.TagData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TagData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tag
    }
}
