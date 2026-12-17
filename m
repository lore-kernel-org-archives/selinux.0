Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535212;
	b=EghllKWXG9DKe0xL3mhCjvMbw38Exi6NaMHCUzJcEI2RRGE+MKx+3EpNQ6FWsatO8Ahu
	 gKmOAOVvlfhjSQPqDxEQpBduUfDX+uon/2cSu/XeIkK7aUq8oRyWS54bgdWjYwoNTopJX
	 Qz2iFu2DkZ1BzVNu3+gD/Ux+RGUMk49gk1hoDfU8L/FXTG6nipne9GwB5Z72zTyXBC3rB
	 vE4q2YOU6NWYTZHc/V6xOOc/1TzptlMOOKu9i7APKINZFIbk4RzXQfpXEPUiBl8mAh213
	 w8yIqnVQ4nChX/eTIY2vXisvA1g6ASLP0hd4bMCVOZO3IdGZOBk35vHxQ2hwJnSWPMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hEXa4DRZk/j5uIbj9uiNvQvV+ofsI+9A4FQS/L/wIFA=;
	b=2WTWBoNeDdUkY6Gu/Vcu9g+8R4XwINH0zCteKT98LrH+mffM+xh7Nbk2ioLYejIGHrgp
	 qmGurDjWPlpP4HieAcn/dukO5i/C2T26toZYazIb1/01lVxuVv2l3iO1yFRRrwQ8+jkZx
	 t2E1gj7wSVH1k0VGXGe/JV7uQzf7aOH42i6IwZGy2htCKspthxtQELCeSf4EgrraURlyb
	 n+BYgXquEgC7VsRTcCEXso1TDbAzuvNMI3ikojLDuhQsbgcPVs1W4pNsamfiabszd6DVs
	 Lm3qPxuX9Jwx02DwAnv2sFbMNx0Gve0IjvAGrqT7cS9jrZ4ki6V50fyPlMj9V2+zdmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bjjaxJnx;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CABE0606A338
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 19:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CABE0606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bjjaxJnx
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-923e8083cc7so8546846d6.0
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 11:20:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797535211; x=1798140011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hEXa4DRZk/j5uIbj9uiNvQvV+ofsI+9A4FQS/L/wIFA=;
        b=bjjaxJnxHWyP6kWYg4AUlZmCQjIDXmVi7ODvBhFXLCCVIn5yKIJ6U1bJawJUHUiQKA
         mHd+oXPZTg8iXumRqwROj1Fmz57kMVOzTv0lyPSAAaH1sImZNMLNiem7iz23GkPNYrRk
         K4UaEqzEnV1x2Y+aIyOeJM4E+RBIdqMrF4KuNrYPZinq8KY3T3udrWK+Fnba9waOwbug
         wPhsj0hNb5yW1Ckz5F4b76wErt3M1fVQzDXcBWCspn0vZ02+nskL7Qk41JJczHYSkqiC
         CC1fzYGCApKTgy4MPUs3Ukp8rMhb+woPZq9LQwuu8kZBdYfy0LK6j0+kWmAz2Difbub4
         n00Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535211; x=1798140011;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hEXa4DRZk/j5uIbj9uiNvQvV+ofsI+9A4FQS/L/wIFA=;
        b=zbMYj15ae/TCXuUUz1h9GClRKKY+uFnRzTpZCv95/EyLJsPZRaJCZpdk3PYZG7vDRC
         XILsN9d6ySH4TxlabyfTO7YaZQGyDxihNygZroYp+jAmyvlQwPkpUEL5OcGwUon0RUKM
         wbhtSEfxcYvYObT9iEYr7CU4zwxTwUD67ZLluzX48KQwZzVaZJoj5DcQmGO9Q2Q2CCUu
         u0Oi88C+twCV8m5v/9ljlt4a5XP/w3JKqd6hqiIf9lc0DGXP3C5XN1tKl7J8DR4Swbrx
         WMGkEqsmHNs4j1KmZhagyfU1myHBUNNcWrXeiTN4xubOHBi0trSjG+ViDUmzcuN5vWTO
         xQCA==
X-Gm-Message-State: AB4q+uHfk7yGSMd8QiZ84T0/WntbvI9wy8g3cI7MN3V074eapwbt3rvd
	to59kyTylsOH9C13jGpNnzwu8BKz7vT69d+5qo64GQ9zoUWJa+S9oWVwbUjANgWU
X-Gm-Gg: AZFdTZe6jTRwe77n0sXnspuZ6a+AQ3nEV2IuaoUAQFe90gsdnK2XGijQd2VRzOQIG+U
	xqT7FTMeQzYcq4SRHWBCzPNlUBB5xNQF7ShBJMxY+pPYW5Lgos9Gyi0l3or+Dn9qmXYCB+K9veV
	svnjrTMeTQY8OhLKvlbchXkqleCqD2+ii1RxqHxt39FMPvRkLC4aG+DFuLEca1Y2W6XcEeK41yc
	7JOkFMEXyvH2/Aom5X9AZFZCczfP07/UBnsB24HZqhV+U0qzJZiuFWWyCdPj/5k4QlOjhxMk+kK
	RKmDy400e3Ih1tPM5SPWo8xelTepK2AcqCGeujzo7003aGRDXg8npUXAUTctVGHY4Dkf4kyN91K
	ztzAk5GMKuNGCjHRV4RUjcyT3aV+5e1lX+tVYE4g5QgtRKBMfpakFHxotHGDTkzfX8CsEqo5VME
	uMFc3D3qQM4/UGprLZC3NdQxdRUnrmK42c2QvLdEUE2R9ONFz9dx5LvUyuEGmaRM6F0Z+J9ze4u
	DqmBMJr7BpQeOGV2+Uf1tfJGs1rKjjcC1B04Rju3JE+ecDB1Q8neyUscO2MjrxiQBbyPcWRLv6R
	luyCZPjHlre6Fh0kePo92C68Vwxg3IJp79L7Bv96/KdvKqyhbf8vbXh/qaop+wBP79qgmUtiqQw
	70hhS6nuekuw+L48++hDQ0oaHhu4TQ64LxW/OEDiYzcEZisC8264KIlkX/HbJ2sQc7/4eika3d1
	Pj+mPOgWVbh5mqa0oGiy8Y8iotGuGlzQ2QUO6pdIBINvWE4wrhWvBlNm2jzYkJpnt6zseG
X-Received: by 2002:a05:6214:d0e:b0:924:46ec:60c4 with SMTP id 6a1803df08f44-924535e1453mr53789406d6.25.1797535210580;
        Thu, 17 Dec 2026 11:20:10 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581e326sm51443726d6.29.2026.12.17.11.20.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:20:10 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v2] libselinux: do not advise re-creating the class mapping on policy load
Date: Thu, 17 Dec 2026 14:19:54 -0500
Message-ID: <20261217191954.1939776-1-stephen.smalley.work@gmail.com>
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
changes class or permission values. This is neither safe nor necessary.

selinux_set_mapping() replaces the mapping without any locking, so it must
not be called while other threads use libselinux, and it leaves no mapping
at all if it fails. Applications are expected to call it only during
startup. Policy updates do not change the values of existing classes and
permissions while the system is running; a policy that does so is only
deployed across a reboot. An application that should use classes or
permissions added by a new policy can be restarted.

Document this, and add a THREAD SAFETY section to selinux_set_mapping(3).
Also drop the statement from the other two man pages that the values may
change across a policy reload, and qualify "no shared userspace state" in
security_compute_av(3), as the functions share the mapping.

Reference: ANT-2026-35UAFHO2
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man3/avc_has_perm.3        | 12 +++++++-----
 libselinux/man/man3/security_compute_av.3 | 16 ++++++++++------
 libselinux/man/man3/selinux_set_mapping.3 | 19 +++++++++++++------
 3 files changed, 30 insertions(+), 17 deletions(-)

diff --git a/libselinux/man/man3/avc_has_perm.3 b/libselinux/man/man3/avc_has_perm.3
index 9ea7c35da3af..828c1b322032 100644
--- a/libselinux/man/man3/avc_has_perm.3
+++ b/libselinux/man/man3/avc_has_perm.3
@@ -48,11 +48,13 @@ classes or permissions as inputs, use
 and
 .BR string_to_av_perm(3)
 to map the class and permission names to their policy values.
-These values may change across a policy reload, so they should be
-re-acquired on every use or using a
+The values of existing classes and permissions do not change while the
+system is running.
+Names that were not found can be looked up again after a policy reload,
+e.g. from a
 .B SELINUX_CB_POLICYLOAD
 callback set via
-.BR selinux_set_callback(3).
+.BR selinux_set_callback (3).
 
 An alternative approach is to use
 .BR selinux_set_mapping(3)
@@ -61,8 +63,8 @@ used by the application to the policy values,
 thereby allowing the application to pass its own
 fixed constants for the classes and permissions to
 these functions and internally mapping them on demand.
-However, this also requires setting up a callback as above
-to address policy reloads.
+The mapping should be established only once, during startup; see
+.BR selinux_set_mapping (3).
 
 .BR avc_entry_ref_init ()
 initializes an
diff --git a/libselinux/man/man3/security_compute_av.3 b/libselinux/man/man3/security_compute_av.3
index 98e530959fdf..d777f1c28281 100644
--- a/libselinux/man/man3/security_compute_av.3
+++ b/libselinux/man/man3/security_compute_av.3
@@ -67,11 +67,13 @@ classes or permissions as inputs, use
 and
 .BR string_to_av_perm(3)
 to map the class and permission names to their policy values.
-These values may change across a policy reload, so they should be
-re-acquired on every use or using a
+The values of existing classes and permissions do not change while the
+system is running.
+Names that were not found can be looked up again after a policy reload,
+e.g. from a
 .B SELINUX_CB_POLICYLOAD
 callback set via
-.BR selinux_set_callback(3).
+.BR selinux_set_callback (3).
 
 An alternative approach is to use
 .BR selinux_set_mapping(3)
@@ -80,8 +82,8 @@ used by the application to the policy values,
 thereby allowing the application to pass its own
 fixed constants for the classes and permissions to
 these functions and internally mapping them on demand.
-However, this also requires setting up a callback as above
-to address policy reloads.
+The mapping should be established only once, during startup; see
+.BR selinux_set_mapping (3).
 
 .BR security_compute_av ()
 queries whether the policy permits the source context
@@ -198,7 +200,9 @@ in
 .BR selinux_set_callback (3).
 .
 The remaining security_compute_* ()
-functions are direct kernel queries with no shared userspace state.
+functions are direct kernel queries with no shared userspace state,
+other than the class and permission mapping; see
+.BR selinux_set_mapping (3).
 .
 .SH "SEE ALSO"
 .BR string_to_security_class (3),
diff --git a/libselinux/man/man3/selinux_set_mapping.3 b/libselinux/man/man3/selinux_set_mapping.3
index bb48eb4317a8..2a839c08c6b4 100644
--- a/libselinux/man/man3/selinux_set_mapping.3
+++ b/libselinux/man/man3/selinux_set_mapping.3
@@ -19,12 +19,12 @@ struct security_class_mapping {
 .
 .SH "DESCRIPTION"
 .BR selinux_set_mapping ()
-establishes a mapping from a user-provided ordering of object classes and permissions to the numbers actually used by the loaded system policy. If using this function, applications should also set a
-.B SELINUX_CB_POLICYLOAD
-callback via
-.BR selinux_set_callback(3)
-that calls this function again upon a policy reload to re-create the mapping
-in case the class or permission values change in the new policy.
+establishes a mapping from a user-provided ordering of object classes and permissions to the numbers actually used by the loaded system policy.
+Applications should call this function only once, during startup, before
+creating any threads that use libselinux.
+The mapping is not updated upon a policy reload.
+To refresh it, e.g. to use a class or permission that a new policy has
+added, restart the application.
 Generally it is preferred to instead use
 .BR selinux_check_access(3)
 instead of
@@ -92,6 +92,13 @@ and
 .B file
 class) will be identified by 1, 2, 4, and 8 respectively.  Classes and permissions not listed in the mapping cannot be used.
 .
+.SH "THREAD SAFETY"
+.BR selinux_set_mapping ()
+is not thread-safe.
+It must not be called while other threads may be using libselinux,
+including
+.BR selinux_check_access (3).
+.
 .SH "AUTHOR"
 Originally Eamon Walsh.  Updated by Stephen Smalley <stephen.smalley.work@gmail.com>
 .
-- 
2.56.1

