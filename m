Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660225;
	b=hqW8PHrWGySb3/bhrbygdjrruwuKEw03mDwimF09sOvEI3jJOdNKP9ToLxCaFkR+3cr3
	 3KTf2sd6FnWlPkkpQZ7d3LGUPL0xtBcVrIRgJ10BvcWL2RmzHh0wvhUtiCVSrisRQYDgA
	 DfNhVdeYvrXCOEPDtAiJiYZue0b7+bIazdkkUVc12I0tqA2CrtjIBDvKJ4DKjxaKcdmxE
	 IBYNVOSfNhM1400E0uTnUrETQ0aAYY+bV2j0+fCb80N3eawRwp2zvFCsNJis4HegafyE+
	 nnfURWmkt/F21lkPJOSnipsiFPb6rBZmiSSoL08IejtHBHXmZjWPWaNnlGsOb9LPB4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rNZ90yt+uolsZ4MXBZboWEDvEfRGpROmJFcgSuPEji0=;
	b=fTmC0B5GLLMMS+kMiswfLm4ZAZjwiPCIXpX5N5gAfuqmJpkWnEMlSwoTSUVLuosQOUoh
	 DXkFN9Ndg0wdf8oqUf5eNfUKtkE5Ubyk2CeEd0NfNtRjGQuCF7NhJ1xR0weNedg+QOTP/
	 YgLelQzt0fiPPNwQlWAWEUfilIGtBIIn0riknrYLnuutp+JbP4ncnJt19rxKvSFfWNTk8
	 JFaXXzokzlcDFtEILzOPKGcCcYDye1pPSwbntsXSwG9dqN8A2ZFW7kd8WY4aUbZSZMncz
	 IHTQeyV5zhGfq0K2RKIQmHiyqALpKGc2eq6X3NYulFErcw2yCO2Fqibx3g1ENertRUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Awg5LvVJ;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB5B606A689
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FB5B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Awg5LvVJ
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94c9138f7edso943863885a.1
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660223; x=1799265023; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rNZ90yt+uolsZ4MXBZboWEDvEfRGpROmJFcgSuPEji0=;
        b=Awg5LvVJFhkg4r2ZjUkdGjRmoBMKSLLhATRWFmftk1kK2Os0UAKIavPxBoRzsV0JPG
         9HvUph2+eBfbbD+US43Pi6JEYDH6p4lIG3YBe4TuoZUcKWgbD1vEseH7k68w37ZbM/W+
         VIS2eD05+ODc8qAGV/DwV3XRRPjT7W3lyMriWQkUCCHCsq6vdLNPTrcU50bToQhKvJRN
         ZTES/yrRL3OGbplFBAEOvWJi0moErzH+RZCj+o6KjJdBIjWGZZ8jvfY0CY+UWqMXQBr5
         QfHFXQuTjMpvX+Uqx+D+9L5U0RKm+TZmhEcw4iw7Fqnj1M8WMeCaLLxzVq83+RhrlksS
         fdiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660223; x=1799265023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rNZ90yt+uolsZ4MXBZboWEDvEfRGpROmJFcgSuPEji0=;
        b=XDmJr0JPSWB+lyhCe5DNQaCyJr9UzwjSv4+nifInlKoF2czNYSa7xOrwOWIgUuvM8U
         En4qcD0+/E+55fwx0u68F4wL/nvCTSnSTrWSEJY1yspPc19IkPTZbFe5KalLjuOzzOPA
         xNcGikOmxreAR6KDYPdXPPzFXu0Pn6b+xOTiN9dLYdF07oE8tTduvC44P7Hh8toOmBRI
         OnEHdS4WtvFkkHUiVuWuPdvUPOwypa+f824UBmnb4HqmUq0w5JWlIgApA4/RlXlrxwkA
         CJ7NUsn1camR7nFZWz6c6bHCcPLpXElqEkT87xAmZTLiPT+ixMjuTk+0DInhaMT36FWf
         codg==
X-Gm-Message-State: AB4q+uHfkT3E7QC2xg3l0mYXnn6klopSsRU2M7P5NxfrSzzKolJjh+7U
	ufBOe0IemIz8ifs+bV7ezjfWKIGo9MK8qOWu4gsWWsdwzBWGKQQNkSCYGwzSPvFg
X-Gm-Gg: AZFdTZfBS3sWa6vpvlljHcSilSoeIBfpSODLmNPmhLMLg7XpasZ9WcrSaonysAtaEmo
	6LiPhpVjnSfzJumdJEyjMNRm3jyVl9ZSjeI3oiWtTsrXzJV5b+4YpQjTahi0tdOzlKUiI9Ya7B7
	zkNdy3aQJNNOJSdiDRxOqiCq+edNzl480LHlJVJK+T94/dhjJAX93v13ZljavaVlZfvqnKKqjRR
	SpcQwEB55oRAOHUo7XjxFAKJNcRX9fHIpSEam83NfIj20LpSP37Z6FAT5l7BCPKbIakWWrA8Br8
	QP3kJWhUH1VlhrFi1a3P9OqG9W0ZrofFeOrPrP8DrhWtoPNR6HTThXED6Q4DtPaiRWi1WMbQD0p
	na/Bce6LGbhRnTFdlVpMChcq0ZLJcnEkW3HAhH0zRTE0GDl1mkL8hiDg2LBoQouMSyghAWOksB7
	e7yQ04mMhOGHce9hB3g3L4LYb9+QyqeP/MEksmq37l0qn81mJ21KduA2y0OStfeEkNKQiFukY7X
	dunEY1o1daYWp0/QrYCXs8FxEYMmFIH5opboumhuEtMIJp09d2unvViRUA9YKaAGU6yvO08KqWT
	5+dKDC6XERcwnPvPMiYgNL5TZBI+evr6qy5bJQ/79K9jZ9Qn306f2PN5OOKvm/ZZT6nmjLkbR5c
	BU1zTLtslYqCGegTtL3bxENqC5ds2p5SNO7FkvwBQyiuHvdauYV8EqlSisZU1He+kQf5LopEjS6
	V0sx1zPa1Vpw24tYZH4YZ6P6CEYO8ESAc+4oZyI4Od8OxRZPJjxxbIZjZKGrmOPe277B+k
X-Received: by 2002:a05:620a:31a9:b0:949:bed0:b895 with SMTP id af79cd13be357-9562c4d973bmr5143638085a.72.1798660223539;
        Wed, 30 Dec 2026 11:50:23 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:23 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 04/37] python/semanage: keep the system's path equivalences out of a test
Date: Wed, 30 Dec 2026 14:47:34 -0500
Message-ID: <20261230194807.4107545-5-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
References: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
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

test-fcontext-export.py works on a policy store of its own, but since
commit fd1200537c0c ("semanage: read the path equivalences again under
the transaction lock") every transaction that it starts reads
file_contexts.subs of the running system.  On a host that has local
equivalences they are exported with the rules of the test, and the test
fails when it adds the exported lines again:

  ValueError: File spec /var/lib/extensions/* conflicts with
  equivalency rule '/var/lib/extensions/* /'; Try adding '/*' instead

Point selinux_file_context_subs_path() to a file in the directory of
the test, as test-fcontext-equal-space.py does.

Fixes: fd1200537c0c ("semanage: read the path equivalences again under the transaction lock")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/test-fcontext-export.py | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/python/semanage/test-fcontext-export.py b/python/semanage/test-fcontext-export.py
index be149557390b..e8d1518b364e 100755
--- a/python/semanage/test-fcontext-export.py
+++ b/python/semanage/test-fcontext-export.py
@@ -161,8 +161,12 @@ class FcontextExportTests(unittest.TestCase):
 
         # seobject defines is_mls_enabled only once it has connected, and
         # has the audit module only where python-audit is installed.
+        # A transaction reads the path equivalences again when it begins:
+        # give it a file of the test, not the one of the running system.
+        subs = os.path.join(self.root, "file_contexts.subs")
         replaced = [(seobject, "is_mls_enabled", semanage.semanage_mls_enabled(self.sh)),
-                    (seobject.sepolicy, "get_real_type_name", lambda name: name)]
+                    (seobject.sepolicy, "get_real_type_name", lambda name: name),
+                    (seobject.selinux, "selinux_file_context_subs_path", lambda: subs)]
         if not hasattr(seobject, "audit"):
             replaced.append((seobject, "audit", types.SimpleNamespace(
                 audit_encode_nv_string=lambda name, value, length: "%s=%s" % (name, value))))
-- 
2.56.1

