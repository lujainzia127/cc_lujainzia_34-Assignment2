### Common Issues

**Issue**: 502 Bad Gateway
- **Cause**: Backend servers down
- **Solution**: Start Apache on backends

**Issue**: Custom error pages not showing
- **Cause**: Files missing or config not reloaded
- **Solution**: Verify files exist, restart Nginx

### Log Locations
- Nginx Access: `/var/log/nginx/access.log`
- Nginx Error: `/var/log/nginx/error.log`
- Apache Access: `/var/log/httpd/access_log`
- Apache Error: `/var/log/httpd/error_log`

### Debug Commands
```bash
sudo systemctl status nginx
sudo nginx -t
sudo netstat -tlnp | grep nginx
sudo tail -f /var/log/nginx/error.log
```

---