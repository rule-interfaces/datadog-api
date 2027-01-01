public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMApplicationCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var apmRumFlatSamplingReplayEnabled: Bool?
        public var apmRumFlatSamplingReplaySampleRate: Double?
        public var createDefaultRetentionFilters: Bool?
        public var errorTrackingExclusionFilterEnabled: Bool?
        public var productAnalyticsReplaySampleRate: Int32?
        public var productAnalyticsRetentionState: Datadog.RUMApplicationCreateAttributes.ProductAnalyticsRetentionState?
        public var rumEventProcessingState: Datadog.RUMApplicationCreateAttributes.RumEventProcessingState?
        public var tags: [String]?
        public var type: Datadog.RUMApplicationCreateAttributes.TypeValue?

        public init(
            name: String,
            apmRumFlatSamplingReplayEnabled: Bool? = nil,
            apmRumFlatSamplingReplaySampleRate: Double? = nil,
            createDefaultRetentionFilters: Bool? = nil,
            errorTrackingExclusionFilterEnabled: Bool? = nil,
            productAnalyticsReplaySampleRate: Int32? = nil,
            productAnalyticsRetentionState: Datadog.RUMApplicationCreateAttributes.ProductAnalyticsRetentionState? = nil,
            rumEventProcessingState: Datadog.RUMApplicationCreateAttributes.RumEventProcessingState? = nil,
            tags: [String]? = nil,
            type: Datadog.RUMApplicationCreateAttributes.TypeValue? = nil
        ) {
            self.name = name
            self.apmRumFlatSamplingReplayEnabled = apmRumFlatSamplingReplayEnabled
            self.apmRumFlatSamplingReplaySampleRate = apmRumFlatSamplingReplaySampleRate
            self.createDefaultRetentionFilters = createDefaultRetentionFilters
            self.errorTrackingExclusionFilterEnabled = errorTrackingExclusionFilterEnabled
            self.productAnalyticsReplaySampleRate = productAnalyticsReplaySampleRate
            self.productAnalyticsRetentionState = productAnalyticsRetentionState
            self.rumEventProcessingState = rumEventProcessingState
            self.tags = tags
            self.type = type
        }
    }
}

extension Datadog.RUMApplicationCreateAttributes.ProductAnalyticsRetentionState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MAX": .max
            case "NONE": .none
            case "PREVIEW": .preview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .max: "MAX"
        case .none: "NONE"
        case .preview: "PREVIEW"
        case .other(let value): value
        }
    }
}

extension Datadog.RUMApplicationCreateAttributes.RumEventProcessingState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL": .all
            case "ERROR_FOCUSED_MODE": .errorFocusedMode
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "ALL"
        case .errorFocusedMode: "ERROR_FOCUSED_MODE"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Datadog.RUMApplicationCreateAttributes.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "browser": .browser
            case "ios": .ios
            case "android": .android
            case "react-native": .reactNative
            case "flutter": .flutter
            case "roku": .roku
            case "electron": .electron
            case "unity": .unity
            case "kotlin-multiplatform": .kotlinMultiplatform
            case "react": .react
            case "nextjs": .nextjs
            case "angular": .angular
            case "vuejs": .vuejs
            case "nuxt": .nuxt
            case "tanstack": .tanstack
            case "maui": .maui
            case "salesforce-lwc": .salesforceLwc
            case "shopify": .shopify
            case "cpp": .cpp
            case "unreal": .unreal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .browser: "browser"
        case .ios: "ios"
        case .android: "android"
        case .reactNative: "react-native"
        case .flutter: "flutter"
        case .roku: "roku"
        case .electron: "electron"
        case .unity: "unity"
        case .kotlinMultiplatform: "kotlin-multiplatform"
        case .react: "react"
        case .nextjs: "nextjs"
        case .angular: "angular"
        case .vuejs: "vuejs"
        case .nuxt: "nuxt"
        case .tanstack: "tanstack"
        case .maui: "maui"
        case .salesforceLwc: "salesforce-lwc"
        case .shopify: "shopify"
        case .cpp: "cpp"
        case .unreal: "unreal"
        case .other(let value): value
        }
    }
}

extension Datadog.RUMApplicationCreateAttributes {
    public enum ProductAnalyticsRetentionState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case max
        case none
        case preview
        case other(String)
    }
}

extension Datadog.RUMApplicationCreateAttributes {
    public enum RumEventProcessingState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case errorFocusedMode
        case none
        case other(String)
    }
}

extension Datadog.RUMApplicationCreateAttributes {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case browser
        case ios
        case android
        case reactNative
        case flutter
        case roku
        case electron
        case unity
        case kotlinMultiplatform
        case react
        case nextjs
        case angular
        case vuejs
        case nuxt
        case tanstack
        case maui
        case salesforceLwc
        case shopify
        case cpp
        case unreal
        case other(String)
    }
}
