import Layout from '@/components/Layout';

export default function Events() {
    return (
        <Layout>
            <div className="bg-gray-50 min-h-screen">
                <div className="bg-gray-900 text-white py-20 text-center">
                    <h1 className="text-5xl font-serif font-bold mb-4">Events & Weddings</h1>
                    <p className="text-xl max-w-2xl mx-auto px-4">Create unforgettable memories in our historic venues with breathtaking views.</p>
                </div>

                <div className="container mx-auto px-4 py-16">
                    <div className="grid grid-cols-1 md:grid-cols-2 gap-12">
                        {/* Wedding Venue */}
                        <div className="bg-white rounded-lg shadow-lg overflow-hidden">
                            <div className="h-64 bg-gray-300 flex items-center justify-center text-gray-500">Image: Wedding Venue</div>
                            <div className="p-8">
                                <h2 className="text-3xl font-serif font-bold mb-4">Weddings</h2>
                                <p className="text-gray-600 mb-6">
                                    Say "I do" with a backdrop of Lake Erie. Our elegant ballrooms and rooftop terrace provide the perfect setting for your special day.
                                    We offer full-service catering and event planning to ensure everything is perfect.
                                </p>
                                <ul className="mb-6 space-y-2 text-gray-600">
                                    <li>• Capacity: Up to 300 guests</li>
                                    <li>• Rooftop Ceremony Options</li>
                                    <li>• Bridal Suites Available</li>
                                </ul>
                                <button className="bg-blue-600 text-white px-6 py-2 rounded hover:bg-blue-700 transition">Inquire Now</button>
                            </div>
                        </div>

                        {/* Corporate Events */}
                        <div className="bg-white rounded-lg shadow-lg overflow-hidden">
                            <div className="h-64 bg-gray-300 flex items-center justify-center text-gray-500">Image: Conference Room</div>
                            <div className="p-8">
                                <h2 className="text-3xl font-serif font-bold mb-4">Meetings & Conferences</h2>
                                <p className="text-gray-600 mb-6">
                                    Host your next business meeting or conference in style. Our versatile meeting spaces are equipped with modern AV technology
                                    and can be configured to suit your needs.
                                </p>
                                <ul className="mb-6 space-y-2 text-gray-600">
                                    <li>• High-speed Wi-Fi</li>
                                    <li>• Projectors & Screens</li>
                                    <li>• Catering Packages</li>
                                </ul>
                                <button className="bg-blue-600 text-white px-6 py-2 rounded hover:bg-blue-700 transition">Inquire Now</button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </Layout>
    );
}
