public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudWorkloadSecurityAgentRuleKill: Hashable, Sendable, JSON.Coded {
        public var disableContainerDisarmer: Bool?
        public var disableExecutableDisarmer: Bool?
        public var scope: String?
        public var signal: String?

        public init(disableContainerDisarmer: Bool? = nil, disableExecutableDisarmer: Bool? = nil, scope: String? = nil, signal: String? = nil) {
            self.disableContainerDisarmer = disableContainerDisarmer
            self.disableExecutableDisarmer = disableExecutableDisarmer
            self.scope = scope
            self.signal = signal
        }
    }
}
