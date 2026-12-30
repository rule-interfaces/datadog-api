public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMArchiveSession: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMArchiveSessionAttributes
        public var id: String
        public let type: Datadog.RUMArchiveSession.TypeValue

        public init(attributes: Datadog.RUMArchiveSessionAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .rumArchiveSession
        }

        private init(attributes: Datadog.RUMArchiveSessionAttributes, id: String, type: Datadog.RUMArchiveSession.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RUMArchiveSession.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMArchiveSession {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rumArchiveSession = "rum_archive_session"
    }
}
