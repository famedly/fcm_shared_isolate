import Flutter
import UserNotifications
import XCTest

@testable import fcm_shared_isolate

class RunnerTests: XCTestCase {
    private let messenger = MessengerStub()
    private lazy var plugin = FcmSharedIsolatePlugin(
        channel: FlutterMethodChannel(name: "fcm_shared_isolate", binaryMessenger: messenger)
    )

    func testLeavesOtherPluginsNotificationsUnanswered() throws {
        let answers = try present(userInfo: ["payload": "local"])

        XCTAssertEqual(answers, [], "answering first hides the notification of the plugin that owns it")
        XCTAssertEqual(messenger.sent, 0)
    }

    func testForwardsAndHidesFcmMessages() throws {
        let answers = try present(userInfo: ["google.c.sender.id": "1", "room_id": "!room"])

        XCTAssertEqual(answers, [[]])
        XCTAssertEqual(messenger.sent, 1)
    }

    private func present(userInfo: [AnyHashable: Any]) throws -> [UNNotificationPresentationOptions] {
        let content = UNMutableNotificationContent()
        content.userInfo = userInfo
        let request = UNNotificationRequest(identifier: "1", content: content, trigger: nil)
        let notification = try XCTUnwrap(UNNotification(coder: NotificationCoder(request: request)))

        var answers: [UNNotificationPresentationOptions] = []
        plugin.userNotificationCenter(.current(), willPresent: notification) { answers.append($0) }
        return answers
    }
}

/// UNNotification has no public initializer, only NSCoding.
private class NotificationCoder: NSCoder {
    private let request: UNNotificationRequest

    init(request: UNNotificationRequest) {
        self.request = request
    }

    override var allowsKeyedCoding: Bool { true }
    override func containsValue(forKey _: String) -> Bool { true }
    override func decodeInt64(forKey _: String) -> Int64 { 0 }
    override func decodeBool(forKey _: String) -> Bool { false }
    override func decodeObject(forKey key: String) -> Any? { value(key) }

    private func value(_ key: String) -> Any? {
        switch key {
        case "request": return request
        case "date": return Date()
        default: return nil
        }
    }
}

private class MessengerStub: NSObject, FlutterBinaryMessenger {
    private(set) var sent = 0

    func send(onChannel _: String, message _: Data?) { sent += 1 }
    func send(onChannel _: String, message _: Data?, binaryReply _: FlutterBinaryReply?) { sent += 1 }
    func setMessageHandlerOnChannel(
        _: String, binaryMessageHandler _: FlutterBinaryMessageHandler?
    ) -> FlutterBinaryMessengerConnection { 0 }
    func cleanUpConnection(_: FlutterBinaryMessengerConnection) {}
}
