Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830156;
	b=inOqXAaB7gi7OlrGIdjtVTGYKX1jdKR/q8HHZLvVux+vTptlyQ2Yk8ZUfPKg0oISJxe1
	 6F4vZxPrnwNz+0hXuoI8QqAye56fX3VR6CUBEH/xVeU+2k4RIy8zMkeWh2SmO7K8T/pCL
	 gJhCcJk9q+MK/cfNwRCFJ+7nJIGG5JojLyjbYSozYrs3IbOO82RUxON+6p/xfCqPNMm//
	 0idItryNSxYcPrU9PgZ2HhRrZsX83QnYEZ4mFljGTphppIIxolXbRyD8i63YR0sSZ6p8U
	 5iw79ZFUQ4LvbW42UNQqYvXZkrOFgGlRFjkvVRWEu2ZhJvOHOqEeoSX23jPNE23wUjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=54Lyh9mXa8mwl1jjKD4womF2Ql51ndHvWMHDOGrZg0U=;
	b=xPtxKoYo4o0Db/JufbOE6Q5btldkPu+Pj4BYNJ+NPqB3lK0ACeD7GbCXohr376MJaQB4
	 P5F0FcmpGpB1Sue0X7yqSOjFvPze+Aw0jT03MmHq6N3/RJZ2HGL91Pu2I0R8fi/mxmrQQ
	 1BSig4grrBlk3NKriwE+U5WjXNNK/Jvh3t8cCpLmcdu15KbkxZGGKvdC4o86p98uHYN8y
	 tHoMN1/hp5orpCcQlaCF360yfHMv3UlJBxGmUfByZ448TQQ5AuBOcmTTMP8oXEqHEL3I1
	 UbBXEOQhO5tD5TjmubIEMqoV2IYv5zQEKWTjnusL9X1WJHfrPWcEsiYgT/lgJoy6Ptw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="L/ybGdvK";
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C90606A689
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 15:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50C90606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L/ybGdvK
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55d6deecef6so10094591cf.2
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 07:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830155; x=1797434955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=54Lyh9mXa8mwl1jjKD4womF2Ql51ndHvWMHDOGrZg0U=;
        b=L/ybGdvKow6YRP7RzejBwduWvqXcxvcTR5qokD228Ey5fdB59OWqZZ3tolPFBVBjPQ
         MQkikoJGkniYQlAn494erIVjrwQzYsIfg5+ZZGpcqVAI/LnGbR1lg9WLclYkwOD+3SfA
         AD0rGMiFP8FVuNk8TWtkRFqlI2SsVQbQBWXLY9gA25o4FL6fFoSfRaujPB2bA2K19tF2
         6NGsEYzxgcGDpRGx5B9DKBgXOUdn7iF0dwMNoF3SzLk4Ail/kRyP9+wlYOMEpl5/umWk
         CJYbP6dZP9goqf2tHkOvfTQ7MRIY7yctHBi5E6ZW2DdT0/NoPNnBE6xVSC/HYTFxPkvj
         xk0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830155; x=1797434955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=54Lyh9mXa8mwl1jjKD4womF2Ql51ndHvWMHDOGrZg0U=;
        b=iXKD7Gu80dOUI9tzVMbzucQJg3gYiXuWXArHzztvctOn5Kzv1/ZvHJadN1vPgZxq1v
         pIVuv+vmF+PAyJ0wCwyy0v9K3f9aGHs2FC8QKAH+HTp5EuqXoz4k5UjE2q+fTg1fFNDz
         9GFBGt4ixFGHpJzc7iWNw1mOEtrgkXOs6xqAm5HSUlyHPFjjnBDYVn0rzbyQjikvXfZe
         Dpe2d6daz7bMnBE/jyx4GlBpMoOcvBTrrqiOD03Bu2hT7aoAWIYgHMYibOZIoHsJGFEz
         HaCEixclYW0uyhOWq2cWsDjVB3UPvT7Fgl9OmHlrPWX8LNsuYy8pou75K8aerfdlDKHH
         TpUg==
X-Gm-Message-State: AB4q+uGF2kQQp1a3il4VNcZRiLOqR5mNytk0QUpLwF/KaCcjySpIo2I7
	/OXZAHgxo6BqugqHGySnPGUPDCJlC4wocqo6jRx/Vo6eJZI8VPx/nEdB+NnV3peM
X-Gm-Gg: AZFdTZeYTUnSqenpNjx1cYixJ54/DeT0P3i5D1EPekKU75HBUQHynvgSY36wqmG1JeR
	NOwE9PjhwBYeZ/qNiUlzMlXi7nHQ7imi6bIgt0AxcCiW9/lqcebYittgHsQukQL/JT6F0mJxXs2
	wPlPFmNdb4n5l1UjBFF2KXzjPmEkaiKVn9JEaATWZRMpQnojmISsqwhM20BhwTx+rXuS1xan0Ez
	y8ZpdV2tAdPSHd96aIPq63QF+Ifb3ha5F2z7aU8ORz/g6UIqBy5FWTHZAu1XKKO8I8vGUSY1NT8
	QzTmlXNoR+b/cKG8neRHrKkVRGfaisH+THp+69nHp4unjAwvBtAZrjCTybZW8o/17xjbanReGyN
	1hZjVS3REpsL2kITrlwZm7Xgj0Ax05xfPnQZAlw0j4J7kznyRwHdiXymuCbYa145A9v00OLQS9V
	Ym4NmP41WxY//T/Im7dPmm4bXOeiOi+cuYf5ZbjEHywUT+Z0QnB+vkyW6X8CPTyJQfIgmDWFYqj
	WcBspr4veHQdKg6+mXui7h0BGYCGaai762tMByFrgd8TYeEUBRVEtfVMAkvDhZEdnTahuLlSNWe
	szCCP2RntcyV6q8Piggk+0IohzHEIRa73QhLyv6ofR0rBkaR7dppb2/2y5OsKUqbXMRVwZmshIZ
	tZMf2S/C9p49pF8DdF/SB1XlNgttlWYDV7s94KrUVpkEv12Niovubp8/1lh1qLf2+J7dRUJk45t
	bG8ALARimrUTLeqW2kOXipuej6dDLvEUdzqZQzQmsIY5Xy3A==
X-Received: by 2002:a05:622b:101:20b0:536:69d:9cd3 with SMTP id d75a77b69052e-55e7da33881mr28446421cf.77.1796830155475;
        Wed, 09 Dec 2026 07:29:15 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45bee0sm23557121cf.15.2026.12.09.07.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:29:15 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v2 02/11] restorecond: install a libselinux log callback that escapes control characters in messages written to stderr
Date: Wed,  9 Dec 2026 10:28:40 -0500
Message-ID: <20261209152850.17653-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209152850.17653-1-stephen.smalley.work@gmail.com>
References: <20261209152850.17653-1-stephen.smalley.work@gmail.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Reference: ANT-2026-EYRTWR7N
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 restorecond/restore.c | 54 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/restorecond/restore.c b/restorecond/restore.c
index d46439ad..bd645c5d 100644
--- a/restorecond/restore.c
+++ b/restorecond/restore.c
@@ -1,8 +1,59 @@
 #include "restore.h"
+#include <stdarg.h>
+
+/*
+ * Log callback for libselinux.  Its messages name the files that appear in
+ * the watched directories, and those names are not to be trusted.  Write
+ * control characters as octal escapes, so that a file name cannot end the
+ * line and start one of its own in whatever collects stderr (the journal,
+ * when started by restorecond.service).  Tabs and the newline that ends the
+ * message are kept.
+ */
+static int __attribute__((format(printf, 2, 3)))
+log_callback(int type __attribute__((unused)), const char *fmt, ...)
+{
+	char *msg, *buf, *p;
+	int len, i;
+	size_t n;
+	va_list ap;
+
+	va_start(ap, fmt);
+	len = vasprintf(&msg, fmt, ap);
+	va_end(ap);
+	if (len < 0)
+		return -1;
+
+	/* An escaped byte takes four bytes. */
+	buf = calloc((size_t)len + 1, 4);
+	if (!buf) {
+		free(msg);
+		return -1;
+	}
+
+	for (i = 0, p = buf; i < len; i++) {
+		unsigned char c = (unsigned char)msg[i];
+
+		if ((c < 0x20 && c != '\t' && !(c == '\n' && i == len - 1)) ||
+		    c == 0x7f)
+			p += sprintf(p, "\\%03o", c);
+		else
+			*p++ = (char)c;
+	}
+
+	/* A single write, so that concurrent messages do not interleave. */
+	n = (size_t)(p - buf);
+	if (fwrite(buf, 1, n, stderr) != n)
+		len = -1;
+
+	free(buf);
+	free(msg);
+	return len;
+}
 
 void restore_init(struct restore_opts *opts)
 {
 	int rc;
+	union selinux_callback cb;
 
 	struct selinux_opt selinux_opts[] = {
 		{ SELABEL_OPT_VALIDATE, opts->selabel_opt_validate },
@@ -10,6 +61,9 @@ void restore_init(struct restore_opts *opts)
 		{ SELABEL_OPT_DIGEST, opts->selabel_opt_digest }
 	};
 
+	cb.func_log = log_callback;
+	selinux_set_callback(SELINUX_CB_LOG, cb);
+
 	opts->hnd = selabel_open(SELABEL_CTX_FILE, selinux_opts, 3);
 	if (!opts->hnd) {
 		perror(opts->selabel_opt_path);
-- 
2.56.1

