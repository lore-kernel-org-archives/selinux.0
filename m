Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531649;
	b=UrgzVm5Ua4BnvzB9zsNrWdEm2kPTrZM6IdK8znqbh/l9cEdZuATRQElC2CfpssUq0NAf
	 M2gKXz29Q4jkUDxKK3nYGa6fNyXMQhxJIY7D1kOPVCnrLCAa84eZVjmHFwmJe5RYBZcxq
	 lZjmbNtDY/GafNJS4XFYMt8XVXPzdYl4UyKIaup8MYwJsb8krHUGRZdoA/TxrXbcnaq2C
	 BnRXPUlLajjYYXJhRN0Dno39wSXOtKDsRi9ggdjLworaMkO3wi0O8Owqoagr6mbpGJPBj
	 qFKF0Sb2gypfXuo3fS3fOZlery/V+DFVMjAcxB0y/N8AlyiUr4RzocxvsejecPM2F5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SYj4LfA+SBBypGhwmq0/Mm4/7n5u9LwiFq5pL2boYBg=;
	b=GTJMhOKuOcG7UtohcLR8cAl8UwnWAplRniIxOu/5rGKIxhUS4QBV7mGj3UAddjxgQqaX
	 qRyxYszKKc3S9gBdSYjmwodwr5EBJ6n+wts8/7FsCpOBJfSG3bd3ZtDoRwyGYVnRnDK1y
	 dRvUPiXDdLDg1TSOFlS9nhWOEqRSfmmuxKaJYFxifOiTggU48BQG/CuymUdwB8HGKcHS5
	 Gnj2Td57OuvP0BqsgjbC8dkCzRMnOpCdAIhfBprFH92T872pLpLvHWkp53pgcBtCnLL2s
	 n9IqF0UlENx3p5z7O8PEm/SAVPPb19kMB0120zIcUAjGyepaFUZ2/RD76Ut8490BzYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scZ7nWDB;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70957606A32F
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 18:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70957606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scZ7nWDB
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55fc7e8596fso12555081cf.0
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 10:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531648; x=1798136448; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SYj4LfA+SBBypGhwmq0/Mm4/7n5u9LwiFq5pL2boYBg=;
        b=scZ7nWDBNihP93aevAOlWRfn/DCc4FHUhrNW6fClrZJD10s6aP2Sp4wRDuBhfdg6rl
         6VxTQpbPppRJ0Sb2nEkfZ+d0aUpYivX3q00ek5CJTE+lfD8oaLFA8O2Bn+Z8GOH40uJU
         m1sNqld+yY6zQ5G9r5G8SlnCO4Zoi8XhH31Tu86OZmX9AS2pGawujYRFzLcKEk/H3b4P
         Mo9ITKXJ/1pSkGmIXPgu9SF57rKnrS+25pGGRGYAVreFTXsbUqzmwKKVGuVj2gMkJ4C3
         rarJRoCdkPb9mKpkdmXXSM338cwNtSeud7yLx4pAvTfzKWaCJB+uyuGELQ4/CDTYx561
         nC/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531648; x=1798136448;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SYj4LfA+SBBypGhwmq0/Mm4/7n5u9LwiFq5pL2boYBg=;
        b=dOwOGwoSZLr8S7QEaFvQ+xjrvvlQTj1R6FFpRPo+xEFeip5qcYeHBHYIYdFaazo9qM
         y7lGoji5iw8WnYua298PO+oABiRKSYAL22X2yy9GlcIDWYoW6lQmebhfnF4wSV6ooJuf
         lCB8PcKRc+Q960xlsiddimdwsfl24gF9jGAiSbHXLySoIywLQStmWc0hc2LD1y3j0Yee
         cy2Tk+6g9dR6NN4ZJeGgp+PW+p5Scfi1mstnKqZ3x4gp8dZ3+bJIKnWhlFUXgKvcclsj
         iB2ELZj8BZiOiTqOqrq7XDd8RfrNQKMiNdWm+v1Y1hVgwbPK6GZGCcWRPiRQdP0GovUK
         T2pA==
X-Gm-Message-State: AB4q+uGybZX4/me9kWI7MmeQKSMfnxpBx3fukymOvdCdGwn7xKwAvlDv
	ZArIy/CtYmTtYcaXrpaQcSv2YjZaVJVq6TXc0sL4UpEpLvi1zMrUBZLYfxJEEu5D
X-Gm-Gg: AZFdTZcQlxbcmehKjVrpiqpORJ1Tnb2lDT9zJrqEY6r4qNYQcL728fB5uZu/4dJJTxV
	/b21T3zk5VbL+vq/Y2CwQv9awX3DEWEXdHKVZq9LdUV6VGsMr67t32QYQ6Ny1px9FDOiNbclkiH
	9weeo1VN+wk0hedkazS1KBwnHqG5c9mzxcE3gRGuwD7heAV2QlKkqOtg0vMhZWULuNjF7ciyFzh
	10S6puYyYQa3567B7RG7Cfcny0Jj9NJM9EeKk/a/eMvDF02gfQ7JO0u7wepxMj3rRRzi4wOpMvy
	TZwnGjE1mH0HWktYCHAFOPuLpeWxtvF4jWWlgKh5i12OlfVAqd/troMTjix1OJOTB7goq9a/nAs
	OSonDONpXgCHR4F0OTfqAZHiC9O0K3LJ7emrNx33sX9ZG+migPrnB+CtcPu6+QyQY+/o+FbWOqD
	9wYbB2r/5QO18NEyp9bYijGHg8PprA9xgaN6+HJM0zCjUg55qDc2fP5a6bPbckbfYDGt3k2qLE7
	CnQkBdg+DmnOAyQDFoiKBu/jOJHhh8DdOrVHsYKHh/qObRxweY+NF8UOXbaJjhpzGLC3TFipiUi
	FC0vIDHhIj7RbXuPmxwoLIxmV2Nk6NbEFZJ2B0HMyo082I0iuXbXFogaJ0lNR3VcWsqGOYCpxcx
	ZThAT/4l+zH6QO37y36aqX/S5N1d28vo8gz+2Qsb96LiO/IUZGmqLLc/9NWEWv6w52/EusYycDG
	9eUZSCopzt30HV6IppUwGfT/LgD0HAwCLC3v45zj8VpegaL1pYdMbmlV7kn0F8n62j5/dowdrgc
	Bxew9j/sZkbWcf0Ow==
X-Received: by 2002:a05:622a:4d2:b0:536:e29:e774 with SMTP id d75a77b69052e-56050b52607mr44038471cf.77.1797531648361;
        Thu, 17 Dec 2026 10:20:48 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09d06bsm50920381cf.15.2026.12.17.10.20.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:20:48 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v7 02/13] libselinux: match the alternate rootpath at a component boundary
Date: Thu, 17 Dec 2026 13:20:19 -0500
Message-ID: <20261217182031.1937041-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217182031.1937041-1-stephen.smalley.work@gmail.com>
References: <20261217182031.1937041-1-stephen.smalley.work@gmail.com>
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

