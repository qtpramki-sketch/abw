import Layout from '@/components/Layout';
import Link from 'next/link';
import Image from 'next/image';

export default function Home() {
  return (
    <Layout>
      {/* Hero Section */}
      <section className="relative h-screen flex items-center justify-center text-white">
        <div className="absolute inset-0 bg-black opacity-50 z-10"></div>
        <div className="absolute inset-0">
          {/* Placeholder for Hero Image - In a real app, use a local image or optimized asset */}
          <div className="w-full h-full bg-gray-800"></div>
        </div>

        <div className="relative z-20 text-center px-4">
          <h1 className="text-5xl md:text-7xl font-serif font-bold mb-6">Ariel Broadway Hotel</h1>
          <p className="text-xl md:text-2xl mb-8 max-w-2xl mx-auto">
            Historic Charm Meets Modern Luxury in Lorain, Ohio
          </p>
          <div className="space-x-4">
            <Link href="/rooms" className="bg-blue-600 hover:bg-blue-700 text-white px-8 py-3 rounded-full text-lg transition">
              View Rooms
            </Link>
            <Link href="/dining" className="bg-transparent border-2 border-white hover:bg-white hover:text-gray-900 text-white px-8 py-3 rounded-full text-lg transition">
              Dining
            </Link>
          </div>
        </div>
      </section>

      {/* About Section */}
      <section className="py-20 bg-white">
        <div className="container mx-auto px-4">
          <div className="flex flex-col md:flex-row items-center gap-12">
            <div className="md:w-1/2">
              <h2 className="text-4xl font-serif font-bold mb-6 text-gray-800">Welcome to Ariel Broadway Hotel</h2>
              <p className="text-gray-600 mb-6 leading-relaxed">
                Built in 1925, the Ariel Broadway Hotel is a historic landmark that has been beautifully restored to its former glory.
                Located on the shores of Lake Erie, our hotel offers breathtaking views, elegant accommodations, and world-class amenities.
                Whether you're here for a romantic getaway, a business trip, or a special event, we promise an unforgettable experience.
              </p>
              <Link href="/about" className="text-blue-600 font-semibold hover:text-blue-800">
                Learn More About Our History &rarr;
              </Link>
            </div>
            <div className="md:w-1/2 h-96 bg-gray-200 rounded-lg shadow-lg">
              {/* Placeholder for About Image */}
            </div>
          </div>
        </div>
      </section>

      {/* Rooms Preview */}
      <section className="py-20 bg-gray-50">
        <div className="container mx-auto px-4">
          <h2 className="text-4xl font-serif font-bold mb-12 text-center text-gray-800">Luxurious Accommodations</h2>
          <div className="grid grid-cols-1 md:grid-cols-3 gap-8">
            {/* Room Card 1 */}
            <div className="bg-white rounded-lg shadow-md overflow-hidden">
              <div className="h-64 bg-gray-300"></div>
              <div className="p-6">
                <h3 className="text-xl font-bold mb-2">River View King</h3>
                <p className="text-gray-600 mb-4">Stunning views of the Black River with modern amenities.</p>
                <Link href="/rooms" className="text-blue-600 font-semibold hover:text-blue-800">View Details</Link>
              </div>
            </div>
            {/* Room Card 2 */}
            <div className="bg-white rounded-lg shadow-md overflow-hidden">
              <div className="h-64 bg-gray-300"></div>
              <div className="p-6">
                <h3 className="text-xl font-bold mb-2">Lake View Double Queen</h3>
                <p className="text-gray-600 mb-4">Perfect for families, featuring panoramic Lake Erie views.</p>
                <Link href="/rooms" className="text-blue-600 font-semibold hover:text-blue-800">View Details</Link>
              </div>
            </div>
            {/* Room Card 3 */}
            <div className="bg-white rounded-lg shadow-md overflow-hidden">
              <div className="h-64 bg-gray-300"></div>
              <div className="p-6">
                <h3 className="text-xl font-bold mb-2">Lakeview King Suite</h3>
                <p className="text-gray-600 mb-4">Our most spacious suite with separate living area and best views.</p>
                <Link href="/rooms" className="text-blue-600 font-semibold hover:text-blue-800">View Details</Link>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* Amenities Preview */}
      <section className="py-20 bg-white">
        <div className="container mx-auto px-4 text-center">
          <h2 className="text-4xl font-serif font-bold mb-12 text-gray-800">World-Class Amenities</h2>
          <div className="grid grid-cols-2 md:grid-cols-4 gap-8">
            <div className="p-6 border rounded-lg hover:shadow-lg transition">
              <h3 className="text-xl font-bold mb-2">Fine Dining</h3>
              <p className="text-gray-600">Broadway Grill & Games</p>
            </div>
            <div className="p-6 border rounded-lg hover:shadow-lg transition">
              <h3 className="text-xl font-bold mb-2">Rooftop Events</h3>
              <p className="text-gray-600">Breathtaking Lake Views</p>
            </div>
            <div className="p-6 border rounded-lg hover:shadow-lg transition">
              <h3 className="text-xl font-bold mb-2">Event Center</h3>
              <p className="text-gray-600">Weddings & Conferences</p>
            </div>
            <div className="p-6 border rounded-lg hover:shadow-lg transition">
              <h3 className="text-xl font-bold mb-2">Local Attractions</h3>
              <p className="text-gray-600">Close to everything</p>
            </div>
          </div>
        </div>
      </section>
    </Layout>
  );
}
