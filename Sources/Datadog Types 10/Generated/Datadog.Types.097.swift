public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsmUnifiedHostData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CsmUnifiedHostAttributes
        public var id: String
        public let type: Datadog.CsmUnifiedHostData.TypeValue

        public init(attributes: Datadog.CsmUnifiedHostAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .unifiedHost
        }

        private init(attributes: Datadog.CsmUnifiedHostAttributes, id: String, type: Datadog.CsmUnifiedHostData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CsmUnifiedHostData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CsmUnifiedHostData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unifiedHost = "unified_host"
    }
}
