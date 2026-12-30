import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentNonDatadogCreator: Hashable, Sendable, JSON.Coded {
        @Named("image_48_px")
        public var image48Px: String?
        public var name: String?

        public init(image48Px: String? = nil, name: String? = nil) {
            self.image48Px = image48Px
            self.name = name
        }
    }
}
