Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262854;
	b=ltk6VBWNxN9zSzkWM2ipZY+0RQkOI/i4//ulEZ/FGBByZss/P5GLHrqdNfsUHGUCSWd4
	 Mwts5E96hkcHshWlYYEvSOQQ0Xd47SKxltv/XsotCY7mVXWJcp2iMw92Vzfpc1uKM1v2u
	 J2MNNWdsdANZA60D7zmUFyYohoBisy6dWLRNTVxOWlbtGn9vFOrSPvJGDwYManROe/Zsh
	 Bp6HJwcFWHKXy7m/Pb4WTaZvxOgJnXEHNf/7DjpbICO10bfr1WX7g2JDohDYrUhOWAlmH
	 uqcWLwX+9lrQq6FYBFPzNRHKdBUPWUbgTOp0N8Ufv7QGxtyMo3Zln9aawdYspGEORfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=yFUdnPVUvPLEytR/i3bgxadp8JwBlg0lHSsipb1i7fQ=;
	b=ANvncg1IKRuN4vtuYrrfw8cAmgUuf7KN26j29h1O2ADW8wwOt4mXeuMjRxZ9XTwW28x3
	 7RSg4SUBuUBg9KU7+lbzwgodOotYbgyQ+I/OeST7SF3M0L2Ws5/pi2q9ID4kCDny6U9VS
	 8rFcBdNbkErGGM4i6e0bu01FdUmK7QJq9qb1NNZqugWMh+YuKaEsCjHmTgVS8bPoecTIi
	 k7ilPBkzw7RBb1I7lv1hOnyilI3srd9xUR+T44PJ/hfQnnPT97WTi7PLMBTpgnZ/wSIom
	 kir2PSn0A0aG9TyMLtSICGS4V0/HN26IAMojj/+3UWjClpKFQFnBcbVd28mWr/DTHdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0HbvSXJv;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 954C1606A33A
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 15:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 954C1606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0HbvSXJv
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so1422905e9.0
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 07:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797262852; x=1797867652; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yFUdnPVUvPLEytR/i3bgxadp8JwBlg0lHSsipb1i7fQ=;
        b=0HbvSXJvRR740zsHlvwuYd/JxcVplEL3fAIJ0AngacF6mrEYAbB7+RwrYrHxwDyIPg
         6h34j4Jb7Ouk/c0V79afO+k5hhrdpgTZYee5CAol+rXxmFq47/CQeyupG6JoOM8WY+2j
         GtEYzjbvMHPaP+D3S6YOIfqmVTdXWIWUFSm4NDsM4eYAvh1k1A5V4RmWFsSISbTj8T86
         Da8PtYHgkVuDt7dasoVeiXK+1hQ78QC7sNs2iOolVGnGR4tkNINbRa6ppMRK/8b/fO7W
         R3R1h7fia1fzidSDNsXpicvJS8T/Qti1bcZPMwQY2EFukhsYhjSjwdTP31FoZCizryQc
         CY4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262852; x=1797867652;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yFUdnPVUvPLEytR/i3bgxadp8JwBlg0lHSsipb1i7fQ=;
        b=pbm6Ce35n5HFuYL3MJgs8SM+e69PefsWxRoto5alaqAg5owl1zOArDux/mYl8cP4yd
         Ykr/4hYq2rZDkppGFnso9eDSuPN0sH6XvKLZrUVCE76SszYhtvdQTAZINoa5EhWUeMCy
         ksXJszCAB+65AFCIUyn67WL7/YIAMsl42intz+bgECDyxqgWUKiU5LkLyNzQVp3iBM+3
         ZzhZFIE+R2nIzY+HeNd69It/tBRebyQVCR65ZCGsFH6zcOgmwpWCRSoQ/l1w4raRYEoc
         kC0ECpXMdNwHCjzbOVfgUHcztTREMnSNsSd+0loS96oD0zsBZKFiJ0k2oDM87Lmd2vCs
         ngCA==
X-Gm-Message-State: APuU4Z81du6Frn5hWKb52fK7tSSgGabMhJnHJ0JE7uzubyCbAv8EHaME
	ZAkTk8fuyCeYcR09exdB3WDvMN+rZcyrhxxna/CQAc0oOqT/cKbo7ys1l2JlzokHsAo=
X-Gm-Gg: AZFdTZffZkSH172dDgYOJGYHUscPcucnqKgZzcom8SLbGaiiRyiR0LxcsBB7E0rVvrf
	P5MKfsJRCh58gdRb6evpsTVMZx1m2h56C09z6eyVe7owqVqUrNGivK48XJ8rR8Dj+mKed34iWMy
	KOLKBxCM0VvgYUosrJYEIM7BLu0IpssoyDc1iEJ2Doehlxg5FEo/jJI1ySxayYwVi5sOwRjCuvD
	csmuHddaW8M8fiQfM4Nbgf1n/4iz918s6gNah64MmYu4EXCK2UQhWC29YUPWLDpnzKEvBg1qLmC
	9+kEavXThDZVJhQAfSsGVGflDE0GYl25nyNy+XgJb6Ti7o4XA8XanHM26sILLQeSnickgVR8nW9
	xb33balATd5KbQ/2M7CLr66M9My6s/05Ger60GDlvuMCxUU/6a19/cxBsIT+0Hu8szSCn6TBCkD
	PhEsB5lcnrOmnLLpPNdVCiE/IMmd4LOwixXkPeZ1chKj8PXnqX3jk0/qEi2WdvHwE+DDoCtaZsD
	MdPYFmHw76nkfw8WTU8fMy7Py0oumBL+i4UdMHvd7dEQjK2PTCUT5/ktlFHR9IaIARZ9mqkhANv
	9U+IJZnkpgZ/8f7yeur1hBZYbO99G2jNeb8SCJFs9oLpsMYM4R0qRy769k2SJ1OVcSk/aYPM9h0
	hd+17lxeznROPhhcjTc4Z4TKgf2++ig==
X-Received: by 2002:a05:600c:600a:b0:4bc:277d:d8f4 with SMTP id 5b1f17b1804b1-4bd896f98fbmr6973175e9.19.1797262851808;
        Mon, 14 Dec 2026 07:40:51 -0800 (PST)
Received: from ubuntu-testserver01.home (83.29.14.164.ipv4.supernova.orange.pl. [83.29.14.164])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cff1sm10753453f8f.42.2026.12.14.07.40.51
        for <selinux@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:40:51 -0800 (PST)
From: Viktor Pashaiev <w.paszajew@gmail.com>
To: selinux@vger.kernel.org
Subject: [PATCH] libselinux: wrap calloc in test-descendant-oom for GCC 16
Date: Mon, 14 Dec 2026 16:40:50 +0100
Message-ID: <179726285080.1837000.12684059796609858380@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

GCC 16 (-O2) optimizes malloc() + compound literal init in
all_node_specs() (src/label_file.c) into a calloc() call.
test-descendant-oom only wraps malloc, so calls stays 0 and
assert(allocations >= first) fails.

Wrap calloc as well and move assert(!outstanding) after free(stored),
since stored is allocated via calloc after the hash failure and is now
tracked.

Signed-off-by: Viktor Pashaiev <w.paszajew@gmail.com>
---
 libselinux/tests/Makefile              |  2 +-
 libselinux/tests/test_descendant_oom.c | 25 +++++++++++++++++++++----
 2 files changed, 22 insertions(+), 5 deletions(-)

diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 4f9f918a3..0bf51d521 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -116,7 +116,7 @@ test-avc-stale-locks: test_avc_stale_locks.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=malloc,--wrap=pthread_mutex_init,--wrap=pthread_mutex_destroy,--wrap=pthread_mutex_lock $(PCRE_LDLIBS) -ldl -pthread
 
 test-descendant-oom: test_descendant_oom.c ../src/libselinux.a
-	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=malloc,--wrap=free,--wrap=getxattr $(PCRE_LDLIBS) -ldl -pthread
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=malloc,--wrap=calloc,--wrap=free,--wrap=getxattr $(PCRE_LDLIBS) -ldl -pthread
 
 test-regex-context-lifetime: test_regex_context_lifetime.c
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< -Wl,--export-dynamic,--no-as-needed $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_descendant_oom.c b/libselinux/tests/test_descendant_oom.c
index 4cfb8249f..93a9d68c2 100644
--- a/libselinux/tests/test_descendant_oom.c
+++ b/libselinux/tests/test_descendant_oom.c
@@ -15,20 +15,26 @@ static bool active;
 static uint8_t cached[20];
 
 void *__real_malloc(size_t size);
+void *__real_calloc(size_t nmemb, size_t size);
 void __real_free(void *ptr);
 
 void *__wrap_malloc(size_t size);
+void *__wrap_calloc(size_t nmemb, size_t size);
 void __wrap_free(void *ptr);
 ssize_t __wrap_getxattr(const char *path, const char *name, void *value,
 			size_t size);
 
-void *__wrap_malloc(size_t size)
+static bool fail_alloc(void)
 {
 	if (active && ++calls == fail_at) {
 		errno = ENOMEM;
-		return NULL;
+		return true;
 	}
-	void *ptr = __real_malloc(size);
+	return false;
+}
+
+static void *track_alloc(void *ptr)
+{
 	if (active && ptr) {
 		unsigned i;
 		for (i = 0; i < 128 && live[i]; i++) {
@@ -40,6 +46,16 @@ void *__wrap_malloc(size_t size)
 	return ptr;
 }
 
+void *__wrap_malloc(size_t size)
+{
+	return fail_alloc() ? NULL : track_alloc(__real_malloc(size));
+}
+
+void *__wrap_calloc(size_t nmemb, size_t size)
+{
+	return fail_alloc() ? NULL : track_alloc(__real_calloc(nmemb, size));
+}
+
 void __wrap_free(void *ptr)
 {
 	for (unsigned i = 0; ptr && i < 128; i++) {
@@ -114,8 +130,9 @@ static void check(struct selabel_handle *h, const char *path, unsigned first)
 				h, path, &calculated, &stored, &length);
 			active = false;
 			assert(!rc && errno == ENOMEM && !calculated && stored);
-			assert(length == sizeof(cached) && !outstanding);
+			assert(length == sizeof(cached));
 			free(stored);
+			assert(!outstanding);
 			fail_at = 0;
 			calls = 0;
 			active = true;
