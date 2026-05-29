// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v4.8.0/contracts/access/AccessControl.sol";
import "https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v4.8.0/contracts/token/ERC20/ERC20.sol";
import "https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v4.8.0/contracts/utils/ReentrancyGuard.sol";

/**
 * @title Decentralized Climate Resilience Marketplace
 * @author [Your Name]
 * @notice A decentralized, blockchain-based platform utilizing AI-driven climate modeling and IoT sensor data to create a resilient marketplace for climate risk management and sustainable infrastructure development.
 */
contract Main is AccessControl, ReentrancyGuard {
    // Define roles
    bytes32 public constant ADMIN_ROLE = keccak256("ADMIN_ROLE");
    bytes32 public constant USER_ROLE = keccak256("USER_ROLE");

    // Define events
    event NewProject(address indexed projectAddress, string projectName);
    event NewSensorData(address indexed sensorAddress, uint256 sensorData);

    // Define structs
    struct Project {
        address projectAddress;
        string projectName;
        uint256 projectFunding;
    }

    struct SensorData {
        address sensorAddress;
        uint256 sensorData;
    }

    // Define mappings
    mapping(address => Project) public projects;
    mapping(address => SensorData) public sensorData;

    // Define arrays
    address[] public projectAddresses;
    address[] public sensorAddresses;

    /**
     * @notice Initialize the contract with the admin role
     */
    constructor() {
        _grantRole(ADMIN_ROLE, msg.sender);
    }

    /**
     * @notice Create a new project
     * @param _projectName The name of the project
     * @param _projectFunding The funding for the project
     */
    function createProject(string memory _projectName, uint256 _projectFunding) public onlyRole(ADMIN_ROLE) {
        // Create a new project
        Project memory newProject = Project({
            projectAddress: address(this),
            projectName: _projectName,
            projectFunding: _projectFunding
        });

        // Add the project to the mapping
        projects[address(this)] = newProject;

        // Add the project address to the array
        projectAddresses.push(address(this));

        // Emit the NewProject event
        emit NewProject(address(this), _projectName);
    }

    /**
     * @notice Add new sensor data
     * @param _sensorData The sensor data
     */
    function addSensorData(uint256 _sensorData) public onlyRole(USER_ROLE) {
        // Create a new sensor data struct
        SensorData memory newSensorData = SensorData({
            sensorAddress: msg.sender,
            sensorData: _sensorData
        });

        // Add the sensor data to the mapping
        sensorData[msg.sender] = newSensorData;

        // Add the sensor address to the array
        sensorAddresses.push(msg.sender);

        // Emit the NewSensorData event
        emit NewSensorData(msg.sender, _sensorData);
    }

    /**
     * @notice Get the project funding
     * @param _projectAddress The address of the project
     * @return The project funding
     */
    function getProjectFunding(address _projectAddress) public view returns (uint256) {
        return projects[_projectAddress].projectFunding;
    }

    /**
     * @notice Get the sensor data
     * @param _sensorAddress The address of the sensor
     * @return The sensor data
     */
    function getSensorData(address _sensorAddress) public view returns (uint256) {
        return sensorData[_sensorAddress].sensorData;
    }
}