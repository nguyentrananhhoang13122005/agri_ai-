# Copyright (c) 2025 CuongKenn and ICTU-OpenAgri Contributors
# Licensed under the MIT License. See LICENSE file in the project root for full license information.

"""
AI Data Transfer Objects.
"""
from typing import Optional, List
from datetime import datetime
from pydantic import BaseModel


class ChatRequestDTO(BaseModel):
    """Request DTO for AI chat."""
    message: str
    language: Optional[str] = "vi"
    context: Optional[dict] = None  # weather, soil, disease, location, crop, ndvi


class ChatResponseDTO(BaseModel):
    """Response DTO for AI chat."""
    response: str
    timestamp: datetime


class FarmInsightRequestDTO(BaseModel):
    """Request DTO for generating farm insights."""
    language: Optional[str] = "vi"
    weather: Optional[dict] = None
    soil: Optional[dict] = None
    disease: Optional[str] = None
    location: Optional[str] = None
    crop: Optional[str] = None
    ndvi: Optional[float] = None


class FarmInsightResponseDTO(BaseModel):
    """Response DTO for farm insights."""
    insights: List[str]
    recommendations: List[str]
    risk_level: str  # "low", "medium", "high", "unknown"
    risk_reason: Optional[str] = None
    generated_at: datetime
