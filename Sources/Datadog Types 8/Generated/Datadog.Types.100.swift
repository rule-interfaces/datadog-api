public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsApiMultistepParentTestAttributes: Hashable, Sendable, JSON.Coded {
        public var childName: String?
        public var childPublicId: String?
        public var monitorId: Int64?
        public var name: String?
        public var overallState: Int64?
        public var overallStateModified: String?
        public var publicId: String?

        public init(
            childName: String? = nil,
            childPublicId: String? = nil,
            monitorId: Int64? = nil,
            name: String? = nil,
            overallState: Int64? = nil,
            overallStateModified: String? = nil,
            publicId: String? = nil
        ) {
            self.childName = childName
            self.childPublicId = childPublicId
            self.monitorId = monitorId
            self.name = name
            self.overallState = overallState
            self.overallStateModified = overallStateModified
            self.publicId = publicId
        }
    }
}
