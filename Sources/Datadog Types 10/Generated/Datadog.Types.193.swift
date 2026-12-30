public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseManagementProject: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseManagementProjectData

        public init(data: Datadog.CaseManagementProjectData) {
            self.data = data
        }
    }
}
