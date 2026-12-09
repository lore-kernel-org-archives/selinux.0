Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826388;
	b=JGRkSiLwd+Ipj/9IsR8P78R20Y/u6uws00/Zzeopg1G+9NS7u/D5HZyHH7b63LcQyXQ7
	 ExXrov+BULS/B5jgN3gzKYtjZ6CHLCA8uz3fCXrv5JK0TMMGkv1Q4O9ntJshiMoUCu99a
	 aASHlaSUABExeZT44u0LQRynZNfvQeizDKpUUEJTsAx4H32cP6RL5f+2NZ/502qPFRXL6
	 AEGrF59C/0tcXjq8hh1WgZAiIKjcpLfdiUXYAcHCSz898nBY1++b8w55GgGKowx/bcHz0
	 6MNfzoMUcuh13KTNjNoe4lo2l19rHQIu4mddDYyqIsdlgEJqeX48UK8V/HljHXsGxSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=54Lyh9mXa8mwl1jjKD4womF2Ql51ndHvWMHDOGrZg0U=;
	b=ZDASdsjqwwze9NSGt8Sc8k/kGFUcCQNK/n9DV27uJUKB0FQ0lnDOuxT6MVllukK94uJK
	 kXUVrBMNeMO+YM+uYQMa0a2XTYi6VEHrxouxVyT2xBJfvxA4WG7iSBzpZ2YDoWlude7eR
	 cCK1QQW5ln+ck3mJUQej6N5y+eLa4pYik3hKc0IuO/Zql8BY/aXvK0Bt+OF7byhU18G6h
	 YKO2tKbola85T/tKJ8j9niodSgq5/we8Ne74peyj7aRgGPtniG36nth6+gBBywwjb1wTF
	 3kcc7/hDb6H8oG+Lq1QkiC8tpYoGoRrjCD0A5m9CgGGybg2qZ1VclrP6M4xPrn3800Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxGVxTkr;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D5F9606A32F
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 14:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D5F9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxGVxTkr
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9213eb1f3a7so10583546d6.0
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 06:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826387; x=1797431187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=54Lyh9mXa8mwl1jjKD4womF2Ql51ndHvWMHDOGrZg0U=;
        b=MxGVxTkrhwAu8+qIJigT60wIm73uMpUoLANOv4Pg7vKiI+0YcuOl19nDMhP9mbBgx2
         IvvEDa+W5frr9Gyf006ntagvz6lXi/exlub3WWfaDmksxvjaj8pFk/mIEkdMu9/UjjCA
         MsBgb5VdDwK+YNt7lKAFTYe19SRUlVJmpFLIkZRMeYFr3RoluuCyocR87acGJXLZ/V1M
         QXkxZtCorxV1u6MpN2nP5uuIhr+KziIu0qsyTdBCSYweEK2+hMDX8Y0umaeVGUKHmOFU
         DoHJheSOhbFQZQt3BBdXtUO6wo/Q4tenv9wOIqUu3o2Pb8dFRg1E2Wy4F3S/+3epnFmr
         46Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826387; x=1797431187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=54Lyh9mXa8mwl1jjKD4womF2Ql51ndHvWMHDOGrZg0U=;
        b=dx7M68t7Q9Shy71g8T2y1dwmnC4PiuCgi5MTp3VmB7xKDHHPjE4403K8SqHvzs8WcC
         bw3ALWLRbzqJ5XH20L+rxfOk8V3t38BSjG0l5YgDf2eKLZtS6sUptS1EhWANI31eUxs2
         pi0/0QDSvjKNGeMmlvR4Lplu5Um30ADrXXaXRwGKn1wSAriAvZJKEipUUC7Q4/8FEHYV
         2XG70mQNHvzu8UMx4cHBaY+CMxTc0rCdLAfHWnoQYDOsz33prpMI+6B8DTD1WTRMns+b
         Slh/6KlgAdBlLYlk74ibSHZycjX/zazYrFz+2b7kxELs4NCwYgrLaSG3sV2FQqJ1cRAp
         hsQg==
X-Gm-Message-State: APuU4Z9QJTL0BSlAK9QMx2tYxt5Zluq9KN0as0uUrubzxE4Lm74M9tG4
	0D8+c7x2JVG183sIexeD+DRfdnAITzToTOjNX2Rbk9At3UyOlwr/8+Wu+K/GqsIi
X-Gm-Gg: AZFdTZcWmnxhHVW0RzVKDm1tU1KjRv748ByBkmVstXU45RUGO9CsZ/6IqWamXhVZpIU
	KXoH/nWW0haQHbtRvRo0YUrij2CU9EeXpO6LK9HF09jiOiRVVivjrVU37br4ijstavvJOnr0KXa
	RQC8BUFeVKNlmv+iQq0HMjhRNWTL79nUPNCOi4IiTF/li2ACqFrFdyQjYa2gpO/HseZEB2zfh5i
	E9Zm4IJZHPSITx3UmuRMeLpkWx1P+pLZQZACXfd+itq4aWlAOsNTGgz8reijlBb4x11y3csn+u/
	fC+UuIyLhvuEDOiO5vGMpflY5DELOjWKuyBwSbHNKvalmVjHZ9oneHCygbfJnWsPj24no9N2ntY
	UqtBsnxzgG1upgYMx1GMcZg6c9EtZD8kHZQMFOQYQ5vpUnhU7p/EpImLzYYDlbPUVdnUR4oRas9
	BPhi5yUD5t/7KAePAIegHQ0nCmBM5XO1af75NizofXSFXX9+RgxciotMewU71LE2mcs1PM7wG2X
	vl3o336nv5NjAk5RwkcYAbSYq2PZXAOwcnjOAVPl/5sHAVJmEMvt4fNyVLVZIH4nEpSftGAK8na
	oDx6g2KOsedSOUL8W9VRh+5+vw1gn1LrkV/tIsav1ToQH7Ja0KJuSf2OtNBP+6oPxXXMQCfiHUd
	0o187YoY/V3SD/i3iGs5gNkwC0IWlTog3oCCX2gpECCMPq6zIUZ1W7f11JeSglZBvXM+tCrf3ei
	eIJ7gM4tV40KSXTW83C6x4VXO03q5qCu3iCq1MAvhY0NOHcQ==
X-Received: by 2002:a05:620a:4710:b0:949:3ec9:9d6 with SMTP id af79cd13be357-94ac2f446bbmr536903285a.43.1796826387194;
        Wed, 09 Dec 2026 06:26:27 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44289eesm189947085a.20.2026.12.09.06.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:26:26 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 02/13] restorecond: install a libselinux log callback that escapes control characters in messages written to stderr
Date: Wed,  9 Dec 2026 09:26:00 -0500
Message-ID: <20261209142611.127630-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209142611.127630-1-stephen.smalley.work@gmail.com>
References: <20261209142611.127630-1-stephen.smalley.work@gmail.com>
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

