-- Create expenses table
CREATE TABLE IF NOT EXISTS expenses (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    amount DECIMAL(10,2) NOT NULL,
    description TEXT NOT NULL,
    group_id TEXT NOT NULL,
    split_percentage DECIMAL(5,2) NOT NULL,
    created_by TEXT NOT NULL,
    split_with JSONB NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create index on group_id for faster lookups
CREATE INDEX IF NOT EXISTS idx_expenses_group_id ON expenses(group_id);