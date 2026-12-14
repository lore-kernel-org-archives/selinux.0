Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275969;
	b=DjAAzeAgtTnvlwhwbMXUoefu0O3macs1rJzk26xAZucxgDgCfFVibXlx8pcDINL4VfcF
	 zqwRBrNv1AAXnpiP5vPJsUZHvxJhW60DGWf03KJib+hhI6XHCReLFhb4FKu47RU1a1cqn
	 gL1n2oXqhgK7KbZhWPo1jAdOdWChwk7enYk0K3TvqF048zB36aAVnQHECneZoCvm4isQm
	 jMIb7hLV9fsvmC+bAUnTTVZzPmDefXlHk/BSNo3wSOZRy1AD4XsY3s0uPAN80QuUPfn0m
	 4Nadj01T+qjZwIab/3yFlYMgkBUOdZEUZmbWmA6I6TUY5ns+sTWynj/TZWg+GZnNZUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+pt8cvX7K4esTaAWHAMyVj8FbMf4gQt/pQf8ObDHgbw=;
	b=2XqEgob5HjwXiL4dlgXk6j0vP4Zr43KOx37LM0HXG3hhIcgiaSDpvPpWpwYj8jNYh4Dr
	 /3zZX8iX6cU9YFb5c1ZDPotlLTdGkqE3oPVoEzveo7f164qkY5paeNpTH5R1s+2eRK6gL
	 B5JcYnF7I3VpZreWhDoK8UYuARv+h1Cyw/iPqjL6VimEOsnCl+k8E7ci2WjLpDKUiYNp9
	 c32JUZutm5lyDk9sR3SoVedUyi4iaeDAcy2ErmLzh2fD2QWhLTFq+6gdUnPgb78jk/L4K
	 GoczTYx/81p9LrDPDnQIbQ7VuyHzavw8A3Xu37JhDE64cAMSIPT60GZ84ap7X3v/otQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xVKmrTgo;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 318AA606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:19:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 318AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xVKmrTgo
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-53644b28706so53332771cf.3
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:19:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275968; x=1797880768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+pt8cvX7K4esTaAWHAMyVj8FbMf4gQt/pQf8ObDHgbw=;
        b=xVKmrTgokT674IfUSUJ0VhR+Ly0B5nxtKD9EKxTl/jq/lzL1SXn4w6u3Uxc7GMhwhD
         r9HRYrP15XxJ1X/nxCR9JnchdxOlJKEEqKAYls+xFguPCipQLlXGkh3bTjLM/u5wx4qB
         ut2LFv+mvXz4JjTFN6bngU/doCxid1XFXuG7lHhX+Zrjvidr4LkTGgKrytFwvx2SlnEz
         tx3Ok6bLtu1fj2DkMDS1KE0RJJ7C0Th7TOTKS9/RFnUqBMuyyZqKRXzVf0BH449oZi5C
         vF5FjCEjr0nlR00gzwyaI563CLcCpYlLhfq8S16pi00vXoJqldZ3p+RjiTwuq5XkFgw2
         XFtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275968; x=1797880768;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+pt8cvX7K4esTaAWHAMyVj8FbMf4gQt/pQf8ObDHgbw=;
        b=pOv/d7UFYL2dRHBDYa2zh6MEa/McWxmrR9nZkKF/ln9T3zoiEEblQfXn78AUC27gi0
         TaCuPi13wtJOJrx4YRdv+xEDtaBz1objKhhmPMCzvM9Jc8LP1BIikv1X3QMi2a+nAC5K
         mOuV8Mz3NpEEGlquacMMn6FtMerr6kJk+iKCOwQM0F8tUywGp1btA9BjNE7k5Ltv68Qj
         lEqcl6MblgQAyD9qKE2d+6zzn5p1aC+KH5N2t5oSdUD280O2oGt/8cYNM1kJSXd1R8rP
         K9DOv6jh7asZiAGj2Vf2tzq5swq7VAd5BECZ0wHP0giZ3hmdFtaHqIfX18Se5XfpqeYJ
         PH6A==
X-Gm-Message-State: APuU4Z/0TRF6r4Vq6iq7hFFvwrGwVrKHnpxPyJSpV3owFz+8st8ErjCX
	h3+Uowz4p1uVOJNPkZQc7/ZGLHuWARvkex4FkxreJk8PSTp9UemKyoPgsm5942qg
X-Gm-Gg: AZFdTZfsdA8NnuasmLW8vFICwgXrnxFMgOn/MVlN/WkzKXYN4jdmZM+06vzjHN8OMDs
	IQKAJ37jFJdO+vu0jWwJqPTGDtbDVq1xHzJcxPU9qmnVcqnmhyYDIlx7aM6HdxWOQXqXHWloXUa
	Sl5bmfbA2skXTbqBO2+wky/CYqJC6cFlGuuSZCaciqjx9BGJmbs23MV/1nuLGjDwAlGj1n+0gIB
	b3c4pXvZ+qQPj87XIjumje1tdBmI9kgkYapr1eYZ4QwDbUECF12BtFZKmdSQ4CnlbWMozkZCTCS
	iXCr25+gqIg+Mte0/wjzBw5k/NYbc++JQFBflGhfSs7nlP9cU84D521qEiR9SwmLK3zxIKcBAUz
	k7Cl769imWnKNbj1YlOL+D7rbGG8A55dxSGV4yHkzX73n4uLuUZSUqmxmaatAJK3KmXY1fHV/a9
	ER+mmKkLgEKoGq2qo152uvLgziBlvGJo44ZJ+2Xm//3CVjgaubZdBIdSOf4+pE4/xlnG676rQOa
	e5sxFB14tPTRmbfwamAeW+l1nWtb/9aarA3FG9fiUal9ya/jGBVMsz57Hn80EvHjYhkk4QjYh0j
	Wk3nQtWe2n1NUl9/L428DLXaprz0Dz9d+JPXJfwYmcphPsnIXIVJNoNTJ391WvE7TbZGfdBPGlU
	d2cWNy5MboTLRsRqkFmOxrtGasGBMC5y543/bnIjfKHhBfL3NJlq/mRF04xsARsKUjN7ucccvd/
	BWtniQLGDNxgPXsINqkI7chAiHWkzLNu0lN5b0iS9EMvGshgdQlmRePAvZgj5MGR0r2xZd
X-Received: by 2002:a05:622a:4c05:b0:560:27de:3127 with SMTP id d75a77b69052e-5602fe01c81mr307251cf.48.1797275967961;
        Mon, 14 Dec 2026 11:19:27 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd8c50csm47539201cf.29.2026.12.14.11.19.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:19:27 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH] libselinux: do not advise re-creating the class mapping on policy load
Date: Mon, 14 Dec 2026 14:19:13 -0500
Message-ID: <20261214191913.217882-1-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Since commit 784b029c3ffe ("libselinux: update man pages for userspace
policy enforcers"), selinux_set_mapping(3), avc_has_perm(3) and
security_compute_av(3) tell applications to call selinux_set_mapping()
again from a SELINUX_CB_POLICYLOAD callback, in case the new policy
changes class or permission values. selinux_set_mapping() is not safe
to call while the mapping is in use: it drops the current mapping
before looking up the new values, and restores none if it fails, so
access checks in other threads during the call, and any check after a
failed call, pass the application's values to the kernel untranslated
and get a decision for an unrelated kernel class.

Policy updates do not change the values of existing classes and
permissions while the system is running; a policy that does so is only
deployed across a reboot. So the mapping does not need to be re-created
on policy load. Document that selinux_set_mapping() should be called
once during initialization, before other threads use the functions
that take class or permission values, and not from a policy load
callback; add a THREAD SAFETY section saying it is not thread-safe; and
qualify "no shared userspace state" in security_compute_av(3), which
does not hold while the mapping changes.

Reference: ANT-2026-35UAFHO2
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man3/avc_has_perm.3        |  5 +++--
 libselinux/man/man3/security_compute_av.3 | 10 +++++++---
 libselinux/man/man3/selinux_set_mapping.3 | 23 ++++++++++++++++++-----
 3 files changed, 28 insertions(+), 10 deletions(-)

diff --git a/libselinux/man/man3/avc_has_perm.3 b/libselinux/man/man3/avc_has_perm.3
index 9ea7c35da3af..f41e6b92e1b1 100644
--- a/libselinux/man/man3/avc_has_perm.3
+++ b/libselinux/man/man3/avc_has_perm.3
@@ -61,8 +61,9 @@ used by the application to the policy values,
 thereby allowing the application to pass its own
 fixed constants for the classes and permissions to
 these functions and internally mapping them on demand.
-However, this also requires setting up a callback as above
-to address policy reloads.
+The mapping should be established once, during initialization,
+before any other thread uses these functions; see
+.BR selinux_set_mapping(3).
 
 .BR avc_entry_ref_init ()
 initializes an
diff --git a/libselinux/man/man3/security_compute_av.3 b/libselinux/man/man3/security_compute_av.3
index 98e530959fdf..6b3f3006fe6f 100644
--- a/libselinux/man/man3/security_compute_av.3
+++ b/libselinux/man/man3/security_compute_av.3
@@ -80,8 +80,9 @@ used by the application to the policy values,
 thereby allowing the application to pass its own
 fixed constants for the classes and permissions to
 these functions and internally mapping them on demand.
-However, this also requires setting up a callback as above
-to address policy reloads.
+The mapping should be established once, during initialization,
+before any other thread uses these functions; see
+.BR selinux_set_mapping(3).
 
 .BR security_compute_av ()
 queries whether the policy permits the source context
@@ -198,7 +199,10 @@ in
 .BR selinux_set_callback (3).
 .
 The remaining security_compute_* ()
-functions are direct kernel queries with no shared userspace state.
+functions are direct kernel queries with no shared userspace state,
+other than the class and permission mapping, if
+.BR selinux_set_mapping (3)
+is used; that function must not run concurrently with them.
 .
 .SH "SEE ALSO"
 .BR string_to_security_class (3),
diff --git a/libselinux/man/man3/selinux_set_mapping.3 b/libselinux/man/man3/selinux_set_mapping.3
index bb48eb4317a8..ff814716beb1 100644
--- a/libselinux/man/man3/selinux_set_mapping.3
+++ b/libselinux/man/man3/selinux_set_mapping.3
@@ -19,12 +19,17 @@ struct security_class_mapping {
 .
 .SH "DESCRIPTION"
 .BR selinux_set_mapping ()
-establishes a mapping from a user-provided ordering of object classes and permissions to the numbers actually used by the loaded system policy. If using this function, applications should also set a
+establishes a mapping from a user-provided ordering of object classes and permissions to the numbers actually used by the loaded system policy.
+Applications should call this function once, during initialization,
+before any other thread uses libselinux functions that take class or
+permission values.
+Policy updates do not change the values of existing classes and
+permissions while the system is running, so the mapping does not need
+to be re-created upon a policy reload, and this function should not be
+called again, e.g. from a
 .B SELINUX_CB_POLICYLOAD
-callback via
-.BR selinux_set_callback(3)
-that calls this function again upon a policy reload to re-create the mapping
-in case the class or permission values change in the new policy.
+callback set via
+.BR selinux_set_callback(3).
 Generally it is preferred to instead use
 .BR selinux_check_access(3)
 instead of
@@ -92,6 +97,14 @@ and
 .B file
 class) will be identified by 1, 2, 4, and 8 respectively.  Classes and permissions not listed in the mapping cannot be used.
 .
+.SH "THREAD SAFETY"
+.BR selinux_set_mapping ()
+is not thread-safe.
+While it runs, and after it fails, libselinux functions that take class
+or permission values do not translate them, and pass the
+application's values to the kernel unchanged.
+It must not be called while other threads may use those functions.
+.
 .SH "AUTHOR"
 Originally Eamon Walsh.  Updated by Stephen Smalley <stephen.smalley.work@gmail.com>
 .
-- 
2.56.1

