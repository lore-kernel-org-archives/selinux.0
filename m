Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539492;
	b=ECEe3yKwvVD+gltQZbu6bCqwXif2QUieIHeoxDLO/6mECnC2CB6dbiKcOtlSBBmlhw7D
	 ajnpu9wyNzyBI4HRoviF4fRx36mSge1YrU5XDjCHsL/suErSypTNqZ5vZp2yby8DTXJK5
	 Paj3ulAkL0nhtIl6hacuqOS1tgwHkQJoKiqit2n0ryB0PtjsPvbNr/ihcYOR0yfXbi8xE
	 Y1Gsv9OS63HGbUdAOncb9xd99v6/XsAkmaDYXnYAuVjq4zlYFETB98wJoKVSf5h5N4Ii6
	 BwOEtjf0i9Z4l+/mscBQUgMi0Um1y387DefL/e0sAKCYp9C5caxlTey+6knuETpIZhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hEXa4DRZk/j5uIbj9uiNvQvV+ofsI+9A4FQS/L/wIFA=;
	b=TKFPXnNz+SfRYkWvD38/nwAWRF5XG97JCKa4RKPGNw7ZZoQbgseuphqdnvWikL9C7z4Y
	 p5bFbEucFo86Q8qjerPcaFh//xUMll0NA6Bezw9dUkT0IwG6C/FtnJ31Oo1A7l5uKMkZ6
	 lbdiMwdLwY82Lsye6QWeLcYZ6TfS+dR7CtrMNHcMPH5iTbCnLkNt6HG2TaB2JCCxDpeQ+
	 oy0k9C0zWlwHeWzXn13/clbH9CAcKmp8xS4+TlOMiXgV13HtE9xSTOZxm4khVd38pxsOW
	 v2ijC3dSs8Cp7528ogQHx1vFBZ3M4brzaz0QXychQbzuybLUXArgavTA99D4JTZcMtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8zTcbtT;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47814606A31D
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 20:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47814606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8zTcbtT
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-560479d5bbfso12306281cf.2
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 12:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797539491; x=1798144291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hEXa4DRZk/j5uIbj9uiNvQvV+ofsI+9A4FQS/L/wIFA=;
        b=K8zTcbtT+JmxSb3VRvvPfZD4Q2t6h30rJDq2FodOoHZik3ia/TaiXNgphOapxJiktI
         hsQf/ESvz5XhjTg9NuYh0XqP0g45tv1l5lKykHOLceyEbN5WCuRU36RA8a8E1QdHEucg
         W5CA/vdMnhVvdLYbz2uLWE/wLl8GPI3XXHKd6LfX7KXlu3zpRDsu8hun6RqJxojZ0PLO
         mGQpQOrzykjfM2xAXxzbf+JwTbGiqU5OpooSUg3kDE4JQkLFrniC73MJeoWkcD9M3TQf
         kCHxxBBk4W/tN7zHDEB+rFrp9IY2u/htriikuHfVen0EApHq0BB+DQZiVTwBmGH1wojT
         4v+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797539491; x=1798144291;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hEXa4DRZk/j5uIbj9uiNvQvV+ofsI+9A4FQS/L/wIFA=;
        b=LLAvjGgnSA5OgvbZcpfTyxgXpwZBYiMUy4jXxjwwB/O4KzGpCkjRm+RifG36tzvEYH
         9RSbOJfLJLPizg4luNJncx2Ka3B7vJjZW5MW7MrUXR9eK0H/GezvQaIgG3p+luIoQ6kV
         WFLczVdEUSFDGY4d4L+5t8MuuFifECTIlk5Jerk1klzw0NHkpKd2tEyTOkMqStE3rX5X
         G6e7tjtR5ELzwUpLbyrwDd3DwzWHaOqyiXAk4nATi7f5dSQSN7u/jf3CLzzVzIPvuVi7
         0IA3PwvHgWSdoQ7dST3DJ17izp/Zg6W3u4xuBHzEYHnXev/mU5hzQSGQo6v+o5UZtaRQ
         i9bw==
X-Gm-Message-State: AB4q+uHS/P2+k/veqoHUgdMp3rx5oyIdfM8YjwIABLcqtNOawHK2sHdk
	Gn18xY8tlsfqHtpLMpeKkxnY9ENY2ukYCwxjropRRSn7CVTltmWTgjHyPfC8zpfy
X-Gm-Gg: AZFdTZf3Lc/7Ge9CYMTofjpDwoWLwRJexVyE7WfUHR0d8Eq1YKJh6Hp8FLN28mKzq4S
	Fv3uNctjMuNPf+g4zNRsLoEGyfQNrcCY2ZXhgh4cWvPXni4KvvWJNCxDturEYAWuG2ZT3ghB1lG
	P6eo9R1Ndk/DZ/54/mbgmK7t+ILuRdtqjCwJuUrlwoKkEpup4tMY4Ypw32/VyQnNQ0MEASFDIyg
	1uJj6mzE+QYR5ez0pUf++MMgAe2LuP8ykgVItsfWSnIdqazqrnI/tQtZ8UMDD8Qyds4QoYIHoZb
	Ra7MASnU49ejvClMlKBQGpN1r9snVNWRaBxKQ1XA/BabBPaZSwqXlEii1+frOxVSxowwqyFiV9G
	Z89ZPCFBi+s433WZTKCBKeuzhpSq9uryGEzv0rlUJa5QuU13f1RzzTA5XPLusB82bfryT/265LL
	BYVFiRCtecca5zqlhMXUiWIllWSIReAUbMeYP3hpd0ARpl+wnefM1LSOp4UQTa+C8imXmH+/0ej
	06qVA2iUuHYrdCj4cwelHD8cwlK24zDGEuWmuywTFbqEeempPwj6oh8o4+yU1o87MVw84lF7pky
	RpprfcjMTbOIYh4gHSrDGVF75jFtqPGhc8gVh6enB5xTkxmWfuV4HqF4MrXZWtbJ3b/8mB7vF2W
	oIgRGUKB+mz87cHtpVHQyf65hdFmUyUtsNg1i7TuT13h8t7t8e4kb8e8e06xHQ4plp9B1UkStDD
	/IUxE6RnVTr4cPwsLYl97gJ88VCBxxRgz+iMQ5G/Qxpko3qNT037FSQHUpjKvMCOQBloJC
X-Received: by 2002:a05:622a:453:b0:560:2391:3d93 with SMTP id d75a77b69052e-56050a27d8bmr52064731cf.37.1797539491095;
        Thu, 17 Dec 2026 12:31:31 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0ca49esm53671561cf.22.2026.12.17.12.31.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:31:30 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH] libselinux: do not advise re-creating the class mapping on policy load
Date: Thu, 17 Dec 2026 15:31:16 -0500
Message-ID: <20261217203116.1943423-1-stephen.smalley.work@gmail.com>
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

