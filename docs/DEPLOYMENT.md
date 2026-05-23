# Deployment Checklist & Guide

## Pre-Deployment Checklist

### Code Quality
- [ ] All tests passing
- [ ] No console errors in frontend
- [ ] No backend errors in logs
- [ ] Code reviewed and approved
- [ ] No sensitive data in code

### Environment
- [ ] .env files configured
- [ ] API keys set correctly
- [ ] Database connection tested
- [ ] All dependencies listed
- [ ] No hardcoded URLs

### Security
- [ ] JWT SECRET_KEY changed
- [ ] CORS configured for production
- [ ] HTTPS enabled
- [ ] API key secrets stored safely
- [ ] Database credentials secured

### Frontend
- [ ] Build successful (`npm run build`)
- [ ] No build warnings
- [ ] API URL points to production backend
- [ ] Environment variables set
- [ ] All pages tested

### Backend
- [ ] Requirements.txt updated
- [ ] Database migrations done
- [ ] Seed data prepared
- [ ] Error logging configured
- [ ] Rate limiting enabled

---

## Deployment Options

### Option 1: Vercel + Render (Recommended)

**Step 1: Deploy Backend to Render**

1. Push code to GitHub
2. Go to https://render.com
3. Click "New Web Service"
4. Connect GitHub repository
5. Configure:
   - Environment: Python 3.11
   - Build command: `pip install -r requirements.txt`
   - Start command: `python main.py`
6. Add Environment Variables:
   ```
   MONGO_URL=mongodb+srv://...
   DB_NAME=documind_gpt
   SECRET_KEY=your-production-secret
   OPENAI_API_KEY=your-key
   ```
7. Deploy

**Step 2: Deploy Frontend to Vercel**

1. Go to https://vercel.com
2. Import project from GitHub
3. Configure:
   - Framework: Vite
   - Build command: `npm run build`
   - Output directory: `dist`
4. Add Environment Variable:
   ```
   VITE_API_URL=https://your-render-backend.onrender.com
   ```
5. Deploy

**Step 3: Setup MongoDB Atlas**

1. Go to https://www.mongodb.com/cloud/atlas
2. Create free tier cluster
3. Get connection string
4. Add to Render backend environment

### Option 2: Docker on VPS

1. Setup VPS (DigitalOcean, AWS, etc.)
2. Install Docker and Docker Compose
3. Clone repository
4. Create `.env` file
5. Run `docker-compose up -d`

### Option 3: Traditional Server

1. SSH into server
2. Clone repository
3. Setup Python virtual environment
4. Install dependencies
5. Run with systemd or supervisor

---

## Post-Deployment

### Health Checks
```bash
# Backend
curl https://your-backend-url/health

# Frontend
curl https://your-frontend-url
```

### Monitoring
- [ ] Setup error logging (Sentry)
- [ ] Setup performance monitoring (New Relic)
- [ ] Configure email alerts
- [ ] Setup database backups
- [ ] Monitor API rate limits

### Testing
- [ ] User registration working
- [ ] File upload working
- [ ] Chat responses working
- [ ] Error handling working
- [ ] Database connections stable

---

## Common Issues & Solutions

### Frontend not connecting to backend
- Check VITE_API_URL environment variable
- Verify CORS settings in FastAPI
- Check network connectivity
- Review browser console errors

### File uploads failing
- Check uploads directory permissions
- Verify file size limits
- Check disk space
- Review backend logs

### Chat not responding
- Check OpenAI API key
- Verify API quota
- Check MongoDB connection
- Review error logs

---

## Scaling Considerations

### Frontend
- Add CDN for static assets
- Enable caching headers
- Minify JavaScript
- Optimize images

### Backend
- Implement caching layer (Redis)
- Add database connection pooling
- Scale horizontally with load balancer
- Monitor CPU and memory usage

### Database
- Enable MongoDB backups
- Configure replica sets
- Add index optimization
- Monitor query performance

---

## Maintenance

### Daily
- Monitor error logs
- Check API rate limits
- Verify database performance

### Weekly
- Review user feedback
- Check security updates
- Analyze usage patterns

### Monthly
- Update dependencies
- Optimize database indexes
- Review and adjust scaling
- Backup database

---

## Rollback Procedure

If deployment fails:

1. Revert code to previous version
2. Rollback database migrations
3. Reset API keys if compromised
4. Test thoroughly
5. Deploy again

---

## Database Backup

### Automated Backup (MongoDB Atlas)
- Enable automatic backups
- Set retention policy
- Test restore procedure

### Manual Backup
```bash
mongodump --out ./backup

# Restore
mongorestore ./backup
```

---

## Monitoring & Logging

### Application Logs
- Backend: stdout/stderr to logs
- Frontend: Browser console and error tracking
- Database: MongoDB logs

### Performance Metrics
- API response times
- Database query times
- Frontend load times
- Error rates

---

## Support Resources

- GitHub Issues for bug reports
- Documentation for setup help
- Email for critical issues
- Discord community for discussions

---

## Success Indicators

- ✅ Users can register and login
- ✅ Documents upload successfully
- ✅ Chat responses in < 2 seconds
- ✅ No 500 errors in logs
- ✅ Database queries < 100ms
- ✅ Frontend loads < 3 seconds
- ✅ 99.9% uptime

---

Deployment complete! 🚀
