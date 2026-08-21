import logging
import re
import time

from django.conf import settings
from google import genai
from google.genai.errors import ServerError

logger = logging.getLogger(__name__)


class GeminiTripPlanner:

    MODEL = "gemini-2.5-flash"

    def __init__(self):
        if not settings.GEMINI_API_KEY:
            raise RuntimeError("GEMINI_API_KEY is missing.")

        self.client = genai.Client(api_key=settings.GEMINI_API_KEY)

    def generate_trip(
        self,
        destination,
        budget,
        days,
        travellers,
        travel_type,
        interests,
    ):

        prompt = f"""
You are an AI Travel Planner.

Trip Details:

Destination: {destination}
Budget: {budget}
Days: {days}
Travellers: {travellers}
Travel Type: {travel_type}
Interests: {interests}

Generate a professional travel itinerary.

IMPORTANT RULES:

1. Return ONLY the HTML that will be inserted inside an existing webpage.

2. DO NOT generate:
- <!DOCTYPE html>
- <html>
- <head>
- <body>
- <style>
- <script>
- <link>
- Bootstrap CDN
- Tailwind CSS
- CSS
- JavaScript
- Navigation bar
- Header
- Footer

3. Use ONLY Bootstrap classes already available in the page.

4. Start directly with:

<div class="container-fluid">

and end with:

</div>

5. Use only HTML elements like:
<div>
<h2>
<h3>
<h4>
<p>
<ul>
<li>
<table>
<span>

6. Make the layout attractive using Bootstrap cards.

Include these sections:

- Trip Overview
- Destination Summary
- Day-wise Itinerary
- Budget Breakdown
- Recommended Attractions
- Recommended Activities
- Food Suggestions
- Shopping Suggestions
- Travel Tips
- Weather Advice
- Emergency Contacts
- Best Time to Visit
- Packing Checklist

7. Use emojis where appropriate.

8. Make headings colorful using Bootstrap classes.

9. Do NOT include any CSS.

10. Do NOT include any JavaScript.

11. Do NOT include Markdown.

12. Return ONLY pure HTML.

"""

        max_retries = 3

        for attempt in range(max_retries):

            try:

                response = self.client.models.generate_content(
                    model=self.MODEL,
                    contents=prompt,
                )

                text = (response.text or "").strip()

                return self._strip_code_fences(text)

            except ServerError as e:

                logger.warning(
                    f"Attempt {attempt+1}/{max_retries}: {e}"
                )

                if attempt < max_retries - 1:
                    time.sleep(5)
                    continue

                raise

            except Exception:
                logger.exception("Gemini Error")
                raise

    @staticmethod
    def _strip_code_fences(text):

        text = re.sub(r"^```(?:html)?\s*", "", text)
        text = re.sub(r"\s*```$", "", text)

        text = re.sub(r"<!DOCTYPE.*?>", "", text, flags=re.I | re.S)
        text = re.sub(r"<html.*?>", "", text, flags=re.I | re.S)
        text = re.sub(r"</html>", "", text, flags=re.I)
        text = re.sub(r"<head.*?>.*?</head>", "", text, flags=re.I | re.S)
        text = re.sub(r"<body.*?>", "", text, flags=re.I | re.S)
        text = re.sub(r"</body>", "", text, flags=re.I)
        text = re.sub(r"<style.*?>.*?</style>", "", text, flags=re.I | re.S)
        text = re.sub(r"<script.*?>.*?</script>", "", text, flags=re.I | re.S)

        return text.strip()