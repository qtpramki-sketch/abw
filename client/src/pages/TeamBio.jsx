import { useParams, Link } from 'react-router-dom';
import { useEffect } from 'react';
import './TeamBio.css';

const teamBios = {
    radhika: {
        name: 'Radhika Reddy',
        title: 'MBA, MA-Tax',
        position: 'Partner, Ariel Broadway Hotel',
        image: '/images/team/radhika.jpg',
        contact: {
            phone: '216-344-9441',
            fax: '216-373-7356',
            cell: '216-577-2420',
            email: 'rr@arielbroadwayhotel.com'
        },
        bio: [
            'Radhika Reddy has over 30 years of experience, in the areas of economic development finance; real estate development; international business, and other business advisory services. Ms. Reddy founded Ariel Ventures, LLC, in 2001, which has provided business advisory services for over $2.0 billion in public-private finance transactions nationally, utilizing comprehensive economic development financing, including a variety of federal, state, local tax credits and incentives, grants, public and private loans and equity, to support business attraction and expansion, and stimulate economic development in Ohio and nationally.',

            'Ms. Reddy has gained national recognition as an expert in the New Markets Tax Credits (NMTC) area and pioneered the development of the first state-of-the-art comprehensive NMTC compliance and reporting software application in 2003, which is approved and integrated with the CDFI Fund\'s (Treasury) reporting system and used by Community Development Entities (CDE) nationally. In 2003 Ms. Reddy and her partners set up a CDE, in partnership with the Cleveland Cuyahoga County Port Authority as the Controlling Entity and was successful in obtaining 4 NMTC allocations, totaling $140 million for investment in Northeast Ohio, which she manages.',

            'In 2006, Reddy and her partners co-developed the historic 50,000 s.f. Baker Electric building as office and research/lab facility, along Euclid Avenue in the Cleveland Health Tech Corridor, designated as an Ohio HUB of Innovation and Opportunity.',

            'In 2011, Reddy and her partners at Ariel Ventures, LLC created Ariel Economic Development Fund, a 100% women-owned, venture capital certified Community Development Financial Institution (CDFI) and a CDE, that provides equity and loans to small businesses or real estate businesses located in qualified low-income areas in the state of Ohio.'
        ],
        projects: [
            'In 2011, she developed a catalytic historic 68,000 s.f. building to create Ariel International Center for international business, intercultural events and an event center in Cleveland with great views of the Lake and the Cleveland Skyline.',
            'In 2013 she developed a 26,000 sf building to create the Ariel Distribution Center with plans to create a foreign trade zone to attract global companies to the region.',
            'In 2016 she developed Ariel Pearl Center, a 26,000 sf historic building in Old Brooklyn as an event center on the 1st floor, with future plans for offices and apartments on the 2nd and 3rd floor.',
            'In 2017 she also developed a 2,000 sq ft restaurant, Ariel Broadview Center.',
            'In 2019, Ms Reddy developed a catalytic and transformative 60,000 sf historic building into a 56 room hotel, restaurant, retail and event center in the City of Lorain, which was named "Best of Lake Erie, in the category of Best Upscale Hotel" for 2020 and 2021, by Lake Erie Living Magazine, which focuses on those who live around Lake Erie, including MI, OH, PA, NY and Ontario.'
        ],
        additional: [
            'Ms. Reddy serves on the Ohio Governor\'s Asian American Advisory Board. She was nominated by the County Executive to serve on the Board of Trustees for the Cuyahoga County Community Improvement Corporation, the chief review body for economic development lending activity for Cuyahoga County. Ms. Reddy is a board member of Cleveland Neighborhood Progress, New Markets Tax Credit Coalition - DC, Global Cleveland, India Ohio Chamber of Commerce, and International Business Network.',

            'Ms. Reddy was a finalist for the 2014 E&Y "Entrepreneur of the Year" and Smart Business "Women Who Excel" awards. She was awarded the 2007 Commercial Real Estate Women Cleveland Leadership award and the 2002 International Business Woman of the Year award for Northeast Ohio. She was recognized by Crains as a 2014 Women of Note, and by Inside Business as a 2009 and 2003 Athena Award finalist for her outstanding accomplishments as a woman business leader. Ms. Reddy was nominated to the Leadership Cleveland Class of 2009.',

            'Ms. Reddy has an MBA in Finance & MIS from Case Western Reserve University and a Masters in Accounting / Taxation, from Cleveland State University. Ms. Reddy founded a charity, Ray of Light International, Inc., in 1997, to provide food, clothing, shelter, medicine and education for destitute women, children and the aged, with a focus on third world countries.'
        ]
    },
    irene: {
        name: 'Irene Zawadiwsky',
        title: 'MBA, BChE',
        position: 'Partner, Ariel Broadway Hotel',
        image: '/images/team/irene.jpg',
        contact: {
            phone: '216-344-9447',
            fax: '216-373-7358',
            cell: '216-533-9341',
            email: 'iz@arielbroadwayhotel.com'
        },
        bio: [
            'Ms. Zawadiwsky joined Ariel Ventures as a partner in 2003 and provides NMTC and economic development consulting services, IT management services, and international business consulting.',

            'In New Markets Tax Credit (NMTC) consulting, Ms. Zawadiwsky provides services in Community Development Entity (CDE) certification; NMTC allocation applications; CDE loan servicing and accounting services; NMTC compliance, policies and procedures; CDFI reporting supported by Ariel Ventures\' NMTC compliance software CDe-Solution. Her International business consulting services include strategy, research and marketing, exports/imports with a focus on India and China, international planning and purchase management, and export/import documentation.',

            'Ms. Zawadiwsky has over 24 years international business and management experience, including national and international sales, wholesale distribution, manufacturing, international purchasing and logistics, customer service/relationship programs, IT project management, marketing and communications.',

            'Prior to joining Ariel Ventures, LLC, Ms. Zawadiwsky served as a Manager at Ernst & Young LLC in the Consulting Services group, and then as a Director at Intellinex, an e-Learning company of Ernst & Young LLC, for a total of 5 years. While at Ernst & Young, she managed IT development projects including process definition, model and layout, content creation and web design, technology development, quality review and beta testing.',

            'Prior to joining Ernst & Young LLC, Ms. Zawadiwsky was the national and international sales and marketing manager for an Ohio-based global wholesale distribution company, where she helped design, develop and purchase products globally, and opened sales offices in the United Kingdom, Canada, Denmark, India, Australia and Singapore, during her 13 years with the company.',

            'Ms. Zawadiwsky is the Vice President of Ray of Light International, Inc., a charity she co-founded in 1997, to provide food, clothing, shelter, medicine and education for destitute women, children and the aged, with a focus on third world countries.',

            'Ms. Zawadiwsky holds a Masters of Business Administration and Bachelor of Chemical Engineering from Cleveland State University.'
        ]
    },
    lynn: {
        name: 'Lynn Selzer',
        title: 'CPA, Attorney, MBA',
        position: 'Partner, Ariel Ventures, LLC',
        image: '/images/team/lynn.jpg',
        contact: {
            phone: '216-344-9442',
            fax: '216-373-7357',
            cell: '216-559-3411',
            email: 'ls@arielventures.com'
        },
        bio: [
            'Ms. Selzer has 17 years of experience in international business and tax, business law, finance, manufacturing, and wholesale distribution. At Ariel Ventures, Ms. Selzer provides NMTC consulting and compliance services, including deal structuring, financial and cash flow modeling, accounting, policies and procedures, and IRS, CDFI, Investor compliance and reporting. She also provides international business and tax consulting services, including global transfer pricing.',

            'Prior to joining Ariel Ventures, Ms. Selzer provided international tax consulting services as a Managing Director at KPMG LLP. During her 13 years at KPMG, Ms. Selzer performed complex analyses applying tax laws to optimize financial results while complying with US and international tax laws. Her responsibilities included keeping her practice current on changing US and international tax laws and interpretations; preparing financial and economic analyses and compliance reports; assisting clients in understanding, qualifying for, quantifying, and documenting tax credits and other tax incentives; representing clients in complex negotiations with the IRS; and providing ongoing tax consulting and financial audit assistance for clients in many industries. She was a member of the firm\'s elite "Quality Review Process" team, which sets and monitors quality standards; her unique role on this team was to field all worldwide questions regarding the interpretation and operation of the US tax laws pertinent to inter-company transactions.',

            'At KPMG she also designed and implemented strategies to optimize worldwide effective tax rate, including multinational restructuring, cross-border financing, intangible migration, transfer pricing strategies, export tax incentives, etc. She managed tax audits focusing on transfer pricing and other international tax issues, including negotiation of Advance Pricing Agreements between multinational corporations and the US Internal Revenue Service, and compiled transfer pricing documentation in compliance with US and foreign requirements.'
        ],
        achievements: [
            'Assisted $14B foreign-based multinational with reorganization, refinancing, and intellectual property restructuring involving US, Swedish, Canadian, and Australian entities to reduce worldwide corporate tax rate.',
            'Assisted $6B US-based multinational in restructuring high-technology business to optimize worldwide tax rate on intangible profits.',
            'Assisted $12B Japanese automotive company in resolving multilateral tax issues, including IRS audit focused on transfer pricing ($60M proposed adjustment) and bilateral and unilateral advance pricing agreements (APAs).',
            'Provided assistance in integrating multinational groups after acquisitions, including transfer pricing strategy, restructure of intellectual property ownership, avoiding US taxation of foreign income, and repatriation strategies.',
            'Advised on the optimization of US tax incentives such as ETI and DISC, and advised on replacement strategies for phased-out tax incentives such as the possession tax credit.'
        ],
        additional: [
            'She was also nationally recognized as a leader in the firm\'s community volunteer initiatives, and continues to serve as an officer on four nonprofit boards. She is the Vice Chair of Cleveland Reads, Treasurer of Women in International Trade – Northeast Ohio, Secretary of the India-Ohio Chamber of Commerce, and Secretary/Treasurer of Ray of Light International, a charity she co-founded in 1997, to provide food, clothing, shelter, medicine and education for destitute women, children and the aged, with a focus on third world countries.',

            'Ms. Selzer is a licensed Ohio attorney and CPA. She holds a JD and MBA from Case Western Reserve University and a Bachelor of General Studies from Kent State University.'
        ]
    }
};

const TeamBio = () => {
    const { member } = useParams();
    const bio = teamBios[member];

    useEffect(() => {
        window.scrollTo(0, 0);
    }, []);

    if (!bio) {
        return (
            <div className="team-bio-page">
                <div className="container">
                    <h1>Team Member Not Found</h1>
                    <Link to="/contact" className="btn-back">Back to Contact</Link>
                </div>
            </div>
        );
    }

    return (
        <div className="team-bio-page">
            <div className="bio-breadcrumb">
                <Link to="/">Home</Link> / <Link to="/contact">Contact</Link> / {bio.name}
            </div>

            <div className="bio-container">
                <div className="bio-header">
                    <h1>{bio.name.toUpperCase()}</h1>
                </div>

                <div className="bio-content">
                    <div className="bio-profile">
                        <div className="bio-image">
                            <img src={bio.image} alt={bio.name} />
                        </div>
                        <div className="bio-contact">
                            <h2>{bio.name}, {bio.title}</h2>
                            <p className="bio-position">{bio.position}</p>
                            <div className="contact-details">
                                <p><strong>Direct Phone:</strong> {bio.contact.phone}</p>
                                <p><strong>Direct Fax:</strong> {bio.contact.fax}</p>
                                <p><strong>Cell:</strong> {bio.contact.cell}</p>
                                <p><strong>Email:</strong> {bio.contact.email}</p>
                            </div>
                        </div>
                    </div>

                    <div className="bio-text">
                        {bio.bio.map((paragraph, index) => (
                            <p key={index}>{paragraph}</p>
                        ))}

                        {bio.projects && (
                            <>
                                <p><strong>Ms. Reddy served as developer, general contractor, construction manager and project manager for the following real estate development projects, all 100% women-owned:</strong></p>
                                <ul>
                                    {bio.projects.map((project, index) => (
                                        <li key={index}>{project}</li>
                                    ))}
                                </ul>
                            </>
                        )}

                        {bio.achievements && (
                            <ul>
                                {bio.achievements.map((achievement, index) => (
                                    <li key={index}>{achievement}</li>
                                ))}
                            </ul>
                        )}

                        {bio.additional && bio.additional.map((paragraph, index) => (
                            <p key={`additional-${index}`}>{paragraph}</p>
                        ))}
                    </div>
                </div>

                <div className="bio-actions">
                    <Link to="/contact" className="btn-back">Back to Contact</Link>
                </div>
            </div>
        </div>
    );
};

export default TeamBio;
