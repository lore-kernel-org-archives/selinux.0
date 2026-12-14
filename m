Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271671;
	b=cQ5M2i+qMWANIv/M00h4cLejXhwpYc87efCTk2hSzHuR/jXUEh6O7J15jUFX+FoBArXl
	 wpsB52S/aGIrDM36/EKsI6nYutNFttOzKNxZIaz1UqnpOQl5G2UJPNGs04ZpHnrrqpALr
	 IhT/QSl+acdUVRiY+0W4HbAdQu9RK2peY1r0DP4D5NE0r3wLivmooQSmFmMiWzTLIZ45P
	 ddrPR6SnSanw91LZ4GOzD/oL6O1dA6RCxbITsgVSS1drPo/M2uts/2zxCyAVC/7tCYN+T
	 muBnd3DbUhK/6QW8oTSitLd4VwNxroL+6jEa0DXgVxsVqzIYMqS7bH7t+LUU1B4DdXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qSGB41rNy4XokivydmCU5vyHdRuJcP719p3ckp74Dig=;
	b=XXAdKQlsA27MFEB3ooa97mQlY11MzfjCU9SspBbKus2dQCKBDoKG39/G2qx+shVFdQgb
	 ISAXpehtqN2K5+qtE+ALw7tOKZR5tn9GGSJFMZzwjdkIIg0fPm/JRNumOa0n7sPgoCx55
	 0xp6+tx1cQkfbZX1ufoptIQltlG3Asu4hrjD/yK4D8yChDryMcl2FsWF1IFvzZH2wBDqM
	 TVCA4cntr/+cgvySRW2UbFnkX7R9lVdQ/SrPoLUwUJi6BNGQUCxhrbf6Xj7TsSBNJ7i5i
	 H0JwhoeokMTiCW+aENf4A72FMME0k8N6k611vXqhV3nigi8hHCNVYClkoxoVJNwbZ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QiqSrocl;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B32DF606A31F
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 18:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B32DF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QiqSrocl
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5602618c178so10288811cf.1
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 10:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797271670; x=1797876470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qSGB41rNy4XokivydmCU5vyHdRuJcP719p3ckp74Dig=;
        b=QiqSrocl0vIF/0a9ipJEOD6mChgZenIJU2Z0/0w6rIMFKOmyO5QN2QaCSBSQetoak4
         NhFgZdA0C9NDJNvsdsapWogG+GLHUkj9wAoU2arpopShaXSCeR9zUq/lrfr7HNlGTxCD
         6XdZsuSithFP5rIkljzERpm87sL6DIf0hdpj8OPuLhe2KlrfGfBKuGvppN/pI+nHu2a1
         9A0O+QJUveDJCdqjfWcy0EVvuW7gMh2cmOUYFckarJvILdJrbq5MOPvroAHBextN2lid
         naR1uybqDDIIQHfZ4KtW/Nk4cVgp/NjiWWGoXhqxiD5+MKXEUMjD1+xiYLvhuMjq85+d
         N2pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797271670; x=1797876470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qSGB41rNy4XokivydmCU5vyHdRuJcP719p3ckp74Dig=;
        b=Df7RqtO5aScCVeM1RX1zEJ9XOOY+a1nHAS9lLO0v+RXyAIE5JXkN0XJrW+FeSCauUV
         6KOBSsWCglS0uB+0IL2HXlqnnEpMawNcWX4BM79bjLKMVVzewTfkg4EMwUU04sLJYhFw
         FlUxxOwd3GiKCyMgZHW8nxZK2T5DXqZz9kagJWO5hc6BPz8KaWXZX2OyPcefyWNiONo9
         1ebVLeLgHXAZ3ahSIyBmgP1xLZ0QpiKzSBDpzaINKZxO+r+j3wrQ8bhfZ5mAvIAy5bR1
         5T49rKF8RZBipWtsNAxN822ayXFq99RnZrpGS27btLHXFOc5yc2F1O3UOJ+JYMAT012L
         Zy9Q==
X-Gm-Message-State: APuU4Z/n1AmS2h0qFXRSkRC9m8o2Y4GLYFhH4smFeAxCSV4uzZaKvGR6
	CITRda7vBq/+GWhrIB/qEAkJvALCTJ9zsHktrpF4jtTuJ0a3+Eg9gSd1xVLGOdiO
X-Gm-Gg: AZFdTZcCqqD4qCvkID4E01wkeOtKV0iSbFkQBm5ZER20YMyyj8A6940Pycmq3N9mEpb
	0YfpUxMUH/+3zIn8lEchgwC7/v4375WyBhbo4vgMgA2eD+CpM0tERuBcj1AL5F24UUhtdO4mOa+
	yFle0OgdTjFpOFe/GHcGboqdNCYS53pZFU1Qc++p9y4f4X3tZhZcggBPGAc7i+D09jhAP3UOOKx
	gRayPoe8he2vkTMwH/ZI30esn+bQ+jGrNNt2zvYXIDsAkOegO+nKt2ShOKZq6DEWzoW5v6eakWz
	6WqG+TxxjoVp7veZNp2zlXVWlUKgM7s6b8cRy8DbGk/OR5S8yi0Cmt6UKcmr1VwpVSQrNtyHIn4
	hBlCVjSCYfoOfGeu++yZkANl1ou5xHSWGn1f2zoRuiADR1H4ZqpmYq78A/sMF8vMVTeE/xtKIhd
	17trbP1fklueKLElRfXookbVqffPahbYbBIHOUwKMnwZbLNKEGS8GEPy+TxRMWx+2VB+t0jxNqs
	lXdie6gEO/WcQZvyuweKsTJHeGPaWRrvVKtFcVi0EfpG3l3uZPAr+PeBWW3MDohbRiTnJdkJjiT
	cskG+c/g2Hn2oaclu5paKDrxZKm2w54hrLAPYnHtJxFl/TssoH/je6VtGkoZ74ljon7z8ly+dK7
	bSTff4K7WP38YYS9mG1tOdqY2/64k/Fg/6NQu4iKTv0/kd8eG5PibjbyhORQ9F23q/Ha7RmCmuK
	Pifnt1fBw0umJqVQ3TCTEZutQF+zh4H7VRBIvk3HUOJoReGaQhn1HjbAdWayduTz9lLwQM
X-Received: by 2002:a05:622a:5c0a:b0:535:70b4:3f82 with SMTP id d75a77b69052e-55ea9e19db7mr134599011cf.72.1797271669698;
        Mon, 14 Dec 2026 10:07:49 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5602c41a6a4sm4491081cf.19.2026.12.14.10.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:07:49 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	bsloane@owlcyberdefense.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v2 2/2] libselinux: use the current enforcing mode for unknown perms in fallback mode
Date: Mon, 14 Dec 2026 13:07:33 -0500
Message-ID: <20261214180733.190261-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214180733.190261-1-stephen.smalley.work@gmail.com>
References: <20261214180733.190261-1-stephen.smalley.work@gmail.com>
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

With "libselinux: Allow unknown permissions in permissive mode",
selinux_check_access() allows an unknown class or permission when
deny_unknown is set but the mode is permissive.

In netlink fallback mode selinux_status_getenforce() returns the last
mode seen on netlink. That value is stale if a setenforce notification
was lost, for example because the netlink receive buffer overflowed.
Add an internal selinux_status_getenforce_current() helper. In fallback
mode it reads the enforce file, and otherwise it uses the status page.
Use it when deciding whether to allow an unknown class or permission.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/avc_internal.h |  1 +
 libselinux/src/checkAccess.c  |  2 +-
 libselinux/src/sestatus.c     | 14 ++++++++++++++
 3 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/libselinux/src/avc_internal.h b/libselinux/src/avc_internal.h
index a187ad171fe9..04c74a99179a 100644
--- a/libselinux/src/avc_internal.h
+++ b/libselinux/src/avc_internal.h
@@ -36,6 +36,7 @@ extern void (*avc_func_free_lock)(void *);
 
 /* selinux status processing for netlink and sestatus */
 extern int avc_status_is_open(void);
+extern int selinux_status_getenforce_current(void);
 extern int avc_process_setenforce(int enforcing);
 extern int avc_process_policyload(uint32_t seqno);
 
diff --git a/libselinux/src/checkAccess.c b/libselinux/src/checkAccess.c
index df0af8285e86..c598966ab3d9 100644
--- a/libselinux/src/checkAccess.c
+++ b/libselinux/src/checkAccess.c
@@ -23,7 +23,7 @@ static bool allow_unknown(void)
 {
 	return security_deny_unknown() == 0 ||
 	       (avc_setenforce ? !avc_enforcing :
-				 selinux_status_getenforce() == 0);
+				 selinux_status_getenforce_current() == 0);
 }
 
 int selinux_check_access(const char *scon, const char *tcon, const char *class,
diff --git a/libselinux/src/sestatus.c b/libselinux/src/sestatus.c
index 6a320cb65dc1..9302410a1ea6 100644
--- a/libselinux/src/sestatus.c
+++ b/libselinux/src/sestatus.c
@@ -204,6 +204,20 @@ int selinux_status_getenforce(void)
 	return enforcing ? 1 : 0;
 }
 
+/*
+ * selinux_status_getenforce_current
+ *
+ * Like selinux_status_getenforce(), but in netlink fallback mode it reads
+ * the enforce file instead of returning the last mode seen on netlink,
+ * which may be stale if a setenforce notification was lost.
+ */
+int selinux_status_getenforce_current(void)
+{
+	if (selinux_status == MAP_FAILED)
+		return security_getenforce();
+	return selinux_status_getenforce();
+}
+
 /*
  * selinux_status_policyload
  *
-- 
2.56.1

