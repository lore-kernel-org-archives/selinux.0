Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435112;
	b=y7l3UB8i073yhUjeRQ+kqvQUcosFUmiKstZWg5JDTtPb+Rp6np7Pu499HBF/78XgpZws
	 UOMIayL8gKzgvx1B9xYCRnCXWa1JsopHwIFdkWsVgaVPnnNyJnVX81EWaX+7njM/w8Be+
	 KtHkSe1zXgk4Qks9RynwrhMZMzPq/lOE+agYjFpCEFOx7qOH6HRVrJUHoRa3M4gaCyj++
	 Iu+CoavPX3d1E9hAEFgGNzaF4Uo5Vn39sMjfKhh4IVRDGnFcd4U6CmlwZQe+Apv2+o+BB
	 3Ba2BLugKLL0Aeejpmn3NoNJ3qnrMNL98zs688KPRiTpgrOMcO5VxgmQ2oNAP2ytCdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NYs2C+4XiEPKiBdRCNMpjJUCC8FpznFc1mctU2PmK0s=;
	b=P0vn5sygGmmje8Or05tkiyYXONwTKLdpg1lem0d0a9E0e+8aIJ4B6XYVEHSWbpG5Jup/
	 ydTHhIgnfaqZbsg4V+6tysY9ZGoV+8TNDqT5Wb+weRG/dx0ZCe2tw90Mpxzx3sPtwEwSI
	 y/QOd6ARmV3w8Es87sXHea/3BLrL7CT4TG2QceHUuTAXCBJ46TAe7sgRUV9xEyaMbwlF3
	 iqj98uuErVZN2lDHKmen5EjkuxKhj/TbzOWuvMISIk0jJ1y3+8bInmGkAV4YJVLxWU2h0
	 878+egOeH2j4jYnkd00zk8Cg/SExRTtfJ1PP0Gh24wEYEi347C1/i69VWh/dWw3teMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gChfBm6L;
	arc=none smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDBFA606A320
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 15:31:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDBFA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gChfBm6L
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-9851592ada1so519156241.0
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 07:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435111; x=1798039911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NYs2C+4XiEPKiBdRCNMpjJUCC8FpznFc1mctU2PmK0s=;
        b=gChfBm6LWahHLfhm2q0PhC0ClZ/Gr62ERs9iU3Dom1mRavcSty5Yxr2fb7Be8cjkQQ
         TrIn31UIhBCGBTTBJGI43M4j9Flvwv8L27coW0ZsetDiUwQAviLQx8Kqh6hZ5TMENLI3
         tUTb5OUraiBwGOMXys7Kak+X5UiMfCvxRwUxdmQoOUWDo4UKdBGb0oH0W3USpastX1+x
         aZTfo+aRnHfVX1OWHosmVCCnTyIFSuusq3AqaOG/JUvRV4Yhos1C6cAz2JYPCTU7+uOW
         BqxLFrNvgj3aKWF2G/m1RKwMFiZJ5efEHPVP5hyiHC7sUCYrvWh75zuDvxmlq44fDgJK
         86Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435111; x=1798039911;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NYs2C+4XiEPKiBdRCNMpjJUCC8FpznFc1mctU2PmK0s=;
        b=am1knJ4WwxIXQK0j+JU+qhSCLoHWnH45N7XaVyBdC0zyNbRRSOrjAztfr2Aa2JgL2u
         6ckfkcpE8mJ9jAeER8wWihH/NnrucQUkLC73QgIZHOFmtlJUptFhvF7K9lxgPtU+HHXE
         po3n1lLhlR53ebFnV6YeCchheN/zqMgLe9Lcw7CoeCUYPs5FiSDwso7//qFrEVrOpCJr
         pXwUnXswX0Ua47xPOX94NuEQePJj8lJHGbgVCHwTDjJHNOixHqVOfGpbK0aYeFQn/tq1
         0QfO7/VqjwKeBC6pwzN61pLQZt8deXFAY6MznTD5r6CJJbRPQ6wGXUjg0LdjfdCYOKuV
         E4Fg==
X-Gm-Message-State: AB4q+uGwX8cPKurgFCDJcstBrXnHuPr3Cbm4h4ZmuWdgAFYaxKU9eOa8
	hiR3Yo12bHpgm65W7VwmdjKvlge0PwGS2hzeAjEUR5Cla1ymuS/fSYqHatVWPIv/
X-Gm-Gg: AZFdTZevdD6V77ixSq20909Gkm0FDX6IGbjflpZJubR9W5AkYFyfvi1q4qxxx9PaeTt
	yplAVdMsanWkS5xAWk4O2I5o4yToZ4mLwrnz52IPHY88PpfUXtkXMzjvU4o+pd95smJBwBi00wn
	F0Lc8IxqZ+pqsCgTIW/4AhoT/MMNhUfQ2k72+l8+kwFUz2uJHiLvV02+COeCQMUs7hl5W4vWZwY
	1IrKW/peLNWf44IIaEMzBov3ycVaq6OZQNnM5zoazxQJgOG2Fm2LGwFb84ALU7mbKRd1OOXDT9D
	PL7tZFTinm8cQIoeakvTkOCSgT/lPFAwihfT6N6xUnWpozvQqxoKClR/ThS34y1gDjoGLLy6Kt7
	xM3Fz6dCtG1JgFeAW6DBLkLvM2xQQPmOEk1eX1XemK27yf+mPDpj1y2XBSweuRcQgsCu37jjnwW
	N+vHJ1IPZMTB+1HB6zagJlw/iEsUQnN6ebXSC105YQVPcuA0UL5+goBo4tORFN6PUAzuErTy7f/
	Cvj5jD+jo/5toDbF/eFKbzeUseItIuEtaVU/FhNrAu3nd1c5TtDJrlttt44GKqyQalxdttPCZ52
	zYO5nQ0J7m5ZCENVTPdJO6tV6ghVorO98jKdTawbpEcQennBBieDNKWYDHjDKMOW95jyOAvgS5S
	5PdTt6mNT3kLQ/E210/wzgFwgiDDOO5u37PEdflzpvI5DXnPCZa9z9l4PxwsvUpY4WyCP5m0+Ua
	A1b0gyB250vb6ElRMOomklduWFj3zFMrOvlriqb8gWXunYt6/juDUFRRWaIH3BgrLdgILx
X-Received: by 2002:a05:6102:578d:b0:7db:241e:c31e with SMTP id ada2fe7eead31-7dbd261187fmr974943137.36.1797435110695;
        Wed, 16 Dec 2026 07:31:50 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm20859286d6.5.2026.12.16.07.31.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:31:50 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v2 1/4] libsemanage: genhomedircon: set the uid and gid of the default fallback
Date: Wed, 16 Dec 2026 10:31:18 -0500
Message-ID: <20261216153121.905664-1-stephen.smalley.work@gmail.com>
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

semanage_genhomedircon() sets up a fallback user, which
setup_fallback_user() replaces if there is a __default__ login mapping.
The first one has no uid and gid. Without a __default__ mapping,
write_username_context() therefore passes NULL as the replacement for
%{USERID} to semanage_str_replace(), which calls strlen() on it. If the
policy has file contexts with %{USERNAME} or %{USERID}, the commit
crashes, depending on the compiler: gcc -O2 drops the strlen() if
%{USERID} is not in the string, gcc -O0 and clang -O2 do not.

Set them to the same pattern as setup_fallback_user() does.

The test added by the next commit has such a policy.

Fixes: 3b23f12eb9aa ("genhomedircon: Add uid and gid to struct user_entry")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/genhomedircon.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/libsemanage/src/genhomedircon.c b/libsemanage/src/genhomedircon.c
index 8afffab91bf6..d3ae8cbd1028 100644
--- a/libsemanage/src/genhomedircon.c
+++ b/libsemanage/src/genhomedircon.c
@@ -1713,10 +1713,13 @@ int semanage_genhomedircon(semanage_handle_t *sh, sepol_policydb_t *policydb,
 
 	s.fallback->name = strdup(FALLBACK_NAME);
 	s.fallback->name_re = strdup(FALLBACK_NAME);
+	s.fallback->uid = strdup(FALLBACK_UIDGID);
+	s.fallback->gid = strdup(FALLBACK_UIDGID);
 	s.fallback->sename = strdup(FALLBACK_SENAME);
 	s.fallback->prefix = strdup(FALLBACK_PREFIX);
 	s.fallback->level = strdup(FALLBACK_LEVEL);
 	if (s.fallback->name == NULL || s.fallback->name_re == NULL ||
+	    s.fallback->uid == NULL || s.fallback->gid == NULL ||
 	    s.fallback->sename == NULL || s.fallback->prefix == NULL ||
 	    s.fallback->level == NULL) {
 		retval = STATUS_ERR;
-- 
2.56.1

