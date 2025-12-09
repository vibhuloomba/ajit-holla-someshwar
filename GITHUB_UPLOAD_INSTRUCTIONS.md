# Instructions to Upload to GitHub

## Option 1: Using Git Command Line (Recommended)

If you have Git installed, follow these steps:

1. **Open Git Bash or Command Prompt/Terminal in the project folder** (`C:\vibhu`)

2. **Initialize Git repository** (if not already done):
   ```bash
   git init
   ```

3. **Add the remote repository**:
   ```bash
   git remote add origin https://github.com/vibhuloomba/ajit-holla-someshwar.git
   ```

4. **Add all files**:
   ```bash
   git add .
   ```

5. **Commit the files**:
   ```bash
   git commit -m "Initial commit: Static archive of Ajit Holla Someshwar story page"
   ```

6. **Push to GitHub**:
   ```bash
   git branch -M main
   git push -u origin main
   ```

   Note: You may be prompted for your GitHub username and password/token.

## Option 2: Using GitHub Desktop

1. Download and install [GitHub Desktop](https://desktop.github.com/)
2. Open GitHub Desktop
3. Click "File" → "Add Local Repository"
4. Navigate to `C:\vibhu` and select it
5. Click "Publish repository" and select the repository: `vibhuloomba/ajit-holla-someshwar`
6. Click "Publish repository"

## Option 3: Using GitHub Web Interface

1. Go to https://github.com/vibhuloomba/ajit-holla-someshwar
2. Click "uploading an existing file" or "Add file" → "Upload files"
3. Drag and drop all files from `C:\vibhu`:
   - `index.html`
   - `.nojekyll`
   - `README.md`
   - `assets/` folder (with all subfolders)
4. Scroll down and click "Commit changes"

## Files to Upload

Make sure to upload these files/folders:
- ✅ `index.html`
- ✅ `.nojekyll`
- ✅ `README.md`
- ✅ `assets/` (entire folder with css/, js/, and images/ subfolders)

## After Upload

1. Go to repository Settings → Pages
2. Under "Source", select the branch (usually `main`)
3. Select folder: `/ (root)`
4. Click "Save"
5. Your site will be available at: `https://vibhuloomba.github.io/ajit-holla-someshwar/`

## Important Notes

- If the repository already has files, you may need to pull first: `git pull origin main --allow-unrelated-histories`
- For authentication, you may need to use a Personal Access Token instead of password
- The `.nojekyll` file is important - it prevents Jekyll from processing the site

