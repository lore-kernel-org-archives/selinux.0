Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933516;
	b=LnAfBeQyQydzO3FsmDjyH8EE1myS47vyWL7T8yUvhIxeDMlPEbpj1nfrDyb042wabrHs
	 YNS0SQRLlx+ubTUoHdNUHRniI0NzmCuhZXns+d429jaZKEKqwGr1bI9OjgGqX1Qh+FmuK
	 6F02uTWEtqzvuy/NOhSEjfAtBPQecFakz1xm9iV6LjDdSiTUntw5cN2+rkl5LSI+vhmx/
	 mW7V8iV8naGUgwLENKD7RiyWHtKtbTJsF4wHJnSl9HWw4QyDPjEtvQ2qs542k9q8lJb6c
	 jZj884nuZ/Tt1xt0H1WpEHE53n8kMIy3gqm+pRDiPFbF+V7fR4hVYjR0cwJ0ZqzdjCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JIGjeD0U/W9Xr8IRpdU4cw8Pmg4MW4uVL1aLYQAcK6Q=;
	b=L42Y7fWqZq/KQIS48Yfr3+WpW+Jh2b5jqLuVFm2Ndxev7ObXSnP0L8v+YXzgSHmSRW1p
	 THzaPAmYq8YNSiDeI+MbU0jWl1p3eVCfQgOWgbZCrDGpWRCP5azRlz0XJLf3Xh8MUeUGv
	 6A7eyvwvdQgxw84YjpZmbpcaJQJv6tI/B2tJrCEIKR8KlKxmEgNZJNVBE5ZyDsTFGKOfw
	 z8nLzhJWsJAw0qKMPeKW034zOC8IaQXrBvrfuav7AnUdTtjP9XPr8Ts3UTHJh7H21LFRp
	 py0jLSYwYBJ1vlucN4oTrog5pp4ik8p+A69M2JUoousozQzv2MfuxDKro5MH1fH5nYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6sw3TEg;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88789606A33E
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 20:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88789606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6sw3TEg
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-923e570583cso531916d6.2
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 12:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933515; x=1797538315; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JIGjeD0U/W9Xr8IRpdU4cw8Pmg4MW4uVL1aLYQAcK6Q=;
        b=d6sw3TEgUjwLp4o4kOKcLN8QP98vuQocuVF9JEB8heraYGWA7vsX8xtlSqdGMOrSAv
         SGlMb2OaGTCvUESHC6LkvSMLCVutp7Yz3/iijyhov6pExatLfYkYM1fkEE0d699mi0HZ
         1qbEYvo20xnBGp+GiAp5O3pmdxS+rY9d1za19HWJMrJvU3pyTCXEAt2fJSojnAfmVO37
         8yy/6CIhNnNWSQrx+IbK4sYzHRx8MrHfOzZrqI7NpxuSFUfjS/Vhdf8yzB/lrgjmG0dF
         zGfFIfxxhdG/hZhuFIJWYMIBkZYNUwwVZdDiDEEyCuXG2gd8uOjnN+cXGms1OefqNyhJ
         TJlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933515; x=1797538315;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JIGjeD0U/W9Xr8IRpdU4cw8Pmg4MW4uVL1aLYQAcK6Q=;
        b=beK+raZVh5DtwnJBWBHBBgbJ0ipTFRmJWFbZxjLxj3SfDCK+oo2vHpmoocsw3MDwnC
         9uUbrsQQ4t4vGDOXJ9x0Gv71CP4Sg0/lybMhlULawKE3KC1M4KAHYSyurMkYV95JgDs0
         5wOA/Yh40wAo1GYgNEFVMrCWYIWlK4zdF5n+i6XHF1OTf2Si1ZfealtHnhPnFXSVVEml
         QCpra21rvzIWRru0oHATPBPeoBEdqWN5SuFgR2t4PXyrYs/V4HmwdwHTbVfdf2VJpM2w
         SdljJowcLxW1wTd0qrZn3aYxnD2iVEDhgQq4hzTVCI7VytvD3LJeGGerlfRLbOdc92yS
         577Q==
X-Gm-Message-State: AB4q+uGylLzFZlgw18IxsGqClB0cVXvQ1uS/XKBXcI5K6h8OoUuJBlV8
	Uz2iybz9RgmYDSdCk37uRefscWaJBoNZs9X1hO8smutq36qix7uMJYfWpay7QLPw
X-Gm-Gg: AZFdTZdtWdLF9HCysPb5ytUIcruleMAX3crsSxFwBE8LdfoAJWam9UUlxqjdr/GIHqG
	TfHoP1IsRtedSqpGvA2ntBYtnT/hroKux1AovGJpBwAX+n48puXE+fiQ+pcCo0xBffl/FglMwm0
	EpzSvM4CsEH5Rxsq92rsLSsHV6dr+tUeRWfeBitPVCIcn5m5s7PGQk9aykrzOKW8B8TSSfhVxvw
	0HzQ7L8rqCGVR+t5IQy4JvrR7lyJNaplVk07UiZnS1ap/ELloi/C4uBHE3rCx+JwGF1mrJyAht6
	CFzI1Qgr7aIDSU07NtyjldDz9JSWSWMBiGlsu2pw+eFLDlhEd9PaD4M8PyD40GmiDJRaq8Cw6bS
	zKy61on8A2l/sOt3m48cARjMp+gM7cEhflqElAWfeB6XhpM3kkLDeDQ+IwkR0Noe0HIxAh/N9yH
	qOZ0HgeRKzP+TszgiNNX5lzgpsqf0AFHiFcUF7MStgpLJiDOura0372ahPTfH9kmYGaDUQBs7se
	4RM4/tECOUV47JB+4zWwFR0LDYgUF4F9VtUiRfndQDSuHt6MRBk354kbOpoJJHy2ZbGT3ys+OEI
	mvWdSX2o282sW+IdZnd+Vo8JMP5YMGNxTLFIFJYr3S0JiyUXuyPuQWpatuQXTyL6cF021lq38hz
	AziS/nNinOjND0EkER0y/y12vs9Cn66byW8tWUgHri8BsAd4Jk2Jo9CE/P2U7SPErkKpWDOuv0P
	pVR/brw3uBTFe4A09UPRjbqwBmM6Qp77vpOKrbiCsyScLdJA==
X-Received: by 2002:a05:6214:226b:b0:923:e204:c27f with SMTP id 6a1803df08f44-923e53e5146mr3145036d6.29.1796933515533;
        Thu, 10 Dec 2026 12:11:55 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3eaa31csm3043186d6.19.2026.12.10.12.11.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:11:55 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 3/3] libselinux: skip a subtree if its stale digest cannot be removed
Date: Thu, 10 Dec 2026 15:11:39 -0500
Message-ID: <20261210201139.28215-3-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210201139.28215-1-stephen.smalley.work@gmail.com>
References: <20261210201139.28215-1-stephen.smalley.work@gmail.com>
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

Handle digest removal failures as traversal errors before relabeling the
directory or descending into it. Preserve the removal errno and honor
the existing count and abort modes.

Reference: ANT-2026-H5JTK74F
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/selinux_restorecon.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/libselinux/src/selinux_restorecon.c b/libselinux/src/selinux_restorecon.c
index 2689579bf781..59a15cd93033 100644
--- a/libselinux/src/selinux_restorecon.c
+++ b/libselinux/src/selinux_restorecon.c
@@ -1509,10 +1509,17 @@ static void *selinux_restorecon_thread(void *arg)
 			    fremovexattr(rd_fd,
 					 RESTORECON_PARTIAL_MATCH_DIGEST) < 0 &&
 			    errno != ENODATA) {
+				int saved_errno = errno;
 				selinux_log(
 					SELINUX_ERROR,
 					"Could not remove digest on %s: %m\n",
 					ent_path);
+				close(ent_fd);
+				close(rd_fd);
+				prune_pathbuf(state);
+				if (note_walk_error(state, saved_errno))
+					goto unlock;
+				continue;
 			}
 
 			if (descend) {
-- 
2.56.1

