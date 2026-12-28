Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492048;
	b=mu9QCoECYRfULjwlXI4x9g4o9WZCkx5TJgDTvi3NTVwm+djXrAdGFvJoYFnB6eviOfp7
	 vWfTrsyANtAqt22RN8X+ml5uzK8cID04HZOr8LKxOHm0VAOmBqrSI7E1Ht/s3X6NJwv4Q
	 z1efRCH/cJ78N+CLPmILaD6NNXel2OA+7H33sVnstll6ZY3+hOLK4joVUXmiOv82vBu0o
	 aYY1ueXbo+zBp5C+RJXt6jqxXqnbBdRa42Uuhl0A/CzvKjXEYu468XiUUUguNHK62P2AA
	 Uvl5nta2C1PMhgn0HaM3sCr+LdY8HnoVq8TaGoOcCVPTk3zcAszT9JhyRBifRmm3tkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IC1XDeO0KxZQFCWgnQG8C9LKATTFq1iqsUHYgl2GXF4=;
	b=aHHP/M0jAhsnBBqn367pwdG/sNdSfJEnW8OMDeObTXiFiwqsVhnHu/7b4AnWCWS5aICs
	 QSxIDtItJe32HA0nClyHigo+pX2Q1/j5ltRaD8gDOhGsInu/iPA83XMB3cwqHVYJFJRMG
	 aqHWSVj2ngLCUBskfWP59zI/h2iMzwtPb5MP2l7KVj+BmPversFHrDOjA+mTdm2cTOJR0
	 ius1dhMCwOcPHyHDHPKz76nmZbZJIEJMp2zADvAv0tY3K6n/dV0wz0Yh3CO90RnWVuDjm
	 rZLsfAs1sqecDjkhVtF9JNrZUsFAmylT28pLpqpZzXohj1coOZIJPO6VqHhvIU4aGWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eDpORJWC;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23579606A684
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23579606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eDpORJWC
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-952e8420bdbso584553985a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492047; x=1799096847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IC1XDeO0KxZQFCWgnQG8C9LKATTFq1iqsUHYgl2GXF4=;
        b=eDpORJWC5DaRIJWhy4oT8b44NqKEzbz0Y/1OwAMjmwMomcCqk3TDHIuFi5pIBqrEy5
         kWA7UdlGavNEGJK6Mf7ne1mFGMvMMu8HhKOhxLzAIRF2H2wJ+ROYNB5rl/4jg/hLOrIK
         cRIv8ob/VkIfgdMl249/S9jYsidHfzeEvcKoPiQ1sJKW9/jbqT3c55wxHl0t+7uyVz/V
         8RkQTsMSlcw3NWAISev6ZBq8lDFPKnyXQa0FkQS6P3+q/VZlGuPDXC2ytaNiZtjIn1Q/
         ySN1kFzjzeXVqcQnGGLlnOPVxEQe9r8dUSZGzq26t4Z0QId+OY3LaPsQvMxTsCO1l/2+
         YpyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492047; x=1799096847;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IC1XDeO0KxZQFCWgnQG8C9LKATTFq1iqsUHYgl2GXF4=;
        b=USsmbmhJ4KZCej0PsRJHZ1ZnlAxHXSjFAI80n3Xe2Ke18O8xCsI5TZQkOhYyrF6dcG
         GQFeKm1owzC4/p2XlEtafWqDtLZCC/Yi08ofZnDqCITN4dyc3lafCqvxOKV62Je1Tm2z
         4PvSq5bet2RzwiV9jtCvOK9r9b2iJMilddMZZrECT2llz7+Y/p/WwX9y2vyRMdMff3+e
         nlm+eHLyuEd1SiVKv6iJ4Y/xBBlvQuTbBUK/8jZvgoxfW62CUWCjTW7u/9LlOBMYEYsA
         nsB+2XcT5uMhikK1GojgHyHPHuijn9dF4aB9RqcItRIcSL1zge9hBUTeiPg2WXUB9nKG
         vawA==
X-Gm-Message-State: AB4q+uEeY+yXfZNMlyKPDCe2icVgW0HcTPjlLqPAoRF4f96dCataXfLY
	Og68rIC07nMNvTWGqAvNsez+bmh/t/dhBpNWr91aCijMsHgPyknrtRlmuTf9TAw9
X-Gm-Gg: AZFdTZevV9N+O3WFki6VxfDjh5GXAxMzB2ATQWBZkmRKSck7cHPD7b9bTNNK47aYLSi
	Z6GB39V4tjWl3ahIpZfZgPcMmvLR0IZWfXPyIIOBpkxdHkj/XK223bnjTfJgfRxWSnxwqLDBYQn
	Iet10GL8z8GX59EIRKR2bzDz2sC661hgNxoEt7ddfgU/X9uH+ZyZYiUg9LBG+hQ874cLxnW+3qf
	Py/1bnZ6vWlKUaSFVEG+Dsl/h7SU2qxd2kQSs3eIy3AnAKu7LMIkFALjYcMU70dj4Eb3oLkfg+c
	MUGDFeuz5Jm89vaIzUVHA9iWEWIDMCBcgafDBZ0x5Ck+DgfDxxA/Hnoz8VUcfMCRx1SWRU1vC33
	bUjjaP30qfViT8sCQatJcKYqKx3CRblQVDZw92XSzPCtgDo+9AYxDkjDD5GE2NIClUMEtZ5nX7Q
	19wvMQmhUYNOzigiNfcz31nyTz48i1zA/denBb53abUanBf80Y6W0gMjNpW5Uz0/CJ6oz3Q0fNp
	Poak/JlKLlWfNyA37G/DYmV3NEwNJGoDHMsSaWPGXfj3PMgZLDnp41LZYYy8U71rQgI9apj0f8h
	Kr3NQy7ePeOnFyZJOFqj4bjYKSB3P54FtmvlVmZRDJSaaQiBBja3TEwXN/sKHbETPHHl6o22H4v
	nD5TMJ8tTTeCFNC19w5JN4vD4tktg+Bzham+zqwN8F8paJ5j9lIX1VbsHawEOPJYDmotPCIkFRj
	WLPRgRn8K7ZeTsEOuCc3d5ulb0PZnu3UIaOgdPQGoiPXl0LOZxr/q62r/RSl7nHdhvxFtfAg==
X-Received: by 2002:a05:620a:690e:b0:94e:4830:40b3 with SMTP id af79cd13be357-9562cf91760mr3929382085a.66.1798492047140;
        Mon, 28 Dec 2026 13:07:27 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:26 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 029/423] libsemanage: tests: test-stale-linked: leave no store behind in /tmp
Date: Mon, 28 Dec 2026 15:59:40 -0500
Message-ID: <20261228210648.3758819-29-stephen.smalley.work@gmail.com>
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

Each run of the test left a directory /tmp/semanage-stale-linked-XXXXXX
with a policy store behind.

The test makes a root for each of its four cases and removes it at the
end of the case.  libsemanage works out the paths of the store once in
a process, so the cases after the first one used the root of the first
case again, which libsemanage made anew, and nothing removed it after
the last case.  The cases with a read-only store root did not use the
semanage.conf that was written for them either.

Run each case in a process of its own.

Fixes: 31924a771553 ("libsemanage: do not restore seusers of removed modules from .linked files")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 .../tests/regression/test_stale_linked.c      | 20 +++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/libsemanage/tests/regression/test_stale_linked.c b/libsemanage/tests/regression/test_stale_linked.c
index 209374a2c7df..bd2b39cf4eec 100644
--- a/libsemanage/tests/regression/test_stale_linked.c
+++ b/libsemanage/tests/regression/test_stale_linked.c
@@ -8,6 +8,7 @@
 #include <stdlib.h>
 #include <string.h>
 #include <sys/stat.h>
+#include <sys/wait.h>
 #include <unistd.h>
 #include <semanage/semanage.h>
 
@@ -283,10 +284,25 @@ int main(void)
 {
 	unsigned int cases = 0;
 
-	/* With and without a read-only store root; remove or disable. */
+	/*
+	 * With and without a read-only store root; remove or disable.
+	 * libsemanage works out the paths of the store once in a process, so
+	 * each case, which has a root of its own, runs in its own process.
+	 */
 	for (int layered = 0; layered < 2; layered++) {
 		for (int disable = 0; disable < 2; disable++) {
-			run_case(layered, disable);
+			int status;
+			pid_t pid;
+
+			fflush(NULL);
+			pid = fork();
+			assert(pid >= 0);
+			if (pid == 0) {
+				run_case(layered, disable);
+				exit(0);
+			}
+			assert(waitpid(pid, &status, 0) == pid);
+			assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
 			cases++;
 		}
 	}
-- 
2.56.1

