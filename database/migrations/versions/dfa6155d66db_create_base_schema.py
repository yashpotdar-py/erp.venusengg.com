"""create base schema

Revision ID: dfa6155d66db
Revises: 
Create Date: 2025-06-18 12:07:14.722639

"""
from typing import Sequence, Union

from alembic import op
import sqlalchemy as sa


# revision identifiers, used by Alembic.
revision: str = 'dfa6155d66db'
down_revision: Union[str, Sequence[str], None] = None
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None


def upgrade() -> None:
    """Upgrade schema."""
    with open('../database/db.sql', 'r') as ddl_file:
        commands = ddl_file.read()
    op.execute(commands)


def downgrade() -> None:
    """Downgrade schema."""
    pass
