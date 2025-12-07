const { Client } = require('pg');
require('dotenv').config();

const createDatabase = async () => {
    // Connect to default 'postgres' database first
    const client = new Client({
        host: process.env.DB_HOST || 'localhost',
        port: process.env.DB_PORT || 5432,
        user: process.env.DB_USER || 'postgres',
        password: process.env.DB_PASSWORD || 'postgres',
        database: 'postgres' // Connect to default database
    });

    try {
        await client.connect();
        console.log('✅ Connected to PostgreSQL');

        // Check if database exists
        const checkDb = await client.query(
            "SELECT 1 FROM pg_database WHERE datname = $1",
            ['ariel_broadway_hotel']
        );

        if (checkDb.rows.length === 0) {
            // Database doesn't exist, create it
            await client.query('CREATE DATABASE ariel_broadway_hotel');
            console.log('✅ Database "ariel_broadway_hotel" created successfully!');
        } else {
            console.log('ℹ️  Database "ariel_broadway_hotel" already exists');
        }

        await client.end();
        console.log('\n✅ Setup complete! You can now run: npm run seed');
    } catch (error) {
        console.error('❌ Error:', error.message);
        console.error('\nPlease check:');
        console.error('1. PostgreSQL is running');
        console.error('2. Credentials in .env file are correct');
        console.error('3. User has permission to create databases');
        process.exit(1);
    }
};

createDatabase();
