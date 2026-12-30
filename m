Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660242;
	b=SPGbtUroCWk5a3JYmmZH4RgvgrKziLnKb1memtDTwSGBqhSYiq6U/AWq2hVLtL1n7c5t
	 lEnDjvf503Ul+cwkBOVNfCWiagBwyF15cbtcsOwBrstKih29n9Z1w7ofJ4jnDq1ksgVZ0
	 V8fGg6yx74hp2wdQAbk7xGRJ8wFXI4mOndb88+xn91Sga3zl7loeHuRFm3KbGntxGaEsw
	 kMjvUCFzY1JLvzyGclgYX/QwDWiqv+HgpSVhg/6cI1Ts9n5VrNw0aNm76gBR8fzdnPaGG
	 At48fd9ARwc9W5b85qXgNfMZ+0h10W0vPkdJ6br6o0KGSmn6Oq32NeKvLd8uu1syL0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dPP7RMgO7XqABl/KuzLuNVK5bvbnEedd3AFIXCg/J2M=;
	b=ihbAt/p1F3k0DU/K+5MUWxEKLvIN5ah5NQiOmJ9y2KOqhk3EjcsJbFPC3myeAwwXHUnY
	 MrY0r3+TI2MY+17Wp5bky9fLa5RzK7KmVI9PhEXxwRtoHyF+u2kiJU5oQZqOlcLgJT5hj
	 /5RvU/RhFvQS8ayPElmQfBEYGFNSACXPj10qToBvc8f80Ffhg25Ma+MltbKvH1WeuwrZx
	 mM7Cao0mdNMgEGlYLOn4/xw0Yv2KztAvoJCL/FkTXgG1ZEpJhfV8t7cCEkjP30PgsYIF2
	 c1eQPF2H9CohIGPqh3gQYGkkr8ztWpaTkYlzvL5DGQbPsoeHpN6WzjDzR6kIdva1icQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lydkgYd/";
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18054606A684
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18054606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lydkgYd/
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-56073bddeb9so80174091cf.0
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660241; x=1799265041; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dPP7RMgO7XqABl/KuzLuNVK5bvbnEedd3AFIXCg/J2M=;
        b=lydkgYd/PqDROm3AzYJzBuAD67fX8C2ElEFzqJwUbcEgRrlOGRP8vDkras2m9LI2qc
         29W+vqlk8v+SKnli8YGhBvDJTB7SAKNSGDKwg/9UbSa+u8mZodTF9HrrGsHZn+1jbb51
         ZoR+2/bXMbPGIzpAw3X895GspDSV7D7oer2vQozJ2zq/7kGXCzhfoa10ai96YoJzsAVB
         S9gCQoohsHQE3BqUNZKZuiIfd44JdCxSE2bMs5mFcPrsqzuVZN1v5RYOhQJNVxQropUl
         bA0HKxEKE1D55n72jxqQzm8gVax9467AMY6dZOamu+ULhPgnuANs79zaRbDl2i2XwKu+
         RV7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660241; x=1799265041;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dPP7RMgO7XqABl/KuzLuNVK5bvbnEedd3AFIXCg/J2M=;
        b=iLoiP/4eq2PoNsplQkaKueY4h+Lctmlt6X/P5gYbjBiem8SK+m+3fTxjkclJezbss6
         ez406YeVLDRgR42SSQVdRpSU/nIGJ+yBB0TPXppd7oGh3E8Qjzu5uwXHceGHitlf42Dl
         Viwy8T/gwaNLHNmB4LP0HK7Obs/jNIa6lRMC4FowP18O5mrwSnLZX6/ZJJE8J7updS+w
         BPyo3r4CICKGbjrsIFy/Ul4rNp5KOy4PeApL7XJfZLQEZLTB2G4AA15fp/7obARBUnmW
         toZeZ/JH58Oe7DMw+tQ7lBu7mDSihIacZqes/oiQn+4CG0wapYIBsPtPk51QyllTGz1R
         vRKA==
X-Gm-Message-State: AB4q+uEU2FnKrkAVQIj1ugw4+qyMdC/uF6NSpYgOvq3JTCXL428wYJLE
	6YXnCpheLaCwOPqoJVtgwg7AAk6vYZilOrzDxsIlWEObElsuLfdKtS9jjbPt430U
X-Gm-Gg: AZFdTZfuYk2CVVkOmhGMWg/HhgnxfnWMcKz092D0qJUS0CbeUzSj9o5M8QNeNBZe10A
	vtYmAni/56KraE1Ejurm49zwmQ7GP32taNLXsv7r+wxL4kGSR8BQOsMEgT/nUMelpOCw6QkqsYl
	WULJkhUAm4nkjxjCLqSdJO+PvljACqwfmgymufZNAdYufRv4FzIzeXeYGyXqtoCGQUqDyfI/XrY
	JcNppKsoLRikB6yo8IzZoOAxZlYKHic/+v3Mf7ebO0+Iy5TDLQdfiaWki/eqtbqeSWCacYDmI/F
	4psqF5NAWHj5lO+OeEdws1H/aDkMPwoCZGzDP9lztdeb7ICzml0ltIrKV7AkXOsGpMTqIa2tSOa
	OdcRTlhqN3V6rk6TWWrkmxYKd9skbLZcv8R8k9u2lCt0lGf58clgH3EAgC/teqEyAzUYW4jlnW7
	Am1CAp+MRldOHDrGrYinhCdYTr94dlfLyReMb8j4XY0UTeuw34phpiyfPo1ErB2TdD4Cfjg2tsB
	eRS+1+5K6Ixz8+dqX0ATnXHKCiAwdwslVpj8qiXoH1Fyj6nDqRhB/WUYBGIRT46EBztCSpsVSmZ
	hhRjOQl6k+RiI4sdxAcxISlBXOD7tDe2kJ3gskL/G6ngvpjOSxLvuszx3P5Yv5uarJA8hvs9qld
	IBRiAxUr/0D0WyP+i+Gnsq+xNBgH6Ri0vfmDDxPTh3wbZffsWT53bdwPLErjF5DgQwePthpnIFn
	9dCCdjtH/M3AY9x18EjANic552uTftmhI07Vc5zGlM22pdMKraJpiwaMQ4XgcyfTReYWRR
X-Received: by 2002:a05:6214:509b:b0:924:96fc:b148 with SMTP id 6a1803df08f44-9249d048c6dmr475478506d6.29.1798660241107;
        Wed, 30 Dec 2026 11:50:41 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:40 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 33/37] libsemanage: do not point to a record that could not be read
Date: Wed, 30 Dec 2026 14:48:03 -0500
Message-ID: <20261230194807.4107545-34-stephen.smalley.work@gmail.com>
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

When a transaction begins after a failed commit and the previous store
or the previously installed files cannot be restored, the messages
tell the administrator what to do by hand, file by file, from the
lines of the record of the kept files.

They are also printed when the record itself could not be read or is
not valid: semanage_prev_read() has just rejected it, nothing was
looked at or restored, and the administrator is told to go by the
"kept", "higher" and "absent" lines of that same record, and to remove
the kept files afterwards.

Return early in that case, with a message of its own: the record
could not be read or is not valid, nothing has been restored, and the
directory of the kept files is to be kept as it is.  The message of
semanage_prev_read() before it says what is wrong with the record.
The instructions by hand are for a record that was read, when the
store or the files that it lists could not be put back.

The test looks at the messages for a record without its end, for one
that cannot be read, and for a record that is valid while the kept
files cannot be looked at.

Fixes: 14011a4536c0 ("libsemanage: describe how to restore the installed files by hand")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/semanage_store.c              | 13 ++++++++
 .../tests/regression/test_failed_install.c    | 33 +++++++++++++++++++
 2 files changed, 46 insertions(+)

diff --git a/libsemanage/src/semanage_store.c b/libsemanage/src/semanage_store.c
index 114ea70c53b4..90ceabcd7e37 100644
--- a/libsemanage/src/semanage_store.c
+++ b/libsemanage/src/semanage_store.c
@@ -3373,6 +3373,19 @@ int semanage_recover_final(semanage_handle_t *sh)
 	status = semanage_prev_read(sh, &prev);
 	if (status == 0)
 		return 0;
+	if (status < 0) {
+		/* Nothing was put back, and what is to be done by hand goes
+		 * by the lines of the record: that is not said for a record
+		 * that cannot be read or that is none. */
+		errsv = errno;
+		errno = 0;
+		ERR(sh,
+		    "The record of the files that were installed in %s before a failed commit, %s%s%s, could not be read or is not valid.  Nothing has been restored, and a transaction cannot begin.  Keep the directory %s%s and all of its files as they are: they are needed to restore the installed files.  Do not restore files from a record that is not valid.",
+		    top, top, SEMANAGE_FINAL_PREV, SEMANAGE_FINAL_PREV_RECORD,
+		    top, SEMANAGE_FINAL_PREV);
+		errno = errsv;
+		return -1;
+	}
 	if (status > 0) {
 		status = semanage_get_active_lock(sh);
 		if (status == 0) {
diff --git a/libsemanage/tests/regression/test_failed_install.c b/libsemanage/tests/regression/test_failed_install.c
index 2e307b038e4a..d8e0657bba44 100644
--- a/libsemanage/tests/regression/test_failed_install.c
+++ b/libsemanage/tests/regression/test_failed_install.c
@@ -740,6 +740,22 @@ static void rejected_commit(void)
 	assert(commit(sh) < 0);
 }
 
+/* What is told about a record that cannot be read or that is none: to keep
+ * what is there, and nothing that goes by the lines of that record. */
+static void check_no_record_told(const char *name)
+{
+	check(strstr(told, "could not be read or is not valid") &&
+		      strstr(told, "Nothing has been restored") &&
+		      strstr(told, "Keep the directory") &&
+		      strstr(told, SAVED " and all of its files"),
+	      "the messages do not say to keep the files of before: ", name);
+	check(!strstr(told, "by hand") && !strstr(told, "lists them") &&
+		      !strstr(told, "\"kept\"") &&
+		      !strstr(told, "\"absent\"") &&
+		      !strstr(told, "semodule -B"),
+	      "the messages say to go by a record that is none: ", name);
+}
+
 /* The files cannot all be put back after the commit has failed. */
 static void test_incomplete(enum failure how)
 {
@@ -831,13 +847,21 @@ static void test_incomplete(enum failure how)
 		assert(len > 4 && !strcmp(data + len - 4, "end\n"));
 		data[len - 4] = '\0';
 		write_file(RECORD, data);
+		told[0] = '\0';
+		listening = true;
 		check(!can_begin(),
 		      "a transaction begins: ", "the record has no end");
+		listening = false;
+		check_no_record_told("is not valid");
 		strcpy(data + len - 4, "end\n");
 		assert(unlink(RECORD) == 0);
 		assert(mkdir(RECORD, 0700) == 0);
+		told[0] = '\0';
+		listening = true;
 		check(!can_begin(),
 		      "a transaction begins: ", "the record cannot be read");
+		listening = false;
+		check_no_record_told("cannot be read");
 		assert(rmdir(RECORD) == 0);
 
 		/* Nor are files that cannot be looked at. */
@@ -845,8 +869,17 @@ static void test_incomplete(enum failure how)
 		free(data);
 		assert(rename(SAVED "/contexts", SAVED "/contexts.away") == 0);
 		write_file(SAVED "/contexts", "");
+		told[0] = '\0';
+		listening = true;
 		check(!can_begin(), "a transaction begins: ",
 		      "the files of before cannot be looked at");
+		listening = false;
+		/* this record is one to go by */
+		check(strstr(told, "by hand") &&
+			      strstr(told, RECORD " lists them") &&
+			      !strstr(told, "is not valid"),
+		      "the messages for files that cannot be put back: ",
+		      "do not say what to do by hand");
 		assert(unlink(SAVED "/contexts") == 0);
 		assert(rename(SAVED "/contexts.away", SAVED "/contexts") == 0);
 
-- 
2.56.1

