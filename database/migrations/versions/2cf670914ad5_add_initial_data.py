"""add initial data

Revision ID: 2cf670914ad5
Revises: dfa6155d66db
Create Date: 2025-06-19 22:14:21.327213

"""
from typing import Sequence, Union
from alembic import op
import sqlalchemy as sa


# revision identifiers, used by Alembic.
revision: str = '2cf670914ad5'
down_revision: Union[str, Sequence[str], None] = 'dfa6155d66db'
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None


def upgrade() -> None:
    """Upgrade schema."""
    import os
    import re
    
    sql_file_path = os.path.join(os.path.dirname(__file__), '../../db.sql')
    with open(sql_file_path, 'r') as f:
        sql_content = f.read()
    
    # Remove comments that start with --
    sql_content = re.sub(r'--.*?\n', '\n', sql_content)
    
    # Split SQL into statements, handling dollar-quoted strings properly
    statements = []
    current_statement = ""
    in_dollar_quote = False
    dollar_tag = None
    
    lines = sql_content.split('\n')
    for line in lines:
        line = line.strip()
        if not line:
            continue
            
        # Check for dollar-quoted string start/end
        if not in_dollar_quote:
            # Look for start of dollar quote
            dollar_match = re.search(r'\$([^$]*)\$', line)
            if dollar_match:
                in_dollar_quote = True
                dollar_tag = dollar_match.group(0)
        else:
            # Look for end of dollar quote
            if dollar_tag in line:
                # Count occurrences to handle multiple tags in one line
                if line.count(dollar_tag) % 2 == 1:
                    in_dollar_quote = False
                    dollar_tag = None
        
        current_statement += line + "\n"
        
        # If we're not in a dollar quote and line ends with semicolon, it's end of statement
        if not in_dollar_quote and line.endswith(';'):
            statements.append(current_statement.strip())
            current_statement = ""
    
    # Add any remaining statement
    if current_statement.strip():
        statements.append(current_statement.strip())
    
    # Execute each statement
    for statement in statements:
        if statement and not statement.isspace():
            print(f"Executing: {statement[:50]}...")  # Debug output
            op.execute(statement)


def downgrade() -> None:
    """Downgrade schema."""
    # Drop all tables in reverse dependency order
    op.execute("DROP VIEW IF EXISTS overdue_tasks CASCADE")
    op.execute("DROP VIEW IF EXISTS active_tasks CASCADE")
    op.execute("DROP TABLE IF EXISTS task_materials CASCADE")
    op.execute("DROP TABLE IF EXISTS drawing_task_types CASCADE")
    op.execute("DROP TABLE IF EXISTS tasks CASCADE")
    op.execute("DROP TABLE IF EXISTS inventory CASCADE")
    op.execute("DROP TABLE IF EXISTS users CASCADE")
    op.execute("DROP TABLE IF EXISTS task_groups CASCADE")
    op.execute("DROP TABLE IF EXISTS drawings CASCADE")
    op.execute("DROP TABLE IF EXISTS purchase_orders CASCADE")
    op.execute("DROP TABLE IF EXISTS companies CASCADE")
    op.execute("DROP TABLE IF EXISTS user_groups CASCADE")
    op.execute("DROP SEQUENCE IF EXISTS task_groups_task_type_id_seq CASCADE")
    op.execute("DROP SEQUENCE IF EXISTS user_groups_id_seq CASCADE")
    op.execute("DROP FUNCTION IF EXISTS generate_material_id() CASCADE")
    op.execute("DROP FUNCTION IF EXISTS generate_company_id() CASCADE")
    op.execute("DROP FUNCTION IF EXISTS generate_user_id() CASCADE")
    op.execute("DROP FUNCTION IF EXISTS generate_task_id() CASCADE")
    op.execute("DROP FUNCTION IF EXISTS generate_drawing_id() CASCADE")
    op.execute("DROP FUNCTION IF EXISTS generate_po_id() CASCADE")
    op.execute("DROP FUNCTION IF EXISTS update_updated_at_column() CASCADE")
