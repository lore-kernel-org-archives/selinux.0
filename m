Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742559;
	b=1N21gD9SYcN5crD6I6smGVanswN37jftvCmO/JlitnTetkkb8LHakdXpNvBNVaqhRBqZ
	 PcMqGGNRCoIhMIZHZO0xKVH38EhlSr4wsLPG+ssix9S70xCq8L1auslVwgRZS2fEk9QES
	 20dA7OuRDmLjvVaqUOAs0rGXQzwUAtby9oMtP0p8YtpXfHJ2W7/76dWsxgBhkLame7cId
	 WyTDoxbx3BTUymnEt9Ol7SicQ4VTTj0SHnOKiItf158tqEqyYo8yQfSAwC7pXCBlThpyl
	 ladmZsNNh6eG6gUEa11+lDg4MQ1n48aksCjofTSx2MYCDoq6hFsC/NLlkATFBTH6CXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/0JWrm4NsFxG3ww9llbeQE8YM7a1mkWyT4bU4ilTXKs=;
	b=DbMF7lmX1PJ4QAVMv66vGMw1pTD7ApQBB5KJPjayd3ZGOZl9te56fko6LXzzuf3CNHqV
	 iUXvpj3s0UGcnudSE376bQZBjZS7DYEpai5hIxbdWWiJsMg9E9ds5746VMxDlbXI1R/G5
	 hkqa3t9ehzuFAR7F/CpHEHeZ9cF8CrU+nIO8iphHtYgfXgVOE7LkXe+sQ38EbT+Ist9cX
	 2FUNiXdkhNXM2IkKSXReVkYnu8eeCyVvRpxIffTlZFWYJ/X9baS71+mUhT2X/NX/P5LFG
	 6zHilsYxhnWs88g7bdK4LxRq/soLxS38FwkhhAFW4emaX2CkM1rOXjLQLlKBUbIk/uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ye8nIHjU;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDFD4606A685
	for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 18:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDFD4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ye8nIHjU
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94c649bfeb0so926676585a.3
        for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 10:42:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798742558; x=1799347358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/0JWrm4NsFxG3ww9llbeQE8YM7a1mkWyT4bU4ilTXKs=;
        b=Ye8nIHjUU8aM4Hz/ehz5+Y2C4ECYG9hVbymxol9VA6eFufn53mJXph68+D8yz+r5Dp
         OZ3ToVhpqrZYUjpzEDMw+Z4T0etlsMNcFMinaqgXR0uG7474xYVWbjBJWxySFXmvwe4+
         IauVUup6s2fV+vP7ri3WN284z1GK+jhyC7lvUrjEdf6WxeJ5KvkcUlMflHXwjh/3iNCr
         8cPamOy+w6VsUqNKjBqUouoYc2SemGBZs+Ow9WW/+42RefL/wZtVYj49E76cUKZGO8gh
         tsKhVvFdALekHZpSUDjZX1aCc+qe9bU2UcWcapO3L72ZWslAOpjkVGv3rgSKF8tDNZGh
         enIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798742558; x=1799347358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/0JWrm4NsFxG3ww9llbeQE8YM7a1mkWyT4bU4ilTXKs=;
        b=DZz/yXaRlspWX1ofT6pUu40k5nyk0qroN5GF3lnUe99gK0/w20ApAMl1xy3QX0vIbc
         g5rFV7N2GV1Rr5U0iDdmGRJ3LnmOGs36VoL3BV7QlGiKl5595QPjyYPGvHrJXOlwSIhd
         d4MM/GeilxmiJObusmgj4x/jbSqUlSq9d2NpXktYefjtS1cq29/oemDJurFlTbfWMZc+
         rfjiHMmHUcPhRtqDSxXGrNm2pQrKK2tSL3JfLnN4KOLgitbxhI8zdpsl7IiE9zia547s
         aQ63CcJJRo/EibiTK9pZOEKojxDipaMvDVPZBQnefdTe2WnQwUdY0mqz26x8r7HynOUp
         McLw==
X-Gm-Message-State: AB4q+uF2MFINdZF/Y94nfLqJwtwzNNIRFLkxdB0H2cwiD9MDbgXwXyCp
	5PHhGZWw67NTMriQjlWtUNVwPXULzTLJ5TGfeRyMOlimF8B/no65DWM+VfnjHv5U
X-Gm-Gg: AZFdTZd/cprjBSX1374zGIZvs9+X6zL3zAR7rkrIQW4CXrEYGncHkKg0boPhrrBYkPC
	OfFHhdFwhm+kzcK1pSQh6OOckqRIsfIDOWDmtQuIo8CC9v3AqghemuWqfdfLzanoMhrcex7bHWD
	2y/yyQy89LX3Lr0Lnm5O6aFLYytWLdVympVqhYRrvbT1X8KdqPxNW4pAdCMa6pVXb5HtjSyJl4/
	VYH89oxYrJmkE+wXmiSBZIu1Hu7g4Mfrh0pA72bWAD0cMHUWeaLDkqYZGR2O3cj2l4d3xR0J4ra
	6QvisbDLfAB6+otSvkDYYEEJ34o9yi8wQiCWMT693/aQSjAwRXkjI+yIKmwyyc+MJzXltHroXnr
	ktxs3Dft0fj8I2YLMT+HKnhjGJqtLcz5bWHMqexc1Eh5VRPVl3YcL1OLKVnqJWU/1wVrCS0ZwIS
	v5JqbOnWbLQmdbiJ7f/nyXWfiltAk9XMTsTnhHMMWxnnAespe5nTNo2vaLFnN/cfRVRqKZz6/2g
	OAfb34tTiBZus8iWnB0M8odjY4yAgfF3jBqvU1Rhq/TsCUFOipvrz9BS4FAYHCUA//nTHOfNzgG
	RXD5arEaIn1UmjbQP6pMPpJeay8M/rbeP8Ki5yAjOorhpgWXEJsLmeLNMvQlPPIrZ+rkYIzOOQy
	RwpZMppzOvkqgrFkxD2IYwtoPnxgQNIV7x935THP6gJ8l18tihVX+lG7Ypfoy8xFvqokXziqWPG
	i87YpSz4YyEv3q775jQ7NHuSBmzpFmAHv5i+SZZJOMONkFMVgRUWjY1q5IjScSuR//nYxw
X-Received: by 2002:a05:620a:46ac:b0:964:8e23:9aaa with SMTP id af79cd13be357-9648e23a072mr2351332085a.18.1798742557910;
        Thu, 31 Dec 2026 10:42:37 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522d83sm2836238385a.18.2026.12.31.10.42.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:42:37 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 2/9] libselinux/tests: do not let clang take free() for the C library's
Date: Thu, 31 Dec 2026 13:42:15 -0500
Message-ID: <20261231184223.539356-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231184223.539356-1-stephen.smalley.work@gmail.com>
References: <20261231184223.539356-1-stephen.smalley.work@gmail.com>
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

test-selinuxmnt-heap wraps strdup() and free(), and its wrappers keep
track of the copy in a static variable of the test.  clang knows what
the C library's free() does, so at -O2 it takes that variable to be
unchanged across the call and reuses the value it compared before.  On
a host with selinuxfs mounted, where the constructor of the library has
stored a mount point before main() runs, the test then fails:

  test-selinuxmnt-heap: test_selinuxmnt_heap.c:65: void
  check_released(unsigned int): Assertion `selinux_mnt == NULL &&
  heap_copy == NULL' failed.

Seen with clang 23.1.5; the library is not at fault.  Compile the test
with -fno-builtin, which tells the compiler that these may be other
functions than the ones it knows.

Fixes: a68b4e52e113 ("libselinux: do not abort at exit with two copies of the library loaded")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/tests/Makefile | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index a8ca55e62ca7..34a1165014e2 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -347,10 +347,12 @@ test: test-setexecfilecon
 test-setexecfilecon: test_setexecfilecon.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(SETEXECFILECON_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
 
+# The wrappers of strdup() and free() change variables of the test, which
+# the compiler does not expect of the C library's functions: -fno-builtin.
 SELINUXMNT_WRAPS = strdup free
 test: test-selinuxmnt-heap
 test-selinuxmnt-heap: test_selinuxmnt_heap.c ../src/libselinux.a
-	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(SELINUXMNT_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
+	$(CC) $(CPPFLAGS) $(CFLAGS) -fno-builtin $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(SELINUXMNT_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
 
 test: test-config-mode
 test-config-mode: test_config_mode.c ../src/selinux_config.c ../src/libselinux.a
-- 
2.56.1

