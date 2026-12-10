Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933605;
	b=SpLsghS5vaWY7Wx4w55dmZiYykFXM5uNL0eQLg+zupJXdJ8y/oTPsreZDqb1Iuo9xgai
	 6xNWctxEha8t6TrX00PlTbipvNWMignI49PQKJYrP9iYQK9BeREJNbU2ghO1vWAcdEvxI
	 i4C9GjfjL/6YurYzO4cNxjH0hjq3WYbdntCuzOnBGwohW0Wijh/SdJC2MfJkvMYL4e38q
	 5Mz0G9TCALYMAX4bpuhwBUxdGGybHIAmrB8RmAKRY/evSKaX8VuJV6iwBA6QcHEeKYw21
	 pZQVG5jbAwzDOz08bXWW9e+m3DOG/SyxCwnjdbWrNPMr9+5zLdIPJmRvZTPzpVAi5Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fzDbMUMrbjyamgZlFwuSPTxd9FBB1IXS6FvxyZvOZNo=;
	b=RcjPsFhrZ+/eG8zRcabQMoyOopOTss79/XbpIcAhFieN9J6mbQxnKL1JAZw0ko4likDq
	 1/gc+X14h7ybUqpDg3hUDR1G+61yXmEnYMq+PbXLc7i03ioh7HvrrPZUoGufOT7x31mcw
	 KHilTIXlEiLJNSt+JyKAXzmmfTRMD6TgedQJxNHQvOA8aMEyWxHRY3kbb5faq0a0y5pNn
	 Am/o3mmnbKfSekDhPIjO2gnDCIqT7OuWhCnrKYJw6vy+04yDWlW/MktGzNco655T5/mvf
	 ukKm/VbpwN8DY2GuvOqbokFchZf6fpKkMlaT2MxUcT6t83TV7sUmwcnxShgp9NF9ZxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFBBCh8Y;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02604606A31A
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 20:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02604606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFBBCh8Y
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55ade1de0b4so1249491cf.3
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 12:13:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933604; x=1797538404; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fzDbMUMrbjyamgZlFwuSPTxd9FBB1IXS6FvxyZvOZNo=;
        b=YFBBCh8YxfoZt1NrZSWZ/wbC8O8go6Au/Xr0x2dc8MSuN25+O2Hor2A48lS5V9+03Y
         jHzT8FGmpWk5nRD/xpo0DJWpBRIfjjjWX8fzc8O6pKd4KZ6vr7ZoNHtXUoAZHgR7w3bx
         LlEk4pcTlUUgkrIj+L1tRVmm2A6Wk1Z31kOBqo2Bx1AHHde10vqeb5mJoxz0a57hbzdR
         G3Ipsa7QckRTpLWjNs/OJ6OHkJyq2eQwOOoPzEqY+rpYWiBQ33oB/hmUt/qJbtjXsnED
         6DW1Mkpipr3SX735NXpzZxwP5ZMhXXMUO8vBjJoRQtMTfHM8oUm8sa2bBeradyjyshqe
         unBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933604; x=1797538404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fzDbMUMrbjyamgZlFwuSPTxd9FBB1IXS6FvxyZvOZNo=;
        b=QmDPZVrdu9nfFsazf+eIKdk+pQWSg9XdDLKL9tDgl2OBg+9aka7I5e7+klObiJWGHu
         NNu+fCJR3PTw7/AwnUeiB9hQtRNd0A39UFRx22cbdH18p6F+DJfG3+mQ4qyHrMbmhL1B
         vDYLTzwPDFRiYJDFAbaWPT5GZ9SScLMRKrSyi4OdX6nTifmR9nI2VVLR65eFA1hkLdD6
         vRqtrUbeT/brJn2o4qpLZSVcwOZHRa9PDgAmXSK+i2aGn3gXcNR1wX2if+OEd5sJUq2l
         XZf/5nabZUUq1icXF0Dx4/p/IM+BXLvIMBKfdObl0IeaKl1IBhSzvvLiVVnAobScBL+N
         aWsw==
X-Gm-Message-State: APuU4Z8qwq67YrrVsyckSto7AD92MxdUVZ1UpCyJY69auLLvviwpITLU
	810HenkLq35ZkftQx3Zi/UPhF6mJmjjcGg0vMgQevSmrJ+7f+vIb0RrI8hTkGhTY
X-Gm-Gg: AZFdTZeMuYRAiphmGY3uSrTPA7j334/ywApW2d3qQgidHrOo1kSxMRJDUd5Fnt9ORwF
	qrlBP8g8hCwyMjVMf3DZjo7PhdtFgjR2rIx1DpEXPxZAFGwwtFfPdm8OccGgJAhxZOsx/lwvpe3
	gUveMOvZ4VMofdoFt635X4auZlNLwS6cT78Ftl4GVWDJXUHUxu1qfujeVAVwiv84rnX+AMmFdnW
	qgRgHJ62gGaGZtiV1OXIj4ExxIuJZK4fnqdH7hpOA0n+xp2L+FRKmjmU45BVR2gVGb+jtn8dW8Q
	sj/oLbPkVuUzH+MWfD1Ab+il0HlLLn0BSFwjoR5Q+dmP7vt4LHEYAqLjJpmVR8XTtJF539FJLF8
	/ICRo6KNgLsSfxS162JVhS4FwiK8/DeYc7Q3tTfj1Rpoyyd3H9XY/Awhlr+3Cfc5DDp4jPQVhhn
	PQO9L94SJ3bhAfYSTJgifpuo464UGLjgZYKn8NkcgcxaVYRESwFRVVE58sDljmxJAgBq2aCgWcK
	3amKD6JNGL770aGYUNwv6meSCbCs059nR9eQe15uzIrvKnQBhdRRDa0LxbZxtlPyk4djntQ6964
	CJXq2aOnqdZuycJGFwCrVzySFCctPEK8OFAe74be/euM+M999CtN0wt5WyqKH9FHUJJtESHQEZ7
	iRZc3CcY8VBly0KbnE4t7+fHgTbYUqX7rBxKEQOSGT8osE4wnLjUhkts0zdTmI/fKTj/4V1iMVW
	YWNXcLchSzh901LZJvwAYS2tJX1Gz5u5LSS5ye/nLC/L1uUw==
X-Received: by 2002:ac8:5e53:0:b0:55c:fa5a:b233 with SMTP id d75a77b69052e-55e991e7b60mr13800541cf.43.1796933603993;
        Thu, 10 Dec 2026 12:13:23 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a78f1b2sm1545971cf.23.2026.12.10.12.13.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:13:23 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 3/9] libsemanage: validate writable module metadata before extraction
Date: Thu, 10 Dec 2026 15:13:02 -0500
Message-ID: <20261210201308.28330-3-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210201308.28330-1-stephen.smalley.work@gmail.com>
References: <20261210201308.28330-1-stephen.smalley.work@gmail.com>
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

Use the same store shape check as listing before selecting an extraction
payload. Leave removal and the single-store path unchanged.

Reference: ANT-2026-87ASFN4F
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/direct_api.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/libsemanage/src/direct_api.c b/libsemanage/src/direct_api.c
index 1be50ec73f58..18ff7d0afa9c 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -2091,6 +2091,12 @@ static int semanage_direct_extract(semanage_handle_t *sh,
 		goto cleanup;
 	}
 
+	if (semanage_ro_root_count() > 0 &&
+	    orphan_cil_cache(sh, _modinfo) != 0) {
+		rc = -1;
+		goto cleanup;
+	}
+
 	if (extract_cil || strcmp(_modinfo->lang_ext, "cil") == 0) {
 		file_type = SEMANAGE_MODULE_PATH_CIL;
 	} else {
-- 
2.56.1

