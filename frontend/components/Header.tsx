"use client";
import Link from 'next/link';
import { useState } from 'react';

export default function Header() {
    const [isOpen, setIsOpen] = useState(false);

    return (
        <header className="bg-white shadow-md fixed w-full z-50">
            <div className="container mx-auto px-4 py-4 flex justify-between items-center">
                <Link href="/" className="text-2xl font-serif font-bold text-gray-800">
                    Ariel Broadway Hotel
                </Link>

                {/* Mobile Menu Button */}
                <button
                    className="md:hidden text-gray-800 focus:outline-none"
                    onClick={() => setIsOpen(!isOpen)}
                >
                    <svg className="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        {isOpen ? (
                            <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M6 18L18 6M6 6l12 12" />
                        ) : (
                            <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M4 6h16M4 12h16M4 18h16" />
                        )}
                    </svg>
                </button>

                {/* Desktop Navigation */}
                <nav className="hidden md:flex space-x-8">
                    <Link href="/" className="text-gray-600 hover:text-gray-900">Home</Link>
                    <Link href="/rooms" className="text-gray-600 hover:text-gray-900">Rooms & Suites</Link>
                    <Link href="/dining" className="text-gray-600 hover:text-gray-900">Dining</Link>
                    <Link href="/events" className="text-gray-600 hover:text-gray-900">Events</Link>
                    <Link href="/contact" className="text-gray-600 hover:text-gray-900">Contact Us</Link>
                    <a href="https://direct-book.com/properties/arielbroadwayhoteldirect" target="_blank" rel="noopener noreferrer" className="bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700 transition">
                        Book Now
                    </a>
                </nav>
            </div>

            {/* Mobile Navigation */}
            {isOpen && (
                <nav className="md:hidden bg-white border-t">
                    <div className="flex flex-col p-4 space-y-4">
                        <Link href="/" className="text-gray-600 hover:text-gray-900" onClick={() => setIsOpen(false)}>Home</Link>
                        <Link href="/rooms" className="text-gray-600 hover:text-gray-900" onClick={() => setIsOpen(false)}>Rooms & Suites</Link>
                        <Link href="/dining" className="text-gray-600 hover:text-gray-900" onClick={() => setIsOpen(false)}>Dining</Link>
                        <Link href="/events" className="text-gray-600 hover:text-gray-900" onClick={() => setIsOpen(false)}>Events</Link>
                        <Link href="/contact" className="text-gray-600 hover:text-gray-900" onClick={() => setIsOpen(false)}>Contact Us</Link>
                        <a href="https://direct-book.com/properties/arielbroadwayhoteldirect" target="_blank" rel="noopener noreferrer" className="bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700 transition text-center">
                            Book Now
                        </a>
                    </div>
                </nav>
            )}
        </header>
    );
}
