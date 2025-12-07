const { DataTypes } = require('sequelize');
const { sequelize } = require('../config/database');

const Contact = sequelize.define('Contact', {
    id: {
        type: DataTypes.INTEGER,
        primaryKey: true,
        autoIncrement: true
    },
    name: {
        type: DataTypes.STRING,
        allowNull: false,
        validate: {
            notEmpty: {
                msg: 'Please provide your name'
            }
        }
    },
    email: {
        type: DataTypes.STRING,
        allowNull: false,
        validate: {
            isEmail: {
                msg: 'Please provide a valid email'
            },
            notEmpty: {
                msg: 'Please provide your email'
            }
        }
    },
    phone: {
        type: DataTypes.STRING,
        allowNull: true
    },
    subject: {
        type: DataTypes.STRING,
        allowNull: false,
        validate: {
            notEmpty: {
                msg: 'Please provide a subject'
            }
        }
    },
    message: {
        type: DataTypes.TEXT,
        allowNull: false,
        validate: {
            notEmpty: {
                msg: 'Please provide a message'
            }
        }
    },
    status: {
        type: DataTypes.ENUM('new', 'read', 'replied', 'archived'),
        defaultValue: 'new'
    }
}, {
    tableName: 'contacts',
    timestamps: true,
    underscored: true
});

module.exports = Contact;
