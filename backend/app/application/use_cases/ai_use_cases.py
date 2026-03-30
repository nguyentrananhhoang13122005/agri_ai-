# Copyright (c) 2025 CuongKenn and ICTU-OpenAgri Contributors
# Licensed under the MIT License. See LICENSE file in the project root for full license information.

"""
AI use cases – chat assistant and farm insights.
"""
from datetime import datetime
from app.application.use_cases.base import BaseUseCase
from app.application.dto.ai_dto import (
    ChatRequestDTO,
    ChatResponseDTO,
    FarmInsightRequestDTO,
    FarmInsightResponseDTO,
)
from app.infrastructure.external_services.openai_service import OpenAIService


class AIChatUseCase(BaseUseCase[ChatRequestDTO, ChatResponseDTO]):
    """Use case: send a message to the AI agricultural assistant."""

    async def execute(self, input_dto: ChatRequestDTO) -> ChatResponseDTO:
        service = OpenAIService()
        response_text = await service.chat(
            message=input_dto.message,
            context=input_dto.context,
            language=input_dto.language,
        )
        return ChatResponseDTO(response=response_text, timestamp=datetime.utcnow())


class FarmInsightUseCase(BaseUseCase[FarmInsightRequestDTO, FarmInsightResponseDTO]):
    """Use case: generate AI insights from farm data."""

    async def execute(self, input_dto: FarmInsightRequestDTO) -> FarmInsightResponseDTO:
        service = OpenAIService()
        farm_data = {
            "weather": input_dto.weather,
            "soil": input_dto.soil,
            "disease": input_dto.disease,
            "location": input_dto.location,
            "crop": input_dto.crop,
            "ndvi": input_dto.ndvi,
        }
        result = await service.generate_insights(farm_data, language=input_dto.language)
        return FarmInsightResponseDTO(
            insights=result.get("insights", []),
            recommendations=result.get("recommendations", []),
            risk_level=result.get("risk_level", "unknown"),
            risk_reason=result.get("risk_reason"),
            generated_at=datetime.utcnow(),
        )
