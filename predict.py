import torch
import pandas as pd
import numpy as np
from model.LSTM.modeling import LSTMModel, MergeDataset
from model.LSTM.config import ModelConfig
from sentence_transformers import SentenceTransformer

def load_model():
    """Load the trained model"""
    device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
    
    # Create model with same config as training
    model = LSTMModel(
        input_price_dim=4,
        cell_hidden_dim=768,
        last_cfl_hidden_dim=256,
        sequence_length=20,
        final_output_dim=1
    )
    
    # Load trained weights
    model.load_state_dict(torch.load("model.pt", map_location=device))
    model.eval()
    model.to(device)
    
    return model, device

def prepare_data_manual(df, sentence_model):
    """Manually prepare data for prediction (bypass dataset issues)"""
    print(f"Total data length: {len(df)}")
    print(f"Data columns: {df.columns.tolist()}")
    
    # Get last 20 days
    last_20_days = df.tail(20).copy()
    print(f"Last 20 days shape: {last_20_days.shape}")
    
    # Calculate price statistics for scaling (same as training)
    price_stats = {
        'high': {'min': last_20_days['high'].min(), 'max': last_20_days['high'].max()},
        'low': {'min': last_20_days['low'].min(), 'max': last_20_days['low'].max()},
        'open': {'min': last_20_days['open'].min(), 'max': last_20_days['open'].max()},
        'close': {'min': last_20_days['close'].min(), 'max': last_20_days['close'].max()}
    }
    
    # Scale prices (same as training)
    scaled_high = (last_20_days['high'] - price_stats['high']['min']) / (price_stats['high']['max'] - price_stats['high']['min'])
    scaled_low = (last_20_days['low'] - price_stats['low']['min']) / (price_stats['low']['max'] - price_stats['low']['min'])
    scaled_open = (last_20_days['open'] - price_stats['open']['min']) / (price_stats['open']['max'] - price_stats['open']['min'])
    scaled_close = (last_20_days['close'] - price_stats['close']['min']) / (price_stats['close']['max'] - price_stats['close']['min'])
    
    # Create price vector (OHLC)
    price_vector = torch.tensor(np.column_stack([
        scaled_high.values,
        scaled_low.values, 
        scaled_open.values,
        scaled_close.values
    ]), dtype=torch.float32)
    
    # Handle news corpus
    corpus = last_20_days['merge_corpus'].fillna('').tolist()
    
    # Get embeddings for non-empty corpus
    non_empty_indices = [i for i, text in enumerate(corpus) if text.strip()]
    
    if len(non_empty_indices) == 0:
        # All empty - use zero embeddings
        event_embedding = torch.zeros(20, 768, dtype=torch.float32)
    else:
        # Get embeddings for non-empty texts
        non_empty_texts = [corpus[i] for i in non_empty_indices]
        embeddings = sentence_model.encode(
            non_empty_texts,
            show_progress_bar=False,
            precision='float32',
            convert_to_tensor=True
        )
        
        # Create full embedding matrix
        event_embedding = torch.zeros(20, 768, dtype=torch.float32)
        for i, idx in enumerate(non_empty_indices):
            event_embedding[idx] = embeddings[i]
    
    return price_vector.unsqueeze(0), event_embedding.unsqueeze(0), price_stats

def predict_tomorrow():
    """Make prediction for tomorrow's closing price"""
    # Load model
    model, device = load_model()
    
    # Load your data (replace with your data source)
    df = pd.read_csv("stage_4_data/total.csv")
    
    # Load sentence transformer
    sentence_model = SentenceTransformer(
        'dangvantuan/vietnamese-document-embedding',
        cache_folder=".checkpoint",
        trust_remote_code=True,
        device=device
    )
    
    # Prepare data
    price_vector, event_embedding, price_stats = prepare_data_manual(df, sentence_model)
    
    # Move to device
    price_vector = price_vector.to(device)
    event_embedding = event_embedding.to(device)
    
    # Make prediction
    with torch.no_grad():
        predicted_price_scaled = model(price_vector, event_embedding)
    
    print(f"Predicted price scaled: {predicted_price_scaled}")
    print(f"Predicted price shape: {predicted_price_scaled.shape}")
    
    # Convert back to original scale
    close_min = price_stats['close']['min']
    close_max = price_stats['close']['max']
    predicted_price = predicted_price_scaled.cpu().numpy()[0] * (close_max - close_min) + close_min
    
    print(f"Close min: {close_min}, Close max: {close_max}")
    print(f"Final predicted price: {predicted_price}")
    
    return predicted_price

if __name__ == "__main__":
    try:
        predicted_price = predict_tomorrow()
        print(f"Predicted closing price for tomorrow: {float(predicted_price):.2f}")
    except Exception as e:
        print(f"Error: {e}")