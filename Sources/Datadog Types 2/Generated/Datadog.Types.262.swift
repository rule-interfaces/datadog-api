public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudWorkloadSecurityAgentRuleActionCoreDump: Hashable, Sendable, JSON.Coded {
        public var dentry: Bool?
        public var mount: Bool?
        public var noCompression: Bool?
        public var process: Bool?

        public init(dentry: Bool? = nil, mount: Bool? = nil, noCompression: Bool? = nil, process: Bool? = nil) {
            self.dentry = dentry
            self.mount = mount
            self.noCompression = noCompression
            self.process = process
        }
    }
}
