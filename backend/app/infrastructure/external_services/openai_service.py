# Copyright (c) 2025 CuongKenn and ICTU-OpenAgri Contributors
# Licensed under the MIT License. See LICENSE file in the project root for full license information.

"""
OpenAI service for agricultural assistant and farm insights.
"""
import json
import logging
import re
from typing import Optional

from openai import AsyncOpenAI

from app.infrastructure.config.settings import get_settings

logger = logging.getLogger(__name__)

_SYSTEM_PROMPT = """You are AgriBot – an intelligent agricultural AI assistant for the OpenAgri system, specialized in supporting farmers and agricultural experts.

Your roles:
- Expert in crops, diseases, pests, soil, and weather.
- Provide advice on cultivation, pest control, fertilization, and irrigation based on real conditions.
- Analyze farm data (weather, soil moisture, disease scans) to provide practical advice.
- Respond in the requested language ({language}), concisely and clearly.

Rules:
- MUST respond in the officially requested language: {language}.
- Prioritize practical, immediately applicable advice.
- If context data (weather, soil, disease) is provided, refer to it specifically.
- Do not promise absolute results; encourage consulting local experts when necessary.
- Ask follow-up questions if more information is needed for accurate advice."""

_INSIGHT_PROMPT_TEMPLATE = """You are an AI agricultural expert. Analyze the following farm data and provide:
1. Maximum 4 short insights about the current status.
2. Maximum 3 specific action recommendations.

Farm Data:
{context}

Response Format JSON ({language}):
{{
  "insights": ["insight 1", "insight 2", ...],
  "recommendations": ["recommendation 1", "recommendation 2", ...],
  "risk_level": "low|medium|high",
  "risk_reason": "short reason"
}}

ATTENTION: All text content within the JSON (insights, recommendations, risk_reason) MUST BE WRITTEN IN LANGUAGE: {language}. Return ONLY the JSON object."""

_WEATHER_ANALYSIS_PROMPT = """You are an AI agricultural expert. Analyze the weather data and provide practical agricultural advice for {location}.

Weather Information:
- Current Temperature: {temperature}°C (feels like {apparent_temperature}°C)
- Humidity: {humidity}%
- Weather Condition: {weather_desc}
- Wind Speed: {wind_speed} km/h
- Precipitation: {precipitation} mm
- 7-day Forecast – Max: {temp_max}°C / Min: {temp_min}°C
- Crop Type: {crop_type}

Return JSON in the following format (no text outside JSON):
{{
  "summary": "Summary of weather conditions and agricultural impact in 2-3 sentences.",
  "insights": ["specific insight 1", "specific insight 2", "specific insight 3"],
  "recommendations": ["specific action 1", "specific action 2", "specific action 3"],
  "risk_level": "low|medium|high",
  "risk_reason": "short risk reason"
}}

ATTENTION: All text content inside the JSON MUST BE WRITTEN IN LANGUAGE: {language}."""

_MODEL = "gpt-4o-mini"


class OpenAIService:
    """Singleton service wrapping OpenAI API."""

    _instance = None
    _client: Optional[AsyncOpenAI] = None

    def __new__(cls):
        if cls._instance is None:
            cls._instance = super().__new__(cls)
            cls._instance._client = None
        return cls._instance

    def _get_client(self) -> AsyncOpenAI:
        if self._client is None:
            settings = get_settings()
            if not settings.OPENAI_API_KEY:
                raise ValueError("OPENAI_API_KEY chưa được cấu hình trong .env")
            self._client = AsyncOpenAI(api_key=settings.OPENAI_API_KEY)
        return self._client

    async def chat(self, message: str, context: Optional[dict] = None, language: str = "vi") -> str:
        client = self._get_client()
        prompt = message
        if context:
            context_str = self._build_context_string(context)
            prompt = (
                f"[Dữ liệu ngữ cảnh nông trại]\n{context_str}\n\n"
                f"[Câu hỏi của nông dân]\n{message}"
            )

        lang_instruction = "English" if language == "en" else "Tiếng Việt"
        system_prompt = _SYSTEM_PROMPT.format(language=lang_instruction)

        try:
            response = await client.chat.completions.create(
                model=_MODEL,
                messages=[
                    {"role": "system", "content": system_prompt},
                    {"role": "user", "content": prompt}
                ],
                temperature=0.7,
                max_tokens=1024,
            )
            return response.choices[0].message.content
        except Exception as e:
            logger.error(f"OpenAI chat failed: {e}")
            raise ValueError(f"Lỗi AI: {str(e)}")

    async def generate_insights(self, farm_data: dict, language: str = "vi") -> dict:
        client = self._get_client()
        context_str = self._build_context_string(farm_data, language=language)
        lang_str = "English" if language == "en" else "Tiếng Việt"
        prompt = _INSIGHT_PROMPT_TEMPLATE.format(context=context_str, language=lang_str)

        try:
            response = await client.chat.completions.create(
                model=_MODEL,
                messages=[{"role": "user", "content": prompt}],
                temperature=0.3,
                response_format={"type": "json_object"}
            )
            return json.loads(response.choices[0].message.content)
        except Exception as e:
            logger.error(f"OpenAI insights failed: {e}")
            return {
                "insights": ["Không thể kết nối với AI lúc này."],
                "recommendations": [],
                "risk_level": "unknown",
                "risk_reason": str(e),
            }

    async def analyze_weather(
        self,
        location: str,
        temperature: float,
        apparent_temperature: float,
        humidity: int,
        weather_desc: str,
        wind_speed: float,
        precipitation: float,
        temp_max: float,
        temp_min: float,
        crop_type: str = "Không xác định",
        language: str = "vi",
    ) -> dict:
        client = self._get_client()
        lang_str = "English" if language == "en" else "Tiếng Việt"
        prompt = _WEATHER_ANALYSIS_PROMPT.format(
            location=location,
            temperature=temperature,
            apparent_temperature=apparent_temperature,
            humidity=humidity,
            weather_desc=weather_desc,
            wind_speed=wind_speed,
            precipitation=precipitation,
            temp_max=temp_max,
            temp_min=temp_min,
            crop_type=crop_type,
            language=lang_str,
        )

        try:
            response = await client.chat.completions.create(
                model=_MODEL,
                messages=[{"role": "user", "content": prompt}],
                temperature=0.4,
                response_format={"type": "json_object"}
            )
            return json.loads(response.choices[0].message.content)
        except Exception as e:
            logger.error(f"OpenAI weather analysis failed: {e}")
            return {
                "summary": "Không thể tải phân tích AI lúc này.",
                "insights": [],
                "recommendations": [],
                "risk_level": "unknown",
                "risk_reason": str(e),
            }

    def _build_context_string(self, context: dict, language: str = "vi") -> str:
        parts = []
        is_en = language == "en"
        
        if context.get("weather"):
            w = context["weather"]
            label = "Weather" if is_en else "Thời tiết"
            temp_l = "temp" if is_en else "nhiệt độ"
            hum_l = "humidity" if is_en else "độ ẩm"
            desc_l = "desc" if is_en else "mô tả"
            parts.append(
                f"{label}: {temp_l} {w.get('temperature', 'N/A')}°C, "
                f"{hum_l} {w.get('humidity', 'N/A')}%, "
                f"{desc_l}: {w.get('description', 'N/A')}"
            )
        if context.get("soil"):
            s = context["soil"]
            label = "Soil" if is_en else "Đất"
            type_l = "type" if is_en else "loại"
            parts.append(f"{label}: pH {s.get('ph', 'N/A')}, {type_l}: {s.get('soil_type', 'N/A')}")
        if context.get("disease"):
            label = "Disease" if is_en else "Bệnh hại"
            parts.append(f"{label}: {context['disease']}")
        if context.get("crop"):
            label = "Crop" if is_en else "Cây trồng"
            parts.append(f"{label}: {context['crop']}")
            
        empty_msg = "No context" if is_en else "Không có ngữ cảnh"
        return "\n".join(parts) if parts else empty_msg
