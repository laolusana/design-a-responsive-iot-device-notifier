pragma solidity ^0.8.0;

contract IoTDeviceNotifier {
    // Mapping of device IDs to notification status
    mapping (string => bool) public deviceNotifications;

    // Event emitted when a device notification is triggered
    event NotificationTriggered(string deviceId, bool notificationStatus);

    // Function to set notification status for a device
    function setNotificationStatus(string memory _deviceId, bool _notificationStatus) public {
        deviceNotifications[_deviceId] = _notificationStatus;
        emit NotificationTriggered(_deviceId, _notificationStatus);
    }

    // Function to get notification status for a device
    function getNotificationStatus(string memory _deviceId) public view returns (bool) {
        return deviceNotifications[_deviceId];
    }

    // API Specification for IoT Device Notifier

    // API Endpoint: GET /devices
    // Returns a list of all device IDs with their corresponding notification status
    function getDevices() public view returns (string[] memory, bool[] memory) {
        // TO DO: Implement logic to retrieve all device IDs and notification status
    }

    // API Endpoint: GET /devices/:deviceId
    // Returns the notification status for a specific device ID
    function getDevice(string memory _deviceId) public view returns (bool) {
        return getNotificationStatus(_deviceId);
    }

    // API Endpoint: POST /devices/:deviceId
    // Triggers a notification for a specific device ID
    function triggerNotification(string memory _deviceId) public {
        setNotificationStatus(_deviceId, true);
    }

    // API Endpoint: PUT /devices/:deviceId
    // Updates the notification status for a specific device ID
    function updateNotificationStatus(string memory _deviceId, bool _notificationStatus) public {
        setNotificationStatus(_deviceId, _notificationStatus);
    }

    // API Endpoint: DELETE /devices/:deviceId
    // Deletes the notification status for a specific device ID
    function deleteNotification(string memory _deviceId) public {
        delete deviceNotifications[_deviceId];
    }
}