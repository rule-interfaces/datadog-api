public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedSuitesRequestDeleteAttributes: Hashable, Sendable, JSON.Coded {
        public var publicIds: [String]
        public var forceDeleteDependencies: Bool?

        public init(publicIds: [String], forceDeleteDependencies: Bool? = nil) {
            self.publicIds = publicIds
            self.forceDeleteDependencies = forceDeleteDependencies
        }
    }
}
