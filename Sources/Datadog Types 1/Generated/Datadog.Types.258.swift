public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseManagementProjectData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.CaseManagementProjectData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .projects
        }

        private init(id: String, type: Datadog.CaseManagementProjectData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CaseManagementProjectData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseManagementProjectData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projects
    }
}
