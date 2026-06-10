import Foundation

protocol MaskLiveActivityServiceProtocol {
    func start(opacity: Int) async
    func update(opacity: Int) async
    func stop() async
}

#if canImport(ActivityKit)
import ActivityKit

@available(iOS 16.1, *)
struct MaskLiveActivityAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        let opacity: Int
    }

    let title: String
}
#endif

final class MaskLiveActivityService: MaskLiveActivityServiceProtocol {
    #if canImport(ActivityKit)
    @available(iOS 16.1, *)
    private var activity: Activity<MaskLiveActivityAttributes>?
    #endif

    func start(opacity: Int) async {
        #if canImport(ActivityKit)
        guard #available(iOS 16.1, *) else { return }

        let attributes = MaskLiveActivityAttributes(title: "Night Veil")
        let contentState = MaskLiveActivityAttributes.ContentState(opacity: MaskOpacity.coerce(opacity))

        do {
            activity = try Activity.request(
                attributes: attributes,
                contentState: contentState,
                pushType: nil
            )
        } catch {
            activity = nil
        }
        #endif
    }

    func update(opacity: Int) async {
        #if canImport(ActivityKit)
        guard #available(iOS 16.1, *), let activity else { return }
        let contentState = MaskLiveActivityAttributes.ContentState(opacity: MaskOpacity.coerce(opacity))
        await activity.update(using: contentState)
        #endif
    }

    func stop() async {
        #if canImport(ActivityKit)
        guard #available(iOS 16.1, *), let activity else { return }
        await activity.end(dismissalPolicy: .immediate)
        self.activity = nil
        #endif
    }
}
