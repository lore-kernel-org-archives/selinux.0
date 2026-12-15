Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365395;
	b=dRKPmUFsAzbD3CFvCbWF+OnnxnO6hEWzq8q7vXkK+2RDUABGTWM6mKeHFUED3s23sVQN
	 FTVI/ZXV02OGz6B7El383QhrJ1bprePn67W1cWAFGY7lPu0M7nF/Kf2A1TJP/Ijuw+bra
	 RbG0yGrp7t/8cnBK+0TXd2qbfKHJLG+jrVpyYJN2Lo+dW+OiE8rSyTLV68vSWUponwon8
	 CyCxBWanpwVZ9eYULum3yDm6iDFdIq3U6fVyx8kwrbMR5kDtjqqC7c4zGsQ+lzc9vBNUp
	 AxXPiKD2Jc6sjkykfkQwC1MUO+nm1/gMbEVEuwy++O6ZR+Sg1IM9ItQhwr29XWE7+FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pM4XCjOMVYdFA1mXIgESM43+dq83PJohv059eXsdnbg=;
	b=DdDcNX26+13U+8RGUiqM9ZB9ayXzGPonZ1G1Y0lijHe0sb0f59HssLo1/w4qqSa0BzhX
	 RLzjb8sqtm7uD2FsDssvDoNGzVRjoeVAWJzwATOT9oAChKjO1V1spJk0d/Hi1NaFC9yr5
	 FHCThh2NhN6qavtMxWZfV//K265Qp9BYmSVCDf8bbc0wVqbMBkEadI9+9MWrSn/3NRGLu
	 JRCOp5RrPi3hBIDY5dhi4kTCDkQFbEMKvwiSaGJ0P5hJtSalSfliiusc/St2pguFY3FcE
	 Ur2YwYq6XyikGkZtY6YWBONFEzmdUqDRxUHef8uSlS0VLag2olOE5uvMD9Vs01kc5YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HQwIlMkL;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B3F0606A31D
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B3F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HQwIlMkL
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94c649bfee7so97685785a.0
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:09:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365394; x=1797970194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pM4XCjOMVYdFA1mXIgESM43+dq83PJohv059eXsdnbg=;
        b=HQwIlMkLXJlFWc5kSi9xE5Kyh1iMabl6ppn0wg4FTnYCZb9yQurFcOvKVrmMoJ139U
         1UjeJJQcZL3/ZWZSHK7WltKSKthYUQuBVEDiiiX8ONWAfv3vp5DpwXHbY5+hTWuLj8hp
         9e9FhiGdSfnfFhF+fdnlIpL6IpF6y4UQ0d7Ht4LMHRHxPzN2mkt0g/L7/LA8XbJ7x7oN
         Vvxcteo+0CsK02amp/CNgVybPXHdwFtpGBMkb+aO/eiuhJWREtH4Njk812v0PDrk5aMQ
         DFjvBwI12RfaLb8fFrUlG3NQqT5EjmqR+OK4+SyOSra7agkpU4E+cs0h20Ey77pFKHeL
         4A3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365394; x=1797970194;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pM4XCjOMVYdFA1mXIgESM43+dq83PJohv059eXsdnbg=;
        b=TEkWEUzEo/Zp6AW50Oy+vQQjw20aSNHHAyNfuZL85ImVykP1BWCIj0Y0GXNB5cgHS+
         SGAbpPnHjSgqczHcspmT7vgMNT2N4F9ukSOsJBAy79akJUYJzki3h4rBLhJVp1WuLcx5
         LC+Gy2grW+8yNiFwXoWfa5GRsRvyc5E2xMxrK6htTQcuEuj9yiNNUg3i3WGHCInHz30b
         /5SC34HUkhGefjG15oRuwFH4OyUORQ+EvyXWcJB+uAJycM4lruxEfU7eGspnzTUk5Gss
         eoJqFAn5vpbTYWBP397FpiZKM6kuwIh9sc4Zej+MyeTgbKCRnb1q6zuOl4zop2gbVtdm
         p3mA==
X-Gm-Message-State: AB4q+uEQcf5C+eyKAih7clMfhK1qaJvT50vsVlBLcnPXo4piiI2yNlEl
	BTqQ0MGv/9jtdPmi2cMZeAfDaiNI3jPsH5q+XOf+4UF4SxGizJrroDP4lGIjpkfI
X-Gm-Gg: AZFdTZemIEP3jMALSmA1HFheQxiGwFBdU6Qol6Yshl3fNR/C08IN0J340b49A3dTPmo
	ZS8rM4/Zgr1mK0ETMbo860yXtLB+CKb3CH0rrzrTZANXHZzrQCou3WNaWsMJrFJfDAezOam05EO
	g4vRzE7LvZWrNzJZ57OS0k/IVKyAtrEtCUbTLPZ760g73rEb11U5bwGZq14sYb5zKMqUrTrP8sZ
	+sGJSAn05giDmGLIr9QlOps/0VwxwwxBaBvZaAk/TRsqJegc3bRD+ZclV/4N+6KwuPeSV6GxW0l
	TV/GF3fqvfHyOPuESkRyHXHRkCjdn3kquRvQsI76pqhxBY20hB5lJ2p1G8NH/EXG67Pwb22oMx4
	4dTeT4/L8ggpbMvQ9fhCmHqGtnJuEGS5tefCefMgVJj98f6qKk1uzf+RqpS8fVTyRnFZ80MtdFW
	mege7Cg1CprUFojjVvSoJPD/5RM05SGM4T6xbC3EtFWheD09We/WdvjwPCQ+94TFDi+5oRt96g4
	9L7MqTUxq8WgNhOssQkxajqTYgPPRKnuMc90Dtok3chVhzbnVJqc23/dHLW8jnp+5Ob9hxJbSuF
	VHkWbtLgERNwDmWv68dVRyawB36DCNV4QN1f5fN6fyQL4/e8DT/IPEsjrrwZYJNMTJPhM9hMItL
	7yqF8MKG7pP5TONiJ6DuhFbCSUBoPPTDf1MoB3coItQsWoAU3ejgFBNo2c3u99h0q19+HZFP3HT
	lj+JVC/QYvK4/10/Tk9lTKhimmhaXYFe6j6OkAmbrIiekf9VruMAd8ZNp9GBv6wHNNGs9+
X-Received: by 2002:a05:620a:6c09:b0:94b:735:c04d with SMTP id af79cd13be357-94d46d7dd3amr55038885a.56.1797365394026;
        Tue, 15 Dec 2026 12:09:54 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.09.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:09:53 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 01/42] libselinux: tests: pass CPPFLAGS only once to test-load-policy-version
Date: Tue, 15 Dec 2026 15:08:56 -0500
Message-ID: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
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

The rule already had $(CPPFLAGS) when it was added to every test build.

Fixes: 2ada796dfeab ("libselinux: tests: pass CPPFLAGS to every test build")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/tests/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 73651118bc84..96fbae27c416 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -86,7 +86,7 @@ test-digest-inputs: test_digest_inputs.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=realloc,--wrap=strdup $(PCRE_LDLIBS) -pthread
 
 test-load-policy-version: test_load_policy_version.c ../src/libselinux.a ../../libsepol/src/libsepol.a
-	$(CC) $(CPPFLAGS) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=security_policyvers,--wrap=write,--wrap=sepol_policydb_to_image,--wrap=selinux_policy_roots,--wrap=selinux_binary_policy_path $(PCRE_LDLIBS) -ldl -pthread
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=security_policyvers,--wrap=write,--wrap=sepol_policydb_to_image,--wrap=selinux_policy_roots,--wrap=selinux_binary_policy_path $(PCRE_LDLIBS) -ldl -pthread
 
 test-auxiliary-duplicates: test_auxiliary_duplicates.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
-- 
2.56.1

