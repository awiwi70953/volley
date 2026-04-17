from ultralytics import YOLO
from pathlib import Path

model = YOLO("yolov8n.pt")  # 先用官方模型測 pipeline

def run_detection_on_image(image_path: str):
    image_path = Path(image_path)
    results = model(image_path)[0]

    detections = []
    for box in results.boxes:
        x1, y1, x2, y2 = box.xyxy[0].tolist()
        conf = float(box.conf[0])
        cls_id = int(box.cls[0])
        cls_name = model.names[cls_id]

        detections.append({
            "class_id": cls_id,
            "class_name": cls_name,
            "confidence": conf,
            "bbox": [x1, y1, x2, y2],
        })

    return {"image": str(image_path), "detections": detections}
