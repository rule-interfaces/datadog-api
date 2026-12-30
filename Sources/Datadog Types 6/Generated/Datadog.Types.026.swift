public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceFilterAttributes: Hashable, Sendable, JSON.Coded {
        public var cloudProvider: [String: [String: [String]]]
        public var uuid: String?

        public init(cloudProvider: [String: [String: [String]]], uuid: String? = nil) {
            self.cloudProvider = cloudProvider
            self.uuid = uuid
        }
    }
}
