import { useState, useEffect } from 'react';
import { Link } from 'react-router-dom';
import './Admin.css';

const Admin = () => {
    const [bookings, setBookings] = useState([]);
    const [loading, setLoading] = useState(true);
    const [activeTab, setActiveTab] = useState('bookings');

    useEffect(() => {
        fetchBookings();
    }, []);

    const fetchBookings = async () => {
        try {
            const response = await fetch('http://localhost:5000/api/bookings');
            const data = await response.json();
            setBookings(data);
            setLoading(false);
        } catch (error) {
            console.error('Error fetching bookings:', error);
            setLoading(false);
        }
    };

    const formatDate = (dateString) => {
        return new Date(dateString).toLocaleDateString('en-US', {
            year: 'numeric',
            month: 'short',
            day: 'numeric'
        });
    };

    const getStatusColor = (status) => {
        switch (status) {
            case 'Confirmed': return '#28a745';
            case 'Pending': return '#ffc107';
            case 'Cancelled': return '#dc3545';
            default: return '#6c757d';
        }
    };

    return (
        <div className="admin-page">
            <div className="admin-header">
                <h1>Admin Dashboard</h1>
                <Link to="/" className="btn-back-home">Back to Website</Link>
            </div>

            <div className="admin-tabs">
                <button
                    className={activeTab === 'bookings' ? 'tab active' : 'tab'}
                    onClick={() => setActiveTab('bookings')}
                >
                    Bookings ({bookings.length})
                </button>
                <button
                    className={activeTab === 'stats' ? 'tab active' : 'tab'}
                    onClick={() => setActiveTab('stats')}
                >
                    Statistics
                </button>
            </div>

            {activeTab === 'bookings' && (
                <div className="admin-content">
                    {loading ? (
                        <div className="loading">Loading bookings...</div>
                    ) : bookings.length === 0 ? (
                        <div className="no-bookings">
                            <p>No bookings yet.</p>
                        </div>
                    ) : (
                        <div className="bookings-table-container">
                            <table className="bookings-table">
                                <thead>
                                    <tr>
                                        <th>Guest Name</th>
                                        <th>Email</th>
                                        <th>Phone</th>
                                        <th>Check-In</th>
                                        <th>Check-Out</th>
                                        <th>Guests</th>
                                        <th>Total Price</th>
                                        <th>Status</th>
                                        <th>Payment</th>
                                        <th>Created</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    {bookings.map((booking) => (
                                        <tr key={booking._id}>
                                            <td>{booking.guestName}</td>
                                            <td>{booking.guestEmail}</td>
                                            <td>{booking.guestPhone}</td>
                                            <td>{formatDate(booking.checkInDate)}</td>
                                            <td>{formatDate(booking.checkOutDate)}</td>
                                            <td>{booking.guests || 'N/A'}</td>
                                            <td>${booking.totalPrice}</td>
                                            <td>
                                                <span
                                                    className="status-badge"
                                                    style={{ backgroundColor: getStatusColor(booking.status) }}
                                                >
                                                    {booking.status}
                                                </span>
                                            </td>
                                            <td>
                                                <span
                                                    className="status-badge"
                                                    style={{ backgroundColor: booking.paymentStatus === 'Paid' ? '#28a745' : '#ffc107' }}
                                                >
                                                    {booking.paymentStatus}
                                                </span>
                                            </td>
                                            <td>{formatDate(booking.createdAt)}</td>
                                        </tr>
                                    ))}
                                </tbody>
                            </table>
                        </div>
                    )}
                </div>
            )}

            {activeTab === 'stats' && (
                <div className="admin-content">
                    <div className="stats-grid">
                        <div className="stat-card">
                            <h3>Total Bookings</h3>
                            <p className="stat-number">{bookings.length}</p>
                        </div>
                        <div className="stat-card">
                            <h3>Pending</h3>
                            <p className="stat-number">
                                {bookings.filter(b => b.status === 'Pending').length}
                            </p>
                        </div>
                        <div className="stat-card">
                            <h3>Confirmed</h3>
                            <p className="stat-number">
                                {bookings.filter(b => b.status === 'Confirmed').length}
                            </p>
                        </div>
                        <div className="stat-card">
                            <h3>Total Revenue</h3>
                            <p className="stat-number">
                                ${bookings.reduce((sum, b) => sum + (b.totalPrice || 0), 0)}
                            </p>
                        </div>
                    </div>
                </div>
            )}
        </div>
    );
};

export default Admin;
