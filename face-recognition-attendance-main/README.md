# Face Recognition Attendance System

A real-time face recognition system for attendance tracking with web interface and Google Sheets integration.

![Face Recognition System](https://img.shields.io/badge/Python-3.8+-blue.svg)
![License](https://img.shields.io/badge/License-MIT-green.svg)
![Status](https://img.shields.io/badge/Status-Active-brightgreen.svg)

## 🎯 Features

- **Real-time Face Recognition**: Advanced face detection and recognition using OpenCV and face_recognition
- **Web Interface**: Modern responsive UI for camera access and user management
- **Database Integration**: MySQL database for storing user data and attendance records
- **Google Sheets Sync**: Automatic synchronization with Google Sheets for attendance tracking
- **User Management**: Add, edit, and delete users through web interface
- **Attendance Tracking**: Automatic check-in/check-out system with timestamp
- **Multi-camera Support**: Support for multiple camera devices
- **Notification System**: Real-time attendance notifications and logging

## 🖼️ Screenshots

### Main Interface
![Main Interface](https://i.ibb.co/KjvYGFQF/Screenshot-2568-06-20-at-20-05-44.png)

### User Management
![User Management](https://i.ibb.co/MyKQVmff/Screenshot-2568-06-20-at-20-06-13.png)

### Google Sheets Integration
![Google Sheets](https://i.ibb.co/RTvw65kV/Screenshot-2568-06-20-at-20-15-19.png)

## 🚀 Quick Start

### Prerequisites

- Python 3.8 or higher
- MySQL Server
- Webcam/Camera device
- Google Account for Sheets integration

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/9teeedev/face-recognition-attendance.git
cd face-recognition-attendance
```

2. **Install Python dependencies**
```bash
pip install -r requirements.txt
```

On an Apple Silicon Mac, use the included setup script because the PyPI `dlib` source build can fail on ARM:
```bash
chmod +x setup_macos_arm64.sh
./setup_macos_arm64.sh
```

The app reads MySQL settings from `.env`. Copy `.env.example` to `.env` and set the credentials for a MySQL user that can access the `facedetection` database.

3. **Set up MySQL Database**
```bash
# The application will automatically create the database and tables
# Make sure MySQL server is running on localhost:3306
```

4. **Configure Google Sheets API** (See detailed guide below)

5. **Run the application**
```bash
python app.py
```

6. **Open the web interface**
```
http://localhost:5000
```

## 🔧 Configuration

### Database Configuration

Set the MySQL connection values in `.env`; use `.env.example` as a template.

### Google Sheets Configuration

1. Update the `SPREADSHEET_ID` placeholder in `app.py`:
```python
SPREADSHEET_ID = "your_google_sheet_id"
```

2. Place your Google Service Account key file in the project root and update its filename in `app.py`.

## 🔑 Google Service Account Setup Guide

### Step 1: Create a Google Cloud Project

1. Go to the [Google Cloud Console](https://console.cloud.google.com/)
2. Click "Select a project" → "New Project"
3. Enter project name (e.g., "Face Recognition System")
4. Click "Create"


### Step 2: Enable Required APIs

1. In the Google Cloud Console, go to "APIs & Services" → "Library"
2. Search and enable the following APIs:
   - **Google Sheets API**
   - **Google Drive API**

### Step 3: Create Service Account

1. Go to "APIs & Services" → "Credentials"
2. Click "Create Credentials" → "Service Account"
3. Fill in the service account details:
   - **Service account name**: `face-recognition-service`
   - **Service account ID**: Will be auto-generated
   - **Description**: `Service account for face recognition attendance system`
4. Click "Create and Continue"


### Step 4: Generate and Download Key File

1. In the service account list, click on your newly created service account
2. Go to the "Keys" tab
3. Click "Add Key" → "Create new key"
4. Select "JSON" format
5. Click "Create"
6. The key file will be downloaded automatically

![Download Key](https://i.ibb.co/S43qqZM3/Screenshot-2568-06-20-at-20-17-42.png)

### Step 5: Configure Google Sheets

1. **Create or Open Google Sheet**
   - Create a new Google Sheet or use an existing one
   - Copy the Sheet ID from the URL:
     ```
     https://docs.google.com/spreadsheets/d/[SPREADSHEET_ID]/edit
     ```

2. **Find Your Service Account Email**
   - Open the downloaded JSON key file
   - Look for the `client_email` field
   - Copy this email address (it looks like: `your-service-account@your-project.iam.gserviceaccount.com`)

3. **Share Google Sheet with Service Account**
   - In your Google Sheet, click the **"Share"** button (top-right corner)
   - In the "Add people and groups" field, paste your service account email
   - Set permissions to **"Editor"**
   - **Important**: Uncheck "Notify people" (since it's a service account)
   - Click **"Send"** or **"Done"**

   ![Share Sheet](https://i.ibb.co/CpDBZbJY/Screenshot-2568-07-14-at-19-07-42.png)

4. **Verify Sheet Structure**
   - Your Google Sheet should have these columns in Row 1:
     - Column A: `Name`
     - Column B: `User ID`
   - Additional date columns will be created automatically by the system

5. **Example Sheet Setup**
   ```
   | Name     | User ID | 20/06/24 Check-in | 20/06/24 Check-out | 21/06/24 Check-in | 21/06/24 Check-out |
   |----------|---------|-------------------|---------------------|--------------------|--------------------|
   | John Doe | 001     | 08:30             | 17:30               | 08:25              | 17:35              |
   | Jane Doe | 002     | 08:45             | 17:25               | 08:40              | 17:40              |
   ```

**🔗 Example Google Sheet:** [View Sample Sheet](https://docs.google.com/spreadsheets/d/16efc_Flx9j-0tpl0tj9UHexsodPod1CJcaIbNkR_Wk0/edit?usp=sharing)

### Step 6: Place Key File

1. Rename the downloaded JSON file to match your project (e.g., `yourname-43df466db92f.json`)
2. Place it in the project root
3. Update the filename in `app.py`:
   ```python
   creds = ServiceAccountCredentials.from_json_keyfile_name("yourname-43df466db92f.json", scope)
   ```

### ⚠️ Important Notes

- **Service Account Email**: Must have Editor permissions on the Google Sheet
- **Sheet Visibility**: The sheet can be private, but must be shared with the service account
- **Auto-sync**: Data syncs automatically every 10 seconds
- **Column Creation**: Date columns are created automatically when first attendance is recorded
- **Data Format**: Times are stored in HH:MM format (e.g., 08:30, 17:45)

## 📁 Project Structure

```
face-recognition-attendance/
├── app.py                  # Main Flask application
├── index.html              # Main web interface
├── manage_user.html        # User management interface
├── requirements.txt        # Python dependencies
├── .env.example            # MySQL configuration template
└── setup_macos_arm64.sh    # Apple Silicon setup helper
```

## 🎮 Usage

### Adding New Users

1. Open the web interface
2. Click "Manage Users"
3. Fill in user details:
   - **Name**: Full name of the user
   - **User Code**: Unique identifier (numbers recommended)
   - **Photo**: Clear front-facing photo
4. Click "Add User"

### Attendance Tracking

1. Users stand in front of the camera
2. System automatically detects and recognizes faces
3. Attendance is logged with timestamp
4. Data is synchronized to Google Sheets automatically

### Managing Data

- **View Users**: All registered users are listed in the management interface
- **Edit Users**: Update name and user code
- **Delete Users**: Remove users and all associated data
- **Sort Data**: Organize Google Sheets data by User ID

## 🔄 API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/upload` | Upload image for face recognition |
| GET | `/get_users` | Retrieve all registered users |
| POST | `/add_user` | Add new user with face data |
| PUT | `/update_user/<id>` | Update user information |
| DELETE | `/delete_user/<id>` | Delete user and associated data |
| POST | `/sort_data` | Sort Google Sheets data |
| GET/HEAD | `/status` | Check server status |

## 🛠️ Troubleshooting

### Common Issues

1. **Camera not working**
   - Check camera permissions in browser
   - Try different camera devices
   - Ensure proper lighting

2. **Face not recognized**
   - Ensure good lighting conditions
   - Face should be clearly visible and front-facing
   - Check if user is registered in the system

3. **Google Sheets sync issues**
   - **Check service account email sharing**: Ensure the service account email has Editor access
   - **Verify spreadsheet ID**: Make sure the SPREADSHEET_ID in app.py matches your sheet
   - **Service account permissions**: The email should be added as an Editor, not Viewer
   - **Internet connection**: Check your internet connection
   - **API quotas**: Ensure you haven't exceeded Google Sheets API limits

4. **Service Account Issues**
   - **Email format**: Service account email should end with `.iam.gserviceaccount.com`
   - **JSON file location**: Ensure the credential file is in the correct directory
   - **File permissions**: Check that the application can read the JSON file
   - **API enablement**: Verify both Google Sheets and Drive APIs are enabled

### Debug Mode

To enable debug mode, set `debug=False` in `app.py`:

```python
if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=False)
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👨‍💻 Credits

**Developed by:** [9teeedev](https://github.com/9teeedev)

Special thanks to the open-source community and the following libraries:
- [face_recognition](https://github.com/ageitgey/face_recognition)
- [OpenCV](https://opencv.org/)
- [Flask](https://flask.palletsprojects.com/)
- [gspread](https://github.com/burnash/gspread)

---

⭐ **If you find this project helpful, please give it a star!** ⭐
