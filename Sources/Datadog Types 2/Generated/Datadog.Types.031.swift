public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomCostUploadResponseMeta: Hashable, Sendable, JSON.Coded {
        public var version: String?

        public init(version: String? = nil) {
            self.version = version
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomCostGetResponseMeta: Hashable, Sendable, JSON.Coded {
        public var version: String?

        public init(version: String? = nil) {
            self.version = version
        }
    }
}
