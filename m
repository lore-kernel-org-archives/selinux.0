Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920796;
	b=HMebXR7kyca/odB3TFNuv9Lh0MglrboAXIBlbd3nmEIQy8Iw0O3FAST5adma9d1qxs/+
	 MyXRjD5+InSf7uTuWf9F2Qz62zsZN606i5ygq4AZ1JomqhzlZDbKEupp5rBRl9SJ9BiXt
	 I3VBv00ZJCdkJs4BUpQn3u+sqEP+4h2ZeI/BihpW4Vt30a3VBMIVBuvrTMIxoJQ+sxj2/
	 WTVlMLr1Ix1EIq1MONZYGn9W01XSCqlChFXSDXobIR0WrsweoPvRa/MT59rD7GUlo6O2C
	 Zl3zwkrfwk7VYRF+pZq0XHtu3+KJ/y9qnJfzaCtxB/14S5GkDoNok6RtD5grcpiFqsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W9K8d2xuSXZG5UPDctRf+0OVnWIkJgcpRUJOmNfj1Vs=;
	b=JGpwv+5icmjT6CiS/QDcwlfW8cvs37r+qgJkUuvDP8OuEwIoGTc351/eM8idRi32mS4f
	 FEwVzdwMSrc5A9WCNUI8OtCNw0reW9EtxzvDiZH0vOXXnChoUcN0VqiEavLhekipOJstg
	 c4RF6YXqPj0h2akscnuu422pq1LWMa92aR753c0WCQt8fXkubkpvAG4OXjXFKtZVi+VpF
	 tLoFn+9ldjOCZH9gbDgbn+JKiTwQMRQNYDniWvtrC+FeIWBwUuc6WMlZlWNpNxayT/Uzv
	 uI482W9hRi/KxDE27rfksrY2eiIButQLUViE8PqDbpdVZVdR/ddnFtGlx5n44RkVJUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5L2JZR8;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0ABB606A325
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0ABB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5L2JZR8
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-921e1922e92so107846d6.3
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920795; x=1797525595; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W9K8d2xuSXZG5UPDctRf+0OVnWIkJgcpRUJOmNfj1Vs=;
        b=c5L2JZR8PNTvg3/kKLye+RAT+Hf2IK/ieX7PeS7AzCk6IGT6XuO6/OVybZ6kcxje6P
         9Im/sIcOxoP3ZkH9MmH/zjXiCjU1Jbg6YxZ05sMzvGmp4zbDtG8NVquJe5gtIhqSpG8B
         g/q3FNDDU49RM6XN+zdTe3TkbrdM2ksM+DRNjzaMgUyOOCyPmgc6Roaygvb4Fnwobp4r
         AZIaxIecziK3IdOJQmb6YjLGzn0DbYcJNY9/8zK2FCiHMmEHiErQ8QXFySYI6yQS3LVo
         kSF2wBTkga82QuRAYtZqY1zZOTAJNxel++qjkLh4ylEEfvqz4RDDRQ0ZQp0OoOv3SgPK
         YAuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920795; x=1797525595;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W9K8d2xuSXZG5UPDctRf+0OVnWIkJgcpRUJOmNfj1Vs=;
        b=wAWZMWNBF8hOiw/9RdJp/tHxzEjJ00yqbbH6r4XZH1LrC7/VfXSCJZz3HuCOf44wYa
         3HkTJe4sratP+8RmXBHol05QZxISNLqZytUT+Af9YYEXQC0BEGNXXFuHlNsTsEm9OxYz
         I0sSJTq1sK9HzEkdh0TXDwBgGjKlDtPiox2eGQnl5w0gBMuvT0L2fFhb4voMJgf7XpwB
         HZz5gMphRQc7S9TrY0AH27ZF/oyOY9UWW8xlnfVcKi9VWkUakBC4uwq9b4k5+DixhUc7
         MyZS/cLbWN3FQTSkI0kcOO/4JdG0VDpL8O90ViaoOJE3G5AE/IZMfxSpMCIXbPT98teL
         ldMg==
X-Gm-Message-State: AB4q+uHVn62tc/j06cqTLrFd7Z2Emn8vUVvaTCo99r+bj+eZnJ3r1lgs
	tSyhBjXv/OqVaFHclBk5NVem6Y774dAj0NTRe/STipj7mWQ7hn1hDeKTRjke92V1
X-Gm-Gg: AZFdTZez5ZCYJXNX0u+J5eNv4g/s+Kj9oFK2GrKk+6ic3debsbtno0H3x2IHR+LRKEF
	mZWN12p8Nk2Pj4MaVYgAJC6eDEssvBsf+bbqGtwy6XY0iyjz+jKnHdKh5LcGS98YOcwbTxtSMnl
	+Z1iRTnQXui81Y9x8ggSjVE4MJ4LFz1AJgiMbisUdEY/5a7BTvTUmHPqbOAsHapT5N7SqpFK9t6
	fBu1Z6O1pdLe1Mk8HI9R2EBtz9hh1Lht9h9IBfExfuojMRphuNhklwpqeVTIFSqHLfF8zee9ujM
	Bep3VPhKV03zVa4ezFaHllVmCWv+PX5RGUxB0qv6t2m2kZRB3Tyd0AMk4DjKnic2l7Q+iGcqGJ1
	2XgHLTNHBq3uFl7AKXaqS6w4C9HPEvlmX7w3VJbgz+L7yOMPKHjJHF4wKL66g9PBluWUFBVvRhd
	ZfRBRiUzWkWZdRfxdin3Tt+uN89zVW1JaUZ4SqkPN9KdC4E5ngZAQxA4V3ogJNfZxmDwrt6Khnw
	LFGuSJBdMqFqwUi94fzgzKHSsEmFEWTyHspdG9ZCLN365cHo4LdgBVh5TuFu6fvoxHxbnWVgqXE
	TsbteIXS0xLXOyuf/m/HPuYsYsq593LgnwxXArva55ZAcA9Rsx1yNFPX+Mh3h5Iyw9DPqFZQAEB
	K4D1knChpMuFOzS48JsIaS5jb0F/32+PwCU8/RkakkOA1kSI07y405kw6X0qIRG8xsR3yHsu5ed
	O8E8g6KV4QsWenGr5RZg8eAkFip33XBjEHhXusxzFURWIM
X-Received: by 2002:a05:6214:202e:b0:91f:17ad:633b with SMTP id 6a1803df08f44-923c37196f5mr102337896d6.49.1796920789356;
        Thu, 10 Dec 2026 08:39:49 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:49 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 25/35] libsemanage: validate writable module metadata before extraction
Date: Thu, 10 Dec 2026 11:39:09 -0500
Message-ID: <20261210163920.26034-25-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
References: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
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
---
 libsemanage/src/direct_api.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/libsemanage/src/direct_api.c b/libsemanage/src/direct_api.c
index 6ca69e06fcc7..cbb27986c8a4 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -2103,6 +2103,12 @@ static int semanage_direct_extract(semanage_handle_t *sh,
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

