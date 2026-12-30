public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArchiveSearchRehydrateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var rehydration: Datadog.ArchiveSearchRehydrateRequestRehydration

        public init(rehydration: Datadog.ArchiveSearchRehydrateRequestRehydration) {
            self.rehydration = rehydration
        }
    }
}
