public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultLocation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var version: String?
        public var workerId: String?

        public init(id: String? = nil, name: String? = nil, version: String? = nil, workerId: String? = nil) {
            self.id = id
            self.name = name
            self.version = version
            self.workerId = workerId
        }
    }
}
