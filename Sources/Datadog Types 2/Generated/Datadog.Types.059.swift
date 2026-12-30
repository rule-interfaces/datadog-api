public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePageResponseData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CreatePageResponseData.TypeValue
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
            self.type = .pages
        }

        private init(type: Datadog.CreatePageResponseData.TypeValue, id: String?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.CreatePageResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreatePageResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pages
    }
}
