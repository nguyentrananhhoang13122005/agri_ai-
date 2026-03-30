
import asyncio
import os
import sys

# Thêm thư mục hiện tại vào path để import app
sys.path.append(os.getcwd())

from app.infrastructure.database.database import AsyncSessionLocal
from app.infrastructure.database.models.user_model import UserModel
from app.infrastructure.security.jwt import get_password_hash
from sqlalchemy import select, update

async def fix_admin():
    async with AsyncSessionLocal() as session:
        result = await session.execute(select(UserModel).where(UserModel.id == 1))
        admin = result.scalars().first()
        
        if admin:
            print(f"Updating admin user (ID=1)...")
            admin.email = "admin@openagri.com"
            admin.hashed_password = get_password_hash("admin123")
            admin.username = "admin"
            admin.is_superuser = True
            await session.commit()
            print("Admin user updated successfully!")
        else:
            print("Admin user with ID=1 not found. Creating new one...")
            new_admin = UserModel(
                email="admin@openagri.com",
                username="admin",
                full_name="System Administrator",
                hashed_password=get_password_hash("admin123"),
                is_active=True,
                is_superuser=True
            )
            session.add(new_admin)
            await session.commit()
            print("New admin user created successfully!")

if __name__ == "__main__":
    asyncio.run(fix_admin())
