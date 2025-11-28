import Layout from '@/components/Layout';

export default function Dining() {
    return (
        <Layout>
            <div className="bg-white min-h-screen">
                {/* Hero */}
                <div className="h-96 bg-gray-800 flex items-center justify-center text-white relative">
                    <div className="absolute inset-0 bg-black opacity-40"></div>
                    <div className="relative z-10 text-center px-4">
                        <h1 className="text-5xl font-serif font-bold mb-4">Dining at Ariel Broadway</h1>
                        <p className="text-xl max-w-2xl mx-auto">Exquisite flavors, stunning views, and unforgettable atmosphere.</p>
                    </div>
                </div>

                <div className="container mx-auto px-4 py-16">
                    {/* Broadway Grill */}
                    <div className="mb-20">
                        <div className="flex flex-col md:flex-row items-center gap-12">
                            <div className="md:w-1/2">
                                <h2 className="text-4xl font-serif font-bold mb-6 text-gray-800">Broadway Grill & Games</h2>
                                <p className="text-gray-600 mb-6 leading-relaxed">
                                    Located on the first floor, Broadway Grill & Games offers a casual dining experience with a fun twist.
                                    Enjoy our delicious menu featuring burgers, wings, salads, and more while watching the game or playing one of our many arcade games.
                                    Perfect for families and groups.
                                </p>
                                <div className="mb-6">
                                    <h3 className="font-bold text-xl mb-3">Hours</h3>
                                    <p className="text-gray-600">Monday - Thursday: 11am - 10pm</p>
                                    <p className="text-gray-600">Friday - Saturday: 11am - 11pm</p>
                                    <p className="text-gray-600">Sunday: 11am - 9pm</p>
                                </div>
                                <a href="#" className="inline-block bg-blue-600 text-white px-6 py-3 rounded hover:bg-blue-700 transition">
                                    View Menu
                                </a>
                            </div>
                            <div className="md:w-1/2 h-80 bg-gray-200 rounded-lg shadow-lg flex items-center justify-center text-gray-500">
                                Image: Broadway Grill
                            </div>
                        </div>
                    </div>

                    <hr className="my-16 border-gray-200" />

                    {/* Rooftop Bar (Conceptual - based on "Rooftop Venues") */}
                    <div>
                        <div className="flex flex-col md:flex-row-reverse items-center gap-12">
                            <div className="md:w-1/2">
                                <h2 className="text-4xl font-serif font-bold mb-6 text-gray-800">Rooftop Events & Dining</h2>
                                <p className="text-gray-600 mb-6 leading-relaxed">
                                    Experience the best view in Lorain from our rooftop venue.
                                    Available for special events, private parties, and select dining evenings.
                                    Sip on handcrafted cocktails while watching the sunset over Lake Erie.
                                </p>
                                <a href="/events" className="inline-block border-2 border-gray-800 text-gray-800 px-6 py-3 rounded hover:bg-gray-800 hover:text-white transition">
                                    Inquire for Events
                                </a>
                            </div>
                            <div className="md:w-1/2 h-80 bg-gray-200 rounded-lg shadow-lg flex items-center justify-center text-gray-500">
                                Image: Rooftop View
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </Layout>
    );
}
