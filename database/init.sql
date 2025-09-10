-- Create table with voter_id
CREATE TABLE votes (
    id SERIAL PRIMARY KEY,
    voter_id VARCHAR(100) NOT NULL,
    vote VARCHAR(50) NOT NULL
);

-- Insert sample rows with voter_id
INSERT INTO votes (voter_id, vote) VALUES
('user1', 'yes'),
('user2', 'no'),
('user3', 'yes'),
('user4', 'no'),
('user5', 'yes');

