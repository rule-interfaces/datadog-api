public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipEvidenceResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OwnershipEvidenceData

        public init(data: Datadog.OwnershipEvidenceData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipInferenceResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OwnershipInferenceData

        public init(data: Datadog.OwnershipInferenceData) {
            self.data = data
        }
    }
}
