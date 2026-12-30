import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowListInstancesResponseMetaPage: Hashable, Sendable, JSON.Coded {
        @Named("totalCount")
        public var totalCount: Int64?
        @Rest
        public var additional: [String: JSON]

        public init(totalCount: Int64? = nil, additional: [String: JSON] = [:]) {
            self.totalCount = totalCount
            self.additional = additional
        }
    }
}
