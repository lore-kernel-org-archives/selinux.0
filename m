Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437731;
	b=MWVf3nfFnExpQs9glayhc7WTJyvxcOMaaeXquciF0tcetJpTLoxm9tS85RdALt2Ae6HM
	 X0wSUarzql6GNyUNmjpIXY31+wLH4ZiXRNu/206MzYDVLM2HH12Wd+m9opERR27/pKQgX
	 SAIbWTW1zr59hveSTvowYHHqAxbBWb+QsJEQjN22yOkVogO0qOLNnJPzS8wQWDMcOBLBZ
	 N7jllnrNifEYvH84XF5JFvGs6uVqh/OWgiIp9GxN8BN2aGOR/cYiO/FNSJ//BS8Px5MTe
	 yBQuR5CBF9AnblLRf/rtcX3VmTZxPAVpeIhQt6kEVrrpV4OgTJJqOP2a9nmLx1/V1mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jXLOSkpp5fE6qfyBAjXrkbdRKNyNL7Dm8Uj8mogWkH4=;
	b=AjEvVGt0VOARhl7JqsMaeJgM5bl8eQsChL1UKQyUKJnFZVBN8Oik9Vr60IIUaHPAcvIR
	 Z17jLn5XHcJXuV6/IwAdnajPlArqzpEKjUa7LYhulh/eiell9tG5+ffm3d+TorBLL5Dju
	 7CuR0gUG2zF12YkEykhOVaXaHrwcrLwk0oea8qz5PVbaHa3Fxrg/teHZdwh1b4vkns9/a
	 oQSezY9jIOFlQzittkypMPchCWxZeY8RkoL2M9E8FjSy3DudGwidbabRoob0LeID7ijBL
	 WSAifS0S5wzkTFMsaXIPABhgIZ9rhmh/hwpGTdxoUWWVgWiv18AJ1XHnckJiU7PC9oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XXU2tx3L;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 818C0606A324
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 818C0606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XXU2tx3L
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-9213922de73so27227256d6.1
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437730; x=1798042530; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jXLOSkpp5fE6qfyBAjXrkbdRKNyNL7Dm8Uj8mogWkH4=;
        b=XXU2tx3L/+DIpOIiFV1OWuymp6HfhXucqREPz1asxdV+3xnsbOIFeFwylcj6R1OOjZ
         qN8I0QxUicMPsGETAahRI6gNr75pVTIt2HGvjeCbCMRYGyhbktL6Kc6YGqXjO1yQen6O
         nzQFbEMLEvweqhATUApfVitr5jlFEuKE5MGh3awuKxmfv1OLQJhX8wSExtHEpQfdulmZ
         gxiAzAQEIEBlGo6Br9GFxlQ58soPd/OjrxVOnF+fkjE2wiS3C0pjZQAoyubDWOXdMKtb
         mZxo4M1AoAdoR8ZFOreb0IzdRfsMxyx6IPpDRGEaSVUogzVJKQw4YQBAyIj4+qa2Gfdq
         f2nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437730; x=1798042530;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jXLOSkpp5fE6qfyBAjXrkbdRKNyNL7Dm8Uj8mogWkH4=;
        b=CCcVWD9tkNjFgfU8DqC70vMP32SXdd+D6w+LXYPLv85/x2WOccOhRaBlBB1MCbAbyc
         nUgmE11f8peditxFjWUSm5q9BGzzRhplqwY0dhB9hTnMQvg6oRUDqhPPBJ2rNFySYnks
         ev2PYTUGbCfDsUBXTIILTaFRrr7pJYUvjMSvrS5kqSBOe2ESeUDF33oZodP4zQwl1Ucr
         FFkogLQxybyKVQ2aAFGWsuEWQz2vFjOVpf3qpCphrGEeWx5HfabvIDX6hsCrnfsb84e1
         Db4xPzug8bb/P9zlNeqPx1RmZWs+huoBo6pbtLU7Jsx7RXaLl3700UwnRYsp9lB3oaoc
         YW0w==
X-Gm-Message-State: AB4q+uGCqavwOF0iMSx66CZ0EYOtwp+y8u3myj0kOpYSIErg6/KeFOa3
	qVVOW6y2mrDPNMdN9Nj7rOVZxk7HY5JSZ6VTG+rESsDLU3tMmz8+Fwldfb+p3cYI
X-Gm-Gg: AZFdTZc6zCixsd/8rZgvXopKj0MZB22wj58oOcVQReiREFayR+J1VN8hf9NuR+kGSuj
	ZeWDCb8SydsIaJXSIwbqQx8L5jcPsE3OXpcUYLeswz7Juf5jHaA0kgBWj5WFfCs1jw64xN1elz8
	ZtiguFXAAymyQ+29qsAitfX1vwolc4YIWkkM5RZE88BJRT8wejTNaUY143L04YAr7P3eqwu1Cu7
	FLLS0a+PJTRR17rzZdAWX2C7CLoCJ5zswYAr5fsNB7Woq5FGsz5h+WmJJNU157I+Zh9NJfc1cs2
	fx+ZXZLcGiYKBDE2V9JirfdZAa43dXZ7nO6ElWsPuCtR83vhctuVFB3b2N9gn2IG52ov1sdYAus
	UkuuUpL5uo8ViXJS54AQqZ1ZfvAck9qnpLxOhb4kFUdphR6mjkmual4ba7VuZHQ6Nm5BXwwC0oN
	lngWY76gfeOP6+nKuBqsQ1CJ/8ePXH16mpMeGXtUpagF3QfOLsbpU9KdcacAYlMESim8FhdoAOT
	TvDMHejfECIgQM9CXAoKmyEwcxA/bGvYdrq4BblEK5rmlVqEA9dMBrli+u8/0qR5E/4kjssTXAo
	RF6CCFgjZ86VHMeXG8kQuuP3RxdDNHM9EaLjVzJNtwl9CIjdWPe6kUy0+vSY8uzSyJLQsEkNlvJ
	ig9aXwW1mia7ytzbmAm6D0UFHWc1JfA/hBUrAV8Qp/5/AYOw995g+N5FKSwAOcsPTLcjXu1OjWo
	NiGzCEwcTsD5HMMpCyDVMpbW0v+ibG9FKGXcU9v+JiflemsAyQE2DvvyzN+NoastfDJQ8L
X-Received: by 2002:a05:6214:3985:b0:923:c60e:79a6 with SMTP id 6a1803df08f44-9243581ed94mr59300976d6.16.1797437730344;
        Wed, 16 Dec 2026 08:15:30 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358474acsm21417566d6.35.2026.12.16.08.15.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:30 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 04/34] libselinux: honor permissive mode when the passwd class is unknown
Date: Wed, 16 Dec 2026 11:14:39 -0500
Message-ID: <20261216161510.920406-4-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
References: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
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

selinux_check_passwd_access() and checkPasswdAccess() allow the access in
permissive mode when the policy denies it or the decision cannot be
computed. But if the policy does not define the passwd class and
deny_unknown is set, they return -1 before they look at the mode, so the
access is denied in permissive mode.

Go on to the check of the mode in this case as well, as
selinux_check_access() does since commit 0d8c770ad74e ("libselinux: Allow
unknown permissions in permissive mode").

Fixes: a88d24522fe7 ("libselinux: selinux_check_passwd_access_internal(): respect deny_unknown")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/checkAccess.c                 | 19 +++++++++----------
 libselinux/tests/Makefile                    |  2 +-
 libselinux/tests/test_check_access_unknown.c | 20 ++++++++++++++++++++
 3 files changed, 30 insertions(+), 11 deletions(-)

diff --git a/libselinux/src/checkAccess.c b/libselinux/src/checkAccess.c
index c598966ab3d9..b0e2579b10ed 100644
--- a/libselinux/src/checkAccess.c
+++ b/libselinux/src/checkAccess.c
@@ -92,17 +92,16 @@ static int selinux_check_passwd_access_internal(access_vector_t requested)
 
 		passwd_class = string_to_security_class("passwd");
 		if (passwd_class == 0) {
-			freecon(user_context);
 			if (security_deny_unknown() == 0)
-				return 0;
-			return -1;
-		}
-
-		retval = security_compute_av_raw(user_context, user_context,
-						 passwd_class, requested, &avd);
-
-		if ((retval == 0) && ((requested & avd.allowed) == requested)) {
-			status = 0;
+				status = 0;
+		} else {
+			retval = security_compute_av_raw(user_context,
+							 user_context,
+							 passwd_class,
+							 requested, &avd);
+			if (retval == 0 &&
+			    (requested & avd.allowed) == requested)
+				status = 0;
 		}
 		freecon(user_context);
 	}
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 29eb975ad63a..7b4e9fba2529 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -118,7 +118,7 @@ test-avc-stale-locks: test_avc_stale_locks.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=malloc,--wrap=pthread_mutex_init,--wrap=pthread_mutex_destroy,--wrap=pthread_mutex_lock $(PCRE_LDLIBS) -ldl -pthread
 
 test-check-access-unknown: test_check_access_unknown.c ../src/libselinux.a
-	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=is_selinux_enabled,--wrap=avc_netlink_open,--wrap=avc_netlink_check_nb $(PCRE_LDLIBS) -ldl -pthread
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=is_selinux_enabled,--wrap=getprevcon_raw,--wrap=avc_netlink_open,--wrap=avc_netlink_check_nb $(PCRE_LDLIBS) -ldl -pthread
 
 test-descendant-oom: test_descendant_oom.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=malloc,--wrap=calloc,--wrap=free,--wrap=getxattr $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_check_access_unknown.c b/libselinux/tests/test_check_access_unknown.c
index 891865b48646..21881a0416b2 100644
--- a/libselinux/tests/test_check_access_unknown.c
+++ b/libselinux/tests/test_check_access_unknown.c
@@ -17,6 +17,7 @@
 #define TCON "system_u:object_r:etc_t:s0"
 
 int __wrap_is_selinux_enabled(void);
+int __wrap_getprevcon_raw(char **con);
 int __wrap_avc_netlink_open(int blocking);
 int __wrap_avc_netlink_check_nb(void);
 
@@ -28,6 +29,12 @@ int __wrap_is_selinux_enabled(void)
 	return 1;
 }
 
+int __wrap_getprevcon_raw(char **con)
+{
+	*con = strdup(SCON);
+	return *con ? 0 : -1;
+}
+
 /* A netlink socket on which every notification is lost. */
 int __wrap_avc_netlink_open(int blocking)
 {
@@ -173,6 +180,18 @@ static void lost_notification(void)
 	expect_unknown(0);
 }
 
+/* The policy has no passwd class. */
+static void passwd_access(void)
+{
+	set_mode(1);
+	assert(selinux_check_passwd_access(1) == -1);
+	set_mode(0);
+	assert(selinux_check_passwd_access(1) == 0);
+	set_mode(1);
+	set_deny_unknown(0);
+	assert(selinux_check_passwd_access(1) == 0);
+}
+
 static int rm(const char *path, const struct stat *sb, int flag,
 	      struct FTW *ftw)
 {
@@ -214,6 +233,7 @@ int main(void)
 	run(fixed_permissive);
 	run(open_again);
 	run(lost_notification);
+	run(passwd_access);
 
 	assert(nftw(root, rm, 8, FTW_DEPTH | FTW_PHYS) == 0);
 	printf("unknown classes and permissions: %u cases passed\n", cases);
-- 
2.56.1

