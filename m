Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522145;
	b=uCbbB0fU4pwfPGgirucWBoK1UCpaYZXx+JEbzbl98NFH3Xo3bey+7kbTIc/69UxsJokD
	 kfYQJDvr6JJgj64iJagPDeqqmOEb1mddCZ7DvI7zo5ftjS67fBmsJ8il3iWzxgoCeBKVQ
	 v+ey3VIiYvR1Ow4qf/KfCxMn+HeQ2TEsQ10WT7pDj3bS6MCnqXCP7P6pxaC8kd8TrhU8k
	 Gb4vktPilJs+UuwRAGSa5yOYCEPRcZRZUp8iNYYq8iuGcJplqlYvk42QQzd+F2NRNmjrv
	 83c9L4fLWxBK/M/o7rgP+d7hoBIhOCF9YRZr3M6c53yGz142IfCHqzzETIp9hR+yYLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SYj4LfA+SBBypGhwmq0/Mm4/7n5u9LwiFq5pL2boYBg=;
	b=Qvf7p0cctEzmbY5+FBrOnx8l7u6TRFsgIbR/GkPcfGoRDgQB/hxnP6i4Kv7uOiJmFbsP
	 zPDimjmcTQBKyiMh2ex442Icdr/i8z9VOUnO60GIJwG+3X2in++WPnUHrcqMf5/SHnSjZ
	 Ll9YaXTLJgqgDcrCHrTyYghrBHvvf8dBeZWxeoo9xZHHoKZHafPgTYlRt5Dq94IM2IPTT
	 6lajf3xKkYoOr4b4d3SbKvB2Cdp6G4nRQ/t5NURH0eLxDQcdc/b08MoNPWS+Al+DpuFBK
	 eaH+wYD5EKZ2vbd+EAMAwcTBGt/SWwJqcZjj7noiojfnWte9zaNHFQc18Zi4WmVBCLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHagDoDA;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33726606A687
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 15:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33726606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHagDoDA
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94c95320a9fso106602385a.3
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 07:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522144; x=1798126944; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SYj4LfA+SBBypGhwmq0/Mm4/7n5u9LwiFq5pL2boYBg=;
        b=fHagDoDAwbq3pE2DqGooigNv4eU5onkEgaMEkIWdFaoUOkxKX9E+w6Igh1JOllMkY/
         NRnAkOfbYbsJ936ozurS62CBMbwzf5ABRDw4gxJ0FZWgDPYQOgl1DGQFb2GoxxvEMS3O
         94Lwk7xdMWRAvwPHV2658cIgyOqN3L5JzO8qt6nNbCMUxMx/J7StmN1X77Vk96H754G9
         Ko/Fe6sZ0jelUG7yWx6W2stvMIZWc74J5kYyBBjOJywuZqbOWh37CvSvfilwwVesnaEs
         GEU8ruO+OmIs35vpA4jesNOVAIxMgsba1ZWDNK0nQVpSMtazHkjDXxrdEZ/QtJr4PqZU
         ZPnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522144; x=1798126944;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SYj4LfA+SBBypGhwmq0/Mm4/7n5u9LwiFq5pL2boYBg=;
        b=E09qgqrAWG5GEqeeqGfa9SGQUKBmRdntPCysfB/jbkbSOvxPruyWS9h5WPiyEyFMgK
         dtvVbFK9QoWJyTZOrecFlPinefybYF2auG1RTRqMNWs4DQ/U4CXr+g9cqN3zyFdKKcNd
         PVg4MmKE3q8DQYgI/oETcsfEQq0GScRrJf05zmeo9/6T9G21EKCO6KYBQHt/nLrRAXCE
         VebtX6vCF+jD36Zl74iGDcgndl9fARasW+aFbcxQ0b8adEykkHEzhy0kG+I0TEz7tDP7
         qR9LmPVxl3T+mjkyk0Zypf9Ft7FLxOSY5iHDiljhIDPhPZV6elvSziPvcPc+zJ7BsRbL
         XoSQ==
X-Gm-Message-State: AB4q+uFcn1ucZFLN2NtgfMhe8ioWsGYnPyMXCDZk3/O/F81dh87SrjMG
	Jfmp1agHrTTaIMO5e6gpbi8fN2QtBFs4jDns7SvJ9Kry/CeU5ZIy3jiYcS17+Hpt
X-Gm-Gg: AZFdTZeYBiEMd7q+gtrZTxqfGNKxgO/7msElLgDV7jt1Cp5zZL/Zno27hNREtWDlB1Z
	aoCeUlGbptU0iTM8Q1dU/j9h551Ljkktm4xv6W1u7ox6hf/JOZWSRLANFruizbIV4neAG/UVfPR
	f0wIg3XlA1Pg17oym4lqfb4zU1i1lb8qyvx4AXoJb8DRnzKqWO6dH+r6hRJWJcltaK52zR89nkY
	u8qE6DkzuQIKGMzoavr5jLcHczV9zmy7gCwUZ4V0vFPYNxq93XmcyzmudclmrGDOfQSE3J3iSqT
	CWo+yQ94p5SHtrGYyKhZ/jeBlOd8ebkNSzWc3dyz6xNGxqBKD7QCA/pnKrQiWcgOD2jbnGU0zMn
	qQWy7EmhE/ZiZLhJQ/6vBLtEw2T4V6gaalsZtOeXqahgl8gSd/Zx/RfkQAJY6Kv215XKjRMVCsW
	ID14JhZrmwTQJMW78Rt7I2VbUJ9TU3XqwFHoYvSAS/WVEnCNhhIwlmGDdvU+ULSEg1svnCE1ylq
	62BMkrfXAfaAbWMfgl8J/GBo0+nXUdRsShLh17214CPqIn2nNBpmLeSo6h7eAoFG73FqN56MZfa
	LH/PLAPPa2d8TwbBM0cboy24FcquUpoG5GrB5W2A08/Jf5ErMH7SS8JV1ZuNH4aNIKNEUIh0rYS
	rdQSgElISdzmCLALcgXxzIbBmnPBtg+gr+ynxWFRBYMkqiF9IENInO19tzp7086Ynce06Rzw1cg
	tqG+71joXkfwaxhsDwejypGEQgdDcai6o+dnGWGk+pMrGwQSn4SNuceF0nwuuPHbfT+o87
X-Received: by 2002:a05:620a:1993:b0:93e:d1d0:67f with SMTP id af79cd13be357-94f12b9fc56mr370819585a.51.1797522144053;
        Thu, 17 Dec 2026 07:42:24 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243586fee6sm46795566d6.42.2026.12.17.07.42.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:42:23 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v6 02/12] libselinux: match the alternate rootpath at a component boundary
Date: Thu, 17 Dec 2026 10:41:57 -0500
Message-ID: <20261217154207.1621860-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217154207.1621860-1-stephen.smalley.work@gmail.com>
References: <20261217154207.1621860-1-stephen.smalley.work@gmail.com>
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

selinux_restorecon(3) compares the alternate rootpath with the start of
each pathname, but does not check that a component of the pathname ends
there. With the rootpath /srv/root, the sibling /srv/root-peer is
therefore not rejected as being outside of it. The rest of its name,
"-peer", is looked up in file_contexts instead, so "setfiles -r /srv/root
file_contexts /srv/root-peer" exits 0, and labels the directory if a
regular expression such as .* matches.

Require a slash or the end of the pathname after a rootpath that is not
empty. The next patch extends this to relative rootpaths in setfiles, and
adds a test that covers it.

Fixes: f2e77865e144 ("libselinux: Add setfiles support to selinux_restorecon(3)")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/selinux_restorecon.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/libselinux/src/selinux_restorecon.c b/libselinux/src/selinux_restorecon.c
index 4afcbe3bd02b..95b9f17e26b1 100644
--- a/libselinux/src/selinux_restorecon.c
+++ b/libselinux/src/selinux_restorecon.c
@@ -725,7 +725,10 @@ static int restorecon_sb(int fd, const char *pathname, const struct stat *sb,
 	}
 
 	if (rootpath) {
-		if (strncmp(rootpath, lookup_path, rootpathlen) != 0) {
+		/* The rootpath has to end where a pathname component ends. */
+		if (strncmp(rootpath, lookup_path, rootpathlen) != 0 ||
+		    (rootpathlen && lookup_path[rootpathlen] != '/' &&
+		     lookup_path[rootpathlen] != '\0')) {
 			selinux_log(SELINUX_ERROR,
 				    "%s is not located in alt_rootpath %s\n",
 				    lookup_path, rootpath);
-- 
2.56.1

