import { FaPlay, FaNewspaper, FaVideo, FaCamera } from 'react-icons/fa';
import './Media.css';

const Media = () => {
    const videos = [
        {
            id: 1,
            title: 'Hotel Promotional Video',
            description: 'Discover the beauty and luxury of Ariel Broadway Hotel',
            thumbnail: 'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=800',
            type: 'promotional'
        },
        {
            id: 2,
            title: 'Wedding Highlight Reel',
            description: 'Beautiful moments from weddings at our venue',
            thumbnail: 'https://images.unsplash.com/photo-1519167758481-83f29da8c2b0?w=800',
            type: 'wedding'
        },
        {
            id: 3,
            title: 'Event Center Tour',
            description: 'Virtual tour of our premium event facilities',
            thumbnail: 'https://images.unsplash.com/photo-1511578314322-379afb476865?w=800',
            type: 'event'
        },
        {
            id: 4,
            title: 'Waterfront Views',
            description: 'Stunning views of Lake Erie and the Lorain Lighthouse',
            thumbnail: 'https://images.unsplash.com/photo-1470337458703-46ad1756a187?w=800',
            type: 'promotional'
        }
    ];

    const pressItems = [
        {
            id: 1,
            date: 'Sep 15, 2025',
            title: 'The New Anchor Lorain County Offers Accessible Fine Dining',
            source: 'Pulse Lorain Magazine',
            link: 'https://www.pulselorainmag.com/dining/the-new-anchor-lorain-county-offers-accessible-fine-dining',
            icon: <FaNewspaper />
        },
        {
            id: 2,
            date: 'April 07, 2022',
            title: 'Ariel Broadway Hotel in Lorain inducted into Historic Hotels of America',
            source: 'The Morning Journal',
            link: '#', // Original was a local PDF
            icon: <FaNewspaper />
        },
        {
            id: 3,
            date: 'Aug 31, 2020',
            title: 'Crain\'s Notable Immigrant Leaders 2020',
            source: 'Crain\'s Cleveland Business',
            link: 'https://www.crainscleveland.com/awards/radhika-reddy-notable-immigrant-leaders-2020',
            icon: <FaNewspaper />
        },
        {
            id: 4,
            date: 'June 22, 2020',
            title: 'Lorain Ariel Broadway Hotel offers rooftop dining for July 4 weekend',
            source: 'The Morning Journal',
            link: 'https://www.morningjournal.com/news/lorain-county/lorain-ariel-on-broadway-offers-rooftop-dining-for-july-4-weekend/article_eb5472fe-b4d5-11ea-acbc-3773cff14445.html',
            icon: <FaNewspaper />
        },
        {
            id: 5,
            date: 'May 29, 2020',
            title: 'Ariel Broadway Hotel reopens in Lorain',
            source: 'The Morning Journal',
            link: 'https://www.morningjournal.com/news/lorain-county/ariel-on-broadway-reopens-in-lorain/article_0c54aabe-a12b-11ea-9f8a-b306374de977.html',
            icon: <FaNewspaper />
        },
        {
            id: 6,
            date: 'Mar 02, 2020',
            title: 'Lorain Ariel Broadway Hotel cuts ribbon to spark rebirth in downtown',
            source: 'The Morning Journal',
            link: 'https://www.morningjournal.com/news/lorain-county/lorain-ariel-on-broadway-cuts-ribbon-to-spark-rebirth-in-downtown/article_c92e2458-5cac-11ea-9ab1-9b267b6ef238.html',
            icon: <FaNewspaper />
        },
        {
            id: 7,
            date: 'Mar 03, 2020',
            title: 'Lorain: Ariel Broadway Hotel Hotel opens',
            source: 'The Chronicle',
            link: 'https://chroniclet.com/news/204634/ariel-on-broadway-hotel-opens/',
            icon: <FaNewspaper />
        },
        {
            id: 8,
            date: 'Jan 29, 2020',
            title: 'March 2 ribbon-cutting, March 6 opening for Ariel Broadway Hotel Hotel in downtown Lorain',
            source: 'The Morning Journal',
            link: 'https://www.morningjournal.com/news/lorain-county/march-ribbon-cutting-march-opening-for-ariel-on-broadway-hotel/article_77cfb4fe-42d6-11ea-bdf4-7fb998d3b89e.html?utm_medium=social&utm_source=email&utm_campaign=user-share',
            icon: <FaNewspaper />
        },
        {
            id: 9,
            date: 'Jan 01, 2020',
            title: 'Lorain: Ariel Broadway Hotel nears opening',
            source: 'The Morning Journal',
            link: 'https://www.morningjournal.com/news/lorain-county/lorain-ariel-broadway-hotel-nears-opening/article_b2760852-2cfa-11ea-b67a-2b5b0de6d6cf.html',
            icon: <FaNewspaper />
        },
        {
            id: 10,
            date: 'Dec 4, 2019',
            title: 'Downtown Lorain seeing small business growth',
            source: 'Cleveland Channel 3 TV',
            link: 'https://www.wkyc.com/article/news/local/lorain-county/downtown-lorain-seeing-small-business-growth/95-a0c857a4-f741-4987-abd0-7c245c09c5b0',
            icon: <FaVideo />
        },
        {
            id: 11,
            date: 'Dec 3, 2019',
            title: 'Downtown Lorain starting to see a business boom',
            source: 'Cleveland Channel 3 TV',
            link: 'https://www.wkyc.com/video/news/local/lorain-county/downtown-lorain-starting-to-see-a-business-boom/95-606669be-a6f8-47c8-bc52-da335470fe9c',
            icon: <FaVideo />
        },
        {
            id: 12,
            date: 'Nov 29, 2019',
            title: 'Lorain: New restaurant to be part of Ariel Broadway Hotel',
            source: 'The Morning Journal',
            link: 'https://www.morningjournal.com/lorain-new-restaurant-to-be-part-of-ariel-broadway-hotel/article_bf97d6ca-114b-11ea-ad50-93c2cbed2179.html',
            icon: <FaNewspaper />
        },
        {
            id: 13,
            date: 'Nov 07, 2019',
            title: 'Ariel Broadway Hotel creates banquet space with a view of Lorain waterfront',
            source: 'The Morning Journal',
            link: 'https://www.morningjournal.com/news/lorain-county/ariel-on-broadway-creates-banquet-space-with-a-view-of/article_a7406b52-019f-11ea-896f-4b5c0e0ab49b.html',
            icon: <FaNewspaper />
        },
        {
            id: 14,
            date: 'Sep 10, 2019',
            title: 'Lorain signs another sign of change on Broadway Building',
            source: 'The Morning Journal',
            link: 'https://www.morningjournal.com/news/lorain-county/lorain-signs-another-sign-of-change-on-broadway-building/article_1e0997d6-d3f6-11e9-9b35-bb36df03e89f.html',
            icon: <FaNewspaper />
        },
        {
            id: 15,
            date: 'Jul 22, 2019',
            title: 'Lorain work continues at Broadway Building, Broadwaves Studios',
            source: 'The Morning Journal',
            link: 'https://www.morningjournal.com/news/lorain-county/lorain-work-continues-at-broadway-building-broadwaves-studios/article_17029e8e-acb8-11e9-b082-5f9216792b5d.html',
            icon: <FaNewspaper />
        },
        {
            id: 16,
            date: 'May 23, 2019',
            title: 'Lorain Historical Society celebrates successes at annual meeting',
            source: 'The Morning Journal',
            link: 'https://www.morningjournal.com/news/lorain-county/lorain-historical-society-celebrates-successes-at-annual-meeting/article_72ab5e32-7dbb-11e9-824f-ffef604ebcc1.html#disqus_thread',
            icon: <FaNewspaper />
        },
        {
            id: 17,
            date: 'May 04, 2019',
            title: 'Broadway Building in Lorain showing signs of new life',
            source: 'The Morning Journal',
            link: 'https://www.morningjournal.com/news/lorain-county/broadway-building-in-lorain-showing-signs-of-new-life/article_a8a4099a-6dde-11e9-a797-ef54cbb1ca99.html',
            icon: <FaNewspaper />
        },
        {
            id: 18,
            date: 'Mar 28, 2019',
            title: 'Lorain speakers offer updates on streetscape, Broadway Building, more',
            source: 'The Morning Journal',
            link: 'https://www.morningjournal.com/news/lorain-county/lorain-speakers-offer-updates-on-streetscape-broadway-building-more/article_ba06367c-4f39-11e9-8534-a797c389a6ba.html',
            icon: <FaNewspaper />
        },
        {
            id: 19,
            date: 'Jan 12, 2019',
            title: 'Demolition, construction starts inside Broadway Building',
            source: 'The Morning Journal',
            link: 'https://www.morningjournal.com/news/lorain-county/lorain-broadway-building-begins-demolition-construction/article_8cfed026-1500-11e9-bfba-5798e53dd038.html',
            icon: <FaNewspaper />
        },
        {
            id: 20,
            date: 'Dec 30, 2018',
            title: 'Mayor: Groundwork in 2018 will grow into changes for 2019',
            source: 'The Chronicle',
            link: 'https://www.morningjournal.com/news/lorain-county/lorain-mayor-says-broadway-building-groundwork-with-grow-into-changes-in-2019/article_0ec79e9e-fcc9-11e8-a37b-672317353cbf.html',
            icon: <FaNewspaper />
        },
        {
            id: 21,
            date: 'Aug 29, 2018',
            title: 'Broadway Building in Lorain kicking up dust to make way for new hotel',
            source: 'The Cleveland19',
            link: 'https://www.cleveland19.com/story/38985236/broadway-building-in-lorain-kicking-up-dust-to-make-way-for-new-hotel/',
            icon: <FaNewspaper />
        },
        {
            id: 22,
            date: 'Aug 29, 2018',
            title: 'Construction kicks off for Broadway Building (UPDATED)',
            source: 'The Chronicle',
            link: 'http://www.chroniclet.com/Local-News/2018/08/29/Construction-kicks-off-for-Broadway-Building.html',
            icon: <FaNewspaper />
        },
        {
            id: 23,
            date: 'Aug 29, 2018',
            title: 'Ariel Broadway Hotel kicks off renovations for Broadway Building',
            source: 'The Morning Journal',
            link: 'http://www.morningjournal.com/general-news/20180829/ariel-on-broadway-kicks-off-renovations-for-broadway-building',
            icon: <FaNewspaper />
        },
        {
            id: 24,
            date: 'Aug 21, 2018',
            title: 'Lorain Port, Broadway Building developer to announce project details',
            source: 'The Morning Journal',
            link: 'https://www.morningjournal.com/news/ohio/lorain-port-broadway-building-developer-to-announce-project-details/article_b9d3a723-e75d-5ebd-bd94-26f6f99759df.html',
            icon: <FaNewspaper />
        },
        {
            id: 25,
            date: 'Aug 10, 2018',
            title: 'Broadway streetscape in Lorain gets OK for money, construction',
            source: 'The Morning Journal',
            link: 'https://www.morningjournal.com/news/ohio/broadway-streetscape-in-lorain-gets-ok-for-money-construction/article_ff272660-a624-5138-bc5f-ce500195ab8d.html',
            icon: <FaNewspaper />
        },
        {
            id: 26,
            date: 'Apr 23, 2018',
            title: 'Several developers eye downtown Lorain; plans for hotel, brewery, townhouses',
            source: 'News 5',
            link: 'https://www.news5cleveland.com/news/local-news/oh-lorain/several-developers-eye-downtown-lorain-for-hotel-brewery-townhouses-and-other-shops',
            icon: <FaNewspaper />
        },
        {
            id: 27,
            date: 'March 20, 2018',
            title: 'Rockin\' on the River touts music, optimism for Lorain',
            source: 'The Morning Journal',
            link: 'http://www.morningjournal.com/article/MJ/20180320/NEWS/180329927#.WrK5b7iFeR4.email',
            icon: <FaNewspaper />
        },
        {
            id: 28,
            date: 'February 23, 2018',
            title: 'LORAIN - New life will be coming to the Broadway Building as early as next summer, the Lorain Port Authority announced Thursday',
            source: 'The Chronicle',
            link: 'http://chroniclet.com/Local-News/2018/02/23/Hotel-going-into-former-Spitzer-Hotel-in-Lorain.html',
            icon: <FaNewspaper />
        },
        {
            id: 29,
            date: 'February 22, 2018',
            title: 'Lorain Port, developer announce hotel agreement for Broadway Building',
            source: 'The Morning Journal',
            link: 'http://www.morningjournal.com/article/MJ/20180222/NEWS/180229785',
            icon: <FaNewspaper />
        },
        {
            id: 30,
            date: 'December 28, 2017',
            title: 'Lorain Port Authority leaders reflect on transition, future',
            source: 'The Morning Journal',
            link: 'http://www.morningjournal.com/article/MJ/20171228/NEWS/171229513#.Wq1o_WTJe60.email',
            icon: <FaNewspaper />
        },
        {
            id: 31,
            date: 'December 23, 2017',
            title: 'Broadway Building project can spur other development | Editorial',
            source: 'The Morning Journal',
            link: 'http://www.morningjournal.com/article/MJ/20171223/NEWS/171229772#.Wq1mGkBcq_Q.email',
            icon: <FaNewspaper />
        },
        {
            id: 32,
            date: 'December 20, 2017',
            title: 'Developer has big plans for Lorain\'s historic Broadway building, hotel and more in the works',
            source: 'News 5',
            link: 'https://www.news5cleveland.com/news/local-news/oh-lorain/developer-has-big-plans-for-lorain-s-historic-broadway-building',
            icon: <FaNewspaper />
        },
        {
            id: 33,
            date: 'December 08, 2017',
            title: 'Port to consider partner for Broadway Building redevelopment',
            source: 'The Morning Journal',
            link: 'http://www.morningjournal.com/article/MJ/20171208/NEWS/171209516',
            icon: <FaNewspaper />
        },
        {
            id: 34,
            date: 'December 08, 2017',
            title: 'Lorain Port Authority gives \'vote of confidence\' to developer',
            source: 'The Morning Journal',
            link: 'http://www.morningjournal.com/article/MJ/20171211/NEWS/171219910',
            icon: <FaNewspaper />
        }
    ];

    const socialClips = [
        {
            id: 1,
            platform: 'Instagram',
            description: 'Behind the scenes at our restaurant',
            thumbnail: 'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=400'
        },
        {
            id: 2,
            platform: 'Facebook',
            description: 'Guest testimonials and reviews',
            thumbnail: 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?w=400'
        },
        {
            id: 3,
            platform: 'Instagram',
            description: 'Sunset views from our rooms',
            thumbnail: 'https://images.unsplash.com/photo-1445019980597-93fa8acb246c?w=400'
        },
        {
            id: 4,
            platform: 'YouTube',
            description: 'Customer experience stories',
            thumbnail: 'https://images.unsplash.com/photo-1590490360182-c33d57733427?w=400'
        }
    ];

    return (
        <div className="media-page">
            {/* Hero Section */}
            <section className="media-hero">
                <div className="media-hero-overlay"></div>
                <div className="media-hero-content">
                    <h1>Media</h1>
                    <p>Videos, Press Coverage, and Social Media</p>
                </div>
            </section>

            {/* Promotional Videos Section */}
            <section className="videos-section">
                <div className="container">
                    <h2 className="section-title">Promotional Videos</h2>
                    <div className="videos-grid">
                        {videos.map(video => (
                            <div key={video.id} className="video-card">
                                <div className="video-thumbnail">
                                    <img src={video.thumbnail} alt={video.title} />
                                    <div className="play-overlay">
                                        <FaPlay className="play-icon" />
                                    </div>
                                </div>
                                <div className="video-content">
                                    <h3>{video.title}</h3>
                                    <p>{video.description}</p>
                                </div>
                            </div>
                        ))}
                    </div>
                </div>
            </section>

            {/* Press Coverage Section */}
            <section className="press-section">
                <div className="container">
                    <h2 className="section-title">Press Coverage & News</h2>
                    <div className="press-grid">
                        {pressItems.map(item => (
                            <a
                                key={item.id}
                                href={item.link}
                                target="_blank"
                                rel="noopener noreferrer"
                                className="press-card"
                            >
                                <div className="press-icon">{item.icon}</div>
                                <h3>{item.title}</h3>
                                <p className="press-source">{item.source}</p>
                                <p className="press-date">{item.date}</p>
                            </a>
                        ))}
                    </div>
                </div>
            </section>

            {/* Social Media Section */}
            <section className="social-section">
                <div className="container">
                    <h2 className="section-title">Social Media Clips</h2>
                    <div className="social-grid">
                        {socialClips.map(clip => (
                            <div key={clip.id} className="social-card">
                                <div className="social-thumbnail">
                                    <img src={clip.thumbnail} alt={clip.description} />
                                    <div className="social-platform-badge">{clip.platform}</div>
                                    <div className="social-overlay">
                                        <FaCamera className="camera-icon" />
                                    </div>
                                </div>
                                <p>{clip.description}</p>
                            </div>
                        ))}
                    </div>
                </div>
            </section>

            {/* CTA Section */}
            <section className="media-cta">
                <div className="container">
                    <h2>Follow Our Journey</h2>
                    <p>Stay connected with us on social media for the latest updates</p>
                    <div className="social-buttons">
                        <a href="#" className="social-btn facebook">Facebook</a>
                        <a href="#" className="social-btn instagram">Instagram</a>
                        <a href="#" className="social-btn youtube">YouTube</a>
                    </div>
                </div>
            </section>
        </div>
    );
};

export default Media;
