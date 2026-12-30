public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOCorrectionResponseAttributesModifier: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var handle: String?
        public var name: String?

        public init(email: String? = nil, handle: String? = nil, name: String? = nil) {
            self.email = email
            self.handle = handle
            self.name = name
        }
    }
}
