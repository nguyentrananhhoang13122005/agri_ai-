
import asyncio
import os
import sys

# Thêm thư mục hiện tại vào path để import app
sys.path.append(os.getcwd())

from app.infrastructure.database.database import AsyncSessionLocal
from app.infrastructure.database.models.user_model import UserModel
from app.infrastructure.security.jwt import verify_password
from sqlalchemy import select

async def check_admin():
    async with AsyncSessionLocal() as session:
        result = await session.execute(select(UserModel))
        users = result.scalars().all()
        print(f"Total users: {len(users)}")
        for u in users:
            print(f"User: ID={u.id}, Username={u.username}, Email={u.email}, Hash={u.hashed_password}, Superuser={u.is_superuser}")
            if u.username == 'admin' or u.email == 'admin@openagri.com':
                correct = verify_password('admin123', u.hashed_password)
                print(f"  Password 'admin123' verification: {correct}")

if __name__ == "__main__":
    asyncio.run(check_admin())
