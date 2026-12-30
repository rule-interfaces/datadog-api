public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_21
public import Datadog_Types_22
public import Datadog_Types_23
public import Datadog_Types_9
public import JSON

extension Datadog {
    public enum ActionConnectionIntegrationUpdate: Hashable, Sendable, JSON.Coded {
        indirect case awsIntegrationUpdate(Datadog.AWSIntegrationUpdate)
        indirect case anthropicIntegrationUpdate(Datadog.AnthropicIntegrationUpdate)
        indirect case asanaIntegrationUpdate(Datadog.AsanaIntegrationUpdate)
        indirect case azureIntegrationUpdate(Datadog.AzureIntegrationUpdate)
        indirect case circleCiIntegrationUpdate(Datadog.CircleCIIntegrationUpdate)
        indirect case clickupIntegrationUpdate(Datadog.ClickupIntegrationUpdate)
        indirect case cloudflareIntegrationUpdate(Datadog.CloudflareIntegrationUpdate)
        indirect case configCatIntegrationUpdate(Datadog.ConfigCatIntegrationUpdate)
        indirect case datadogIntegrationUpdate(Datadog.DatadogIntegrationUpdate)
        indirect case fastlyIntegrationUpdate(Datadog.FastlyIntegrationUpdate)
        indirect case freshserviceIntegrationUpdate(Datadog.FreshserviceIntegrationUpdate)
        indirect case gcpIntegrationUpdate(Datadog.GCPIntegrationUpdate)
        indirect case geminiIntegrationUpdate(Datadog.GeminiIntegrationUpdate)
        indirect case githubIntegrationUpdate(Datadog.GithubIntegrationUpdate)
        indirect case gitlabIntegrationUpdate(Datadog.GitlabIntegrationUpdate)
        indirect case greyNoiseIntegrationUpdate(Datadog.GreyNoiseIntegrationUpdate)
        indirect case httpIntegrationUpdate(Datadog.HTTPIntegrationUpdate)
        indirect case launchDarklyIntegrationUpdate(Datadog.LaunchDarklyIntegrationUpdate)
        indirect case notionIntegrationUpdate(Datadog.NotionIntegrationUpdate)
        indirect case oktaIntegrationUpdate(Datadog.OktaIntegrationUpdate)
        indirect case openAiIntegrationUpdate(Datadog.OpenAIIntegrationUpdate)
        indirect case serviceNowIntegrationUpdate(Datadog.ServiceNowIntegrationUpdate)
        indirect case splitIntegrationUpdate(Datadog.SplitIntegrationUpdate)
        indirect case statsigIntegrationUpdate(Datadog.StatsigIntegrationUpdate)
        indirect case virusTotalIntegrationUpdate(Datadog.VirusTotalIntegrationUpdate)
        case other(JSON)
    }
}

extension Datadog.ActionConnectionIntegrationUpdate {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("AWS") { return .awsIntegrationUpdate(try Datadog.AWSIntegrationUpdate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Anthropic") { return .anthropicIntegrationUpdate(try Datadog.AnthropicIntegrationUpdate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Asana") { return .asanaIntegrationUpdate(try Datadog.AsanaIntegrationUpdate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Azure") { return .azureIntegrationUpdate(try Datadog.AzureIntegrationUpdate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("CircleCI") { return .circleCiIntegrationUpdate(try Datadog.CircleCIIntegrationUpdate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Clickup") { return .clickupIntegrationUpdate(try Datadog.ClickupIntegrationUpdate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Cloudflare") { return .cloudflareIntegrationUpdate(try Datadog.CloudflareIntegrationUpdate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ConfigCat") { return .configCatIntegrationUpdate(try Datadog.ConfigCatIntegrationUpdate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Datadog") { return .datadogIntegrationUpdate(try Datadog.DatadogIntegrationUpdate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Fastly") { return .fastlyIntegrationUpdate(try Datadog.FastlyIntegrationUpdate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Freshservice") { return .freshserviceIntegrationUpdate(try Datadog.FreshserviceIntegrationUpdate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("GCP") { return .gcpIntegrationUpdate(try Datadog.GCPIntegrationUpdate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Gemini") { return .geminiIntegrationUpdate(try Datadog.GeminiIntegrationUpdate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Github") { return .githubIntegrationUpdate(try Datadog.GithubIntegrationUpdate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Gitlab") { return .gitlabIntegrationUpdate(try Datadog.GitlabIntegrationUpdate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("GreyNoise") { return .greyNoiseIntegrationUpdate(try Datadog.GreyNoiseIntegrationUpdate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("HTTP") { return .httpIntegrationUpdate(try Datadog.HTTPIntegrationUpdate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("LaunchDarkly") { return .launchDarklyIntegrationUpdate(try Datadog.LaunchDarklyIntegrationUpdate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Notion") { return .notionIntegrationUpdate(try Datadog.NotionIntegrationUpdate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Okta") { return .oktaIntegrationUpdate(try Datadog.OktaIntegrationUpdate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("OpenAI") { return .openAiIntegrationUpdate(try Datadog.OpenAIIntegrationUpdate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ServiceNow") { return .serviceNowIntegrationUpdate(try Datadog.ServiceNowIntegrationUpdate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Split") { return .splitIntegrationUpdate(try Datadog.SplitIntegrationUpdate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Statsig") { return .statsigIntegrationUpdate(try Datadog.StatsigIntegrationUpdate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("VirusTotal") { return .virusTotalIntegrationUpdate(try Datadog.VirusTotalIntegrationUpdate.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .awsIntegrationUpdate(let value): try Datadog.AWSIntegrationUpdate.coder.json(value)
                case .anthropicIntegrationUpdate(let value): try Datadog.AnthropicIntegrationUpdate.coder.json(value)
                case .asanaIntegrationUpdate(let value): try Datadog.AsanaIntegrationUpdate.coder.json(value)
                case .azureIntegrationUpdate(let value): try Datadog.AzureIntegrationUpdate.coder.json(value)
                case .circleCiIntegrationUpdate(let value): try Datadog.CircleCIIntegrationUpdate.coder.json(value)
                case .clickupIntegrationUpdate(let value): try Datadog.ClickupIntegrationUpdate.coder.json(value)
                case .cloudflareIntegrationUpdate(let value): try Datadog.CloudflareIntegrationUpdate.coder.json(value)
                case .configCatIntegrationUpdate(let value): try Datadog.ConfigCatIntegrationUpdate.coder.json(value)
                case .datadogIntegrationUpdate(let value): try Datadog.DatadogIntegrationUpdate.coder.json(value)
                case .fastlyIntegrationUpdate(let value): try Datadog.FastlyIntegrationUpdate.coder.json(value)
                case .freshserviceIntegrationUpdate(let value): try Datadog.FreshserviceIntegrationUpdate.coder.json(value)
                case .gcpIntegrationUpdate(let value): try Datadog.GCPIntegrationUpdate.coder.json(value)
                case .geminiIntegrationUpdate(let value): try Datadog.GeminiIntegrationUpdate.coder.json(value)
                case .githubIntegrationUpdate(let value): try Datadog.GithubIntegrationUpdate.coder.json(value)
                case .gitlabIntegrationUpdate(let value): try Datadog.GitlabIntegrationUpdate.coder.json(value)
                case .greyNoiseIntegrationUpdate(let value): try Datadog.GreyNoiseIntegrationUpdate.coder.json(value)
                case .httpIntegrationUpdate(let value): try Datadog.HTTPIntegrationUpdate.coder.json(value)
                case .launchDarklyIntegrationUpdate(let value): try Datadog.LaunchDarklyIntegrationUpdate.coder.json(value)
                case .notionIntegrationUpdate(let value): try Datadog.NotionIntegrationUpdate.coder.json(value)
                case .oktaIntegrationUpdate(let value): try Datadog.OktaIntegrationUpdate.coder.json(value)
                case .openAiIntegrationUpdate(let value): try Datadog.OpenAIIntegrationUpdate.coder.json(value)
                case .serviceNowIntegrationUpdate(let value): try Datadog.ServiceNowIntegrationUpdate.coder.json(value)
                case .splitIntegrationUpdate(let value): try Datadog.SplitIntegrationUpdate.coder.json(value)
                case .statsigIntegrationUpdate(let value): try Datadog.StatsigIntegrationUpdate.coder.json(value)
                case .virusTotalIntegrationUpdate(let value): try Datadog.VirusTotalIntegrationUpdate.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
