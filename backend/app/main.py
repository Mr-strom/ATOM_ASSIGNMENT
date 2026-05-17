from time import perf_counter

from fastapi import FastAPI, Request
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import JSONResponse

from app.api.auth import router as auth_router
from app.core.config import get_settings


settings = get_settings()
app = FastAPI(title=settings.app_name)

app.add_middleware(
    CORSMiddleware,
    allow_origins=settings.allowed_origins,
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


@app.middleware("http")
async def response_time_header(request: Request, call_next):
    started_at = perf_counter()
    response = await call_next(request)
    duration = perf_counter() - started_at
    response.headers["X-Response-Time"] = f"{duration:.4f}"
    if duration > 2:
        response.headers["X-AtomQuest-Warning"] = "response-time-over-2s"
    return response


@app.get("/health")
def health() -> JSONResponse:
    return JSONResponse({"status": "ok", "service": settings.app_name})


app.include_router(auth_router)
