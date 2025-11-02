from fastapi import FastAPI
import uvicorn

app = FastAPI()

@app.post('/data')
async def create_item(data: dict):
    # Process the POST request data
    return {'message': 'Data received successfully', 'received_data': data}

if __name__ == '__main__':
    uvicorn.run(app, host='127.0.0.1', port=8000)
