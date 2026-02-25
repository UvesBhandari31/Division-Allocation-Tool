# Student Division Allocation Tool

A modern web application that intelligently allocates students to divisions based on their academic performance. Built with React, TypeScript, and Flask.

## 🚀 Features

### Core Functionality
- **Smart Division Allocation**: AI-powered algorithm for fair student distribution
- **Multi-format File Support**: Upload CSV, Excel, PDF, and image files
- **OCR Processing**: Extract data from PDFs and images using advanced OCR
- **Real-time Analytics**: Visual charts and statistics for allocation results
- **Export Capabilities**: Download results in CSV, Excel, or JSON formats

### Technical Features
- **React + TypeScript**: Modern frontend with type safety
- **Flask Backend**: Python API for PDF/Image processing
- **OCR Integration**: Tesseract-powered text extraction
- **Responsive Design**: Works on desktop, tablet, and mobile
- **Real-time Processing**: Live updates during file processing

## 🛠️ Technology Stack

### Frontend
- **React 18** with TypeScript
- **Vite** for fast development
- **Tailwind CSS** for styling
- **shadcn/ui** for UI components
- **Recharts** for data visualization
- **React Hook Form** for form handling

### Backend
- **Flask** Python web framework
- **Tesseract OCR** for text extraction
- **OpenCV** for image processing
- **pdf2image** for PDF conversion
- **Pandas** for data manipulation

## 📋 Prerequisites

Before running this application, you need to install:

### 1. Python 3.8+
Download and install Python from [python.org](https://python.org)

### 2. Node.js 16+
Download and install Node.js from [nodejs.org](https://nodejs.org)

### 3. Tesseract OCR
- **Windows**: Download from [UB-Mannheim GitHub](https://github.com/UB-Mannheim/tesseract/wiki)
- **macOS**: `brew install tesseract`
- **Linux**: `sudo apt-get install tesseract-ocr`

### 4. Poppler (for PDF processing)
- **Windows**: Download from [poppler releases](https://github.com/oschwartz10612/poppler-windows/releases)
- **macOS**: `brew install poppler`
- **Linux**: `sudo apt-get install poppler-utils`

## 🚀 Quick Start

### Option 1: Automated Setup (Windows)
```powershell
# Run the automated setup script
.\start-dev.ps1
```

### Option 2: Manual Setup

1. **Clone and navigate to the project**
```bash
cd divvy-up-smartly
```

2. **Install Python dependencies**
```bash
cd backend
pip install -r requirements.txt
cd ..
```

3. **Install Node.js dependencies**
```bash
npm install
```

4. **Start the Flask backend**
```bash
cd backend
python app.py
```

5. **Start the React frontend** (in a new terminal)
```bash
npm run dev
```

6. **Open your browser**
Navigate to `http://localhost:8080`

## 📁 Project Structure

```
divvy-up-smartly/
├── src/                    # React frontend source
│   ├── components/         # React components
│   ├── hooks/             # Custom React hooks
│   ├── lib/               # Utility functions
│   └── pages/             # Page components
├── backend/               # Flask backend
│   ├── app.py            # Main Flask application
│   ├── requirements.txt  # Python dependencies
│   └── uploads/          # Temporary file storage
├── public/               # Static assets
└── package.json          # Node.js dependencies
```

## 🔧 Configuration

### Environment Variables
Create a `.env` file in the root directory:
```env
VITE_API_URL=http://localhost:5000/api
```

### Flask Configuration
The Flask backend runs on port 5000 by default. You can modify this in `backend/app.py`:
```python
app.run(debug=True, host='0.0.0.0', port=5000)
```

### Vite Configuration
The React frontend runs on port 8080 with proxy configuration for API calls. See `vite.config.ts` for details.

## 📖 Usage

### Basic Workflow

1. **Upload File**
   - Drag and drop or click to upload a file
   - Supported formats: CSV, Excel, PDF, PNG, JPG, GIF, BMP, TIFF
   - Maximum file size: 16MB

2. **Process Data**
   - For CSV/Excel: Direct parsing
   - For PDF/Images: AI-powered OCR extraction
   - Automatic table structure detection

3. **Map Columns**
   - Review extracted data
   - Map columns to student attributes
   - Edit headers as needed

4. **Configure Allocation**
   - Set total number of students
   - Choose number of divisions
   - Select ranking metric (CGPA, SGPA, etc.)

5. **View Results**
   - See allocation results in table format
   - View analytics and charts
   - Export data in multiple formats

### Advanced Features

#### File Processing
- **CSV/Excel**: Direct parsing with column mapping
- **PDF Documents**: OCR text extraction with table detection
- **Image Files**: Advanced image preprocessing for better OCR results

#### Data Validation
- Automatic data type detection
- Date and number formatting
- OCR error correction
- Duplicate handling

#### Export Options
- **CSV**: Standard comma-separated values
- **Excel**: XLSX format with formatting
- **JSON**: Structured data with metadata

## 🔍 API Endpoints

### Health Check
```
GET /api/health
```

### Get Supported Formats
```
GET /api/formats
```

### Upload and Extract
```
POST /api/upload
Content-Type: multipart/form-data
```

### Export Data
```
POST /api/export
Content-Type: application/json
```

## 🐛 Troubleshooting

### Common Issues

**"Tesseract not found" error**
- Ensure Tesseract is installed and in your system PATH
- Windows users: Download from the official GitHub releases

**"Poppler not found" error**
- Install Poppler utilities for PDF processing
- Add Poppler to your system PATH

**Poor OCR accuracy**
- Ensure source files have good quality
- Try different file formats
- Check that text is clearly readable

**Large file processing errors**
- Increase the `MAX_CONTENT_LENGTH` setting in Flask
- Consider splitting large PDFs into smaller files

**API connection issues**
- Ensure Flask backend is running on port 5000
- Check CORS configuration
- Verify proxy settings in Vite config

### Performance Tips
- Use high-quality source files for better OCR results
- For large PDFs, consider processing page by page
- Close other applications to free up system resources

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🙏 Acknowledgments

- **Tesseract OCR**: Open-source OCR engine
- **Flask**: Python web framework
- **React**: JavaScript library for building user interfaces
- **shadcn/ui**: Beautiful and accessible UI components
- **OpenCV**: Computer vision library for image processing

---

**Happy Student Allocation! 🎉**
