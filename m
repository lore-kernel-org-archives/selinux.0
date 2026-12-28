Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492112;
	b=ZO8HFEEPEWKPotIUwJTMkQNkwibM38d+2hSygvIm6O7myfPp6foGYbsnxOJR8qU7tJ6n
	 Gt0Jgui7Vz9EijhVGy174/CNrWDilZ2jI16tqsMzXOS0FO7obJa0u+04O73HixbxkmNYY
	 B3JWqqshY4VYmCvw8UORA7uXnv1sEFqHHslG7bJfIJL/oS67v6lEQK51/Dp1Y4NvzZavj
	 aYLBx9AVGdtMkLH/1cpRSvaPmxjpp24hLq4zhXdUhYjafTz1Trs2qioTpWFitB0crnW+5
	 +UdKZMFaeJcZIhHdCzNaHataM6lCygypKGvwRV12O5g+qsayHgtWSulzAwFWgXHizKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KKsjhTv0+m4Y0ZY3ZNQ4LGLXJxcpnqtvteGry+Zj/WI=;
	b=HjigvT2USPg0vtwxBcaCEz+PiiF/0nrFOuacfdrJShugBnvILHuu4t9VkW+X0TVNxeXS
	 xFMwrclVQ115ACcpm/iCKUSFaijYGcBWsm0K+I7vThqEu/mTaeSRMvGSFPil4QeYWS+o3
	 dInumGUKtDTtqFTY4PvMEYFaX6avBjx90ZZk4uIr581UPGSjevYJWGx3gujrcJ4g8eP20
	 B5GNYpzGnBwGkF/pF0P+RXjem0FSOCrsVTYvMfrj96zoMVg8bs3V/o4Xotmg9sBOfx9uW
	 HU2A48rOD2KdyCzqxln0G8Z6h4X4qunyC2TqMrlFjZ1wfKNg678VSDi+hTl4m1XPw9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=afTPpFY4;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79090606A682
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79090606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=afTPpFY4
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9265cc57429so35570986d6.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492111; x=1799096911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KKsjhTv0+m4Y0ZY3ZNQ4LGLXJxcpnqtvteGry+Zj/WI=;
        b=afTPpFY4icLAe057twEJEDsE908rLqGPo2WCRtzjaTp+5j6pJyby10JhQGuiVhUljJ
         Rwbk8F09t2YUqWuP8zx9iafA6bSb7FGXpx7phclt2dVc+FSOlUNr+Nswk5ULnVkWW0hO
         FbIsdJMoeNf68qMBlaxvJeK8SRnRlat7QcCrn0jrwudjS9vKY4lcTnNXIEo+ctoSfZK5
         pXTyYFhmAAfwSRu7UZkEYz+BWSQXf3cuifvh/VYdXIOoaJtPHZtGv216pvCgHoXGepDP
         hQbuAp7LcDRIk6qUwWChOy5H/iR56YzzYgPUma79QOpzwRIHBDZrO/4ljIHq/alHAv1Z
         paCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492111; x=1799096911;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KKsjhTv0+m4Y0ZY3ZNQ4LGLXJxcpnqtvteGry+Zj/WI=;
        b=bUe7MYuKMbpnuEpIzE8Hd55Wc7BwoGUuAYo71MNLFVqBec2GZ5WGAIcsyOYk8DmWKA
         WpKMY/K1xNU4T7070VMoyXM0c/oDXZ/WfyWoVAmI5HKElXjgjd3vcR8+b083XYTaUSiB
         sF9cdOGH5MtV/4JjcMhWiFVJtZHOY4h1SgBz7RZUuBlkig5wh10EdBADiIUApso2mZOo
         XAVZxtpMF5NArehgi6SRfJWHc2ugFbokKMFt59fov8WRqOxjGxbm2iFP/9Z0H5dJzoto
         yPiTmvCzxvx7K4bMerT1U3+RmiV/jSVgt5L1vZx6YJWz+F88TD9oL+mjUW3lbmaDjArS
         MaJA==
X-Gm-Message-State: AB4q+uFj8yMcvtWYAgtjaSU/L5+VvFNIO4yke8RP5hyfUOVpjlyOVhtW
	XFJ08elyC+HzNaUtT2Wt+tsbChf6w9QJBlRKT3sZ03SgjPSgaajs/ZBD5eC5I5q2
X-Gm-Gg: AZFdTZciROumL1PTiKqcU1MCVYuYtMod9DmgGl4uE2C3lf1GGamBTdhFr9TTSCwOoj0
	G+jJOHQwU9JtRWgYB6SY2hmPzsYufppKToaHtbzp2sxQek0nyg3+O6pdZntswUn60wkG3cVWsP+
	6FD3WbL/mmnjpXP68vTTFDGtOZHqvT8Rst8ZU9DRU7oXs8X859mwlm0Vm+EZPK/BjQmlhmWQfy5
	ilipR/cKD8R2UMg3Z5cvcyVjsoIQ9/1MM+dSJkgIt0xbkgUC4sxl+5oK0YUCVrhwe40X6RHAhRj
	Z2vhHoIWE8G41hCURxAOpqW3EsrPNgmlNPAFjihEFZ+bH+GLrdYufturps/i0o2kK7B7Sn24aCf
	j20H/mDkd3QyWCMCDF1+KxmU0OHCxtYBbjs18vL0WBRLbAqcDDRwYIwcDZ6YtFaZ2B/JFBBCaD2
	RaflndntD72qITMLZSkSZioM56CXPuBZBss9Z9PZ/q848egk13Ftdle2D8vr9sr+M9EqWSTo3vd
	4IFQX7dtW2SZa02fEP37kN//CjYkatfWruQMcle7vBTvXBdeBif9YQFb4nwZ3b50jWrGhN+hnpP
	Eq/O/M/8ZeSkyibsJMCtYilC11YF2DEJxOQEcEdnRy8eA5Q5npe9g1aER0tqfRXv+cyr8NNiCsu
	MzhkBXbpH97rjzCyvZS+f42Tx5bwAXYLMoc4QFuQL8/yKmJW8PyuMoJ0pa2bRZIKsh91BXb0pQu
	/fQxRW0nzHZ1u4oArClVQVOZAIRBHnYqTxrEl50F6Q3hpsGgN0A2qeZdn/YTbf6Lcmf+2Y
X-Received: by 2002:a05:620a:4452:b0:94a:86a:496d with SMTP id af79cd13be357-9562c6c9e65mr3972213585a.38.1798492111560;
        Mon, 28 Dec 2026 13:08:31 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:31 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 136/423] libselinux: tests: free the selinuxfs path of the host before setting another
Date: Mon, 28 Dec 2026 16:01:27 -0500
Message-ID: <20261228210648.3758819-136-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
References: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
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

Four tests point the library at a directory of their own with
set_selinuxmnt(), which does not free the path that is set already.
On a host where selinuxfs is mounted the library has set one when the
test starts, and a build with the address sanitizer reports it as a
leak when the test ends:

    Direct leak of 16 byte(s) in 1 object(s) allocated from:
        #0 ... in strdup
        #1 ... in set_selinuxmnt libselinux/src/init.c:99
        #2 ... in verify_selinuxmnt libselinux/src/init.c:45
        #3 ... in init_selinuxmnt libselinux/src/init.c:87
        #4 ... in init_lib libselinux/src/init.c:117

Call fini_selinuxmnt() first, as test_load_policy_version.c does.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/tests/test_avc_netlink_handover.c | 2 ++
 libselinux/tests/test_avc_stale_locks.c      | 2 ++
 libselinux/tests/test_check_access_unknown.c | 2 ++
 libselinux/tests/test_class_lookup_failure.c | 2 ++
 4 files changed, 8 insertions(+)

diff --git a/libselinux/tests/test_avc_netlink_handover.c b/libselinux/tests/test_avc_netlink_handover.c
index 038b99e7f29a..88fcd70e8e96 100644
--- a/libselinux/tests/test_avc_netlink_handover.c
+++ b/libselinux/tests/test_avc_netlink_handover.c
@@ -236,6 +236,8 @@ int main(void)
 	page_fd = open(name, O_RDWR | O_CREAT | O_EXCL | O_CLOEXEC, 0600);
 	assert(page_fd >= 0);
 	assert(ftruncate(page_fd, pagesize) == 0);
+	/* not the selinuxfs of the host, if it has one */
+	fini_selinuxmnt();
 	set_selinuxmnt(selinuxfs);
 
 	/* without an event there is no report and the cache survives */
diff --git a/libselinux/tests/test_avc_stale_locks.c b/libselinux/tests/test_avc_stale_locks.c
index 4b733ebc0eb1..ecdbbf84d304 100644
--- a/libselinux/tests/test_avc_stale_locks.c
+++ b/libselinux/tests/test_avc_stale_locks.c
@@ -205,6 +205,8 @@ int main(void)
 	assert(status_fd >= 0);
 	assert(ftruncate(status_fd, pagesize) == 0);
 	write_status();
+	/* not the selinuxfs of the host, if it has one */
+	fini_selinuxmnt();
 	set_selinuxmnt(mnt);
 	open_status();
 
diff --git a/libselinux/tests/test_check_access_unknown.c b/libselinux/tests/test_check_access_unknown.c
index 507a16fc7fb3..34cfb9b4ed74 100644
--- a/libselinux/tests/test_check_access_unknown.c
+++ b/libselinux/tests/test_check_access_unknown.c
@@ -548,6 +548,8 @@ int main(void)
 	assert(mkdtemp(root));
 	put("class/service/index", "2", 1);
 	put("class/service/perms/start", "1", 1);
+	/* not the selinuxfs of the host, if it has one */
+	fini_selinuxmnt();
 	set_selinuxmnt(root);
 	selinux_set_callback(SELINUX_CB_LOG,
 			     (union selinux_callback){ .func_log = quiet });
diff --git a/libselinux/tests/test_class_lookup_failure.c b/libselinux/tests/test_class_lookup_failure.c
index 5ee8d2baf9dc..6bb9377931b6 100644
--- a/libselinux/tests/test_class_lookup_failure.c
+++ b/libselinux/tests/test_class_lookup_failure.c
@@ -314,6 +314,8 @@ int main(void)
 	put("deny_unknown", "0");
 	put("reject_unknown", "0");
 	put_class("service", "2");
+	/* not the selinuxfs of the host, if it has one */
+	fini_selinuxmnt();
 	set_selinuxmnt(root);
 	selinux_set_callback(SELINUX_CB_LOG,
 			     (union selinux_callback){ .func_log = quiet });
-- 
2.56.1

