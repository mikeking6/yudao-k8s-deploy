
#!/usr/bin/env bash
# Zabbix 告警邮件脚本模板（）
# 用法：alert-mail.sh "Subject" "Message"
SUBJECT="$1"
MESSAGE="$2"

# 为你自己的发送方式（sendmail/mailx/企业邮箱API等）
echo "Subject: ${SUBJECT}

${MESSAGE}"

# 例如使用 mailx（需要系统已配置）
# echo "${MESSAGE}" | mail -s "${SUBJECT}" you@.com
