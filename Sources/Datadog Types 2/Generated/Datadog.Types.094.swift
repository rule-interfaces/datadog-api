public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFrameworkDataHandleAndVersion: Hashable, Sendable, JSON.Coded {
        public var handle: String?
        public var version: String?

        public init(handle: String? = nil, version: String? = nil) {
            self.handle = handle
            self.version = version
        }
    }
}
