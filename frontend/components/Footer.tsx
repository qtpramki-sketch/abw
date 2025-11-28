import Link from 'next/link';

export default function Footer() {
    return (
        <footer className="bg-gray-900 text-white py-12">
            <div className="container mx-auto px-4">
                <div className="grid grid-cols-1 md:grid-cols-3 gap-8">
                    <div>
                        <h3 className="text-xl font-serif font-bold mb-4">Ariel Broadway Hotel</h3>
                        <p className="text-gray-400">
                            Experience luxury and history in the heart of Lorain, Ohio.
                            Stunning views, exquisite dining, and unforgettable events.
                        </p>
                    </div>
                    <div>
                        <h3 className="text-xl font-bold mb-4">Quick Links</h3>
                        <ul className="space-y-2">
                            <li><Link href="/rooms" className="text-gray-400 hover:text-white">Rooms & Suites</Link></li>
                            <li><Link href="/dining" className="text-gray-400 hover:text-white">Dining</Link></li>
                            <li><Link href="/events" className="text-gray-400 hover:text-white">Events</Link></li>
                            <li><Link href="/contact" className="text-gray-400 hover:text-white">Contact Us</Link></li>
                        </ul>
                    </div>
                    <div>
                        <h3 className="text-xl font-bold mb-4">Contact</h3>
                        <ul className="space-y-2 text-gray-400">
                            <li>301 Broadway, Lorain, OH 44052</li>
                            <li>(440) 246-6669</li>
                            <li>info@arielbroadwayhotel.com</li>
                        </ul>
                    </div>
                </div>
                <div className="border-t border-gray-800 mt-8 pt-8 text-center text-gray-500">
                    &copy; {new Date().getFullYear()} Ariel Broadway Hotel. All rights reserved.
                </div>
            </div>
        </footer>
    );
}
