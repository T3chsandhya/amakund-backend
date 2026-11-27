import asyncio
import sys
from pathlib import Path
import re

# Add backend to python path
sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from app.database import AsyncSessionLocal
from app.models import Product, Category, ProductImage
from sqlalchemy import select

# weight is in grams (see app.orders.models.total_cart_weight_grams)
PRODUCTS_DATA = [
    {
        "name": "Bonda Heritage Beaded Necklace",
        "description": "Handcrafted multi-strand necklace using traditional Bonda beadwork techniques. Each piece is made by artisans in Malkangiri.",
        "price": 899.0,
        "mrp": 1199.0,
        "category_name": "Necklaces",
        "stock": 25,
        "unit": "piece",
        "weight": 120,
        "is_featured": True,
        "tags": ["necklace", "bonda", "handcrafted"],
    },
    {
        "name": "Tribal Glass Bead Bracelet Set",
        "description": "Set of two adjustable bracelets with authentic tribal colour patterns. Lightweight for everyday wear.",
        "price": 449.0,
        "mrp": 599.0,
        "category_name": "Bracelets & Bangles",
        "stock": 40,
        "unit": "set",
        "weight": 80,
        "is_featured": True,
        "tags": ["bracelet", "bangle", "beadwork"],
    },
    {
        "name": "Traditional Bead Earrings Pair",
        "description": "Statement earrings reflecting Bonda heritage motifs. Hypoallergenic hooks; crafted by skilled women artisans.",
        "price": 349.0,
        "mrp": 499.0,
        "category_name": "Earrings",
        "stock": 35,
        "unit": "pair",
        "weight": 40,
        "is_featured": False,
        "tags": ["earrings", "traditional", "handmade"],
    },
]

def slugify(name: str) -> str:
    s = name.lower().strip()
    s = re.sub(r"[^\w\s-]", "", s)
    s = re.sub(r"[\s_-]+", "-", s)
    return s

async def seed_products():
    async with AsyncSessionLocal() as session:
        for data in PRODUCTS_DATA:
            cat_result = await session.execute(
                select(Category).where(Category.name == data["category_name"])
            )
            category = cat_result.scalar_one_or_none()
            if not category:
                category = Category(
                    name=data["category_name"],
                    slug=slugify(data["category_name"]),
                    is_active=True,
                )
                session.add(category)
                await session.flush()

            existing = await session.execute(
                select(Product).where(Product.slug == slugify(data["name"]))
            )
            if existing.scalar_one_or_none():
                continue

            product = Product(
                name=data["name"],
                slug=slugify(data["name"]),
                description=data["description"],
                price=data["price"],
                mrp=data["mrp"],
                category=data["category_name"],
                category_id=category.id,
                stock=data["stock"],
                unit=data["unit"],
                weight=data["weight"],
                is_featured=data["is_featured"],
                is_active=True,
                tags=data["tags"],
            )
            session.add(product)
            await session.flush()

            if data.get("image_url"):
                session.add(
                    ProductImage(
                        product_id=product.id,
                        url=data["image_url"],
                        position=0,
                    )
                )

        await session.commit()
        print("Amakund sample products seeded")


if __name__ == "__main__":
    asyncio.run(seed_products())
