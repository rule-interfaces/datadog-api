public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseWatcher: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var relationships: Datadog.CaseWatcherRelationships
        public let type: Datadog.CaseWatcher.TypeValue

        public init(id: String, relationships: Datadog.CaseWatcherRelationships) {
            self.id = id
            self.relationships = relationships
            self.type = .watcher
        }

        private init(id: String, relationships: Datadog.CaseWatcherRelationships, type: Datadog.CaseWatcher.TypeValue) {
            self.id = id
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.CaseWatcher.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseWatcher {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case watcher
    }
}
