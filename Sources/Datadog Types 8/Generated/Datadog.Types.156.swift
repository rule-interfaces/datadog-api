public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestOptimizationFlakyTestsManagementPoliciesBranchRule: Hashable, Sendable, JSON.Coded {
        public var branches: [String]?
        public var enabled: Bool?
        public var excludedBranches: [String]?
        public var excludedTestServices: [String]?

        public init(branches: [String]? = nil, enabled: Bool? = nil, excludedBranches: [String]? = nil, excludedTestServices: [String]? = nil) {
            self.branches = branches
            self.enabled = enabled
            self.excludedBranches = excludedBranches
            self.excludedTestServices = excludedTestServices
        }
    }
}
