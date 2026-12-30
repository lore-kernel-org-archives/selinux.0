Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635632;
	b=k8i/a3FewMRAIIxOUajIGZu9kVK53bFYjw8IsA3dZ/Ejl/MNOzghdnUkRTiMSlrAAmd+
	 UjD2orHEBETS131tMPMAKK8qzxVfMvaunHu1YRnTQgEM65JZBtJv5HayrKRgZkyox8e1D
	 JQ6wHeJTAW7yO2dGWmJTjN78HVK8IblpYow7VQHmxcvjn7Uf75RRRhV4f8g4je7qLfAFF
	 KNe23UhguGlB8d62VxrFoqrRMwqDpUdirr9je9Gjx226ky5+1WQO7zTBJCAjH5lkG8AyZ
	 2MdxQg1bSZFDxS8cfidDkXyAw7Xt63GUmfJ19q/uNG88fZet9GseVq2ZVSVYaPBjbgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JOiXGqPdgn3zZBPVCiKTcGlPCIxdNAoc+01utchcLYY=;
	b=MO77MT7ip/1qdNI65plKwEAG7tB03F+sbYSL7vY1Rt61Mw0d23uI4TQoHkWaLLvs/ns8
	 mmEJV1MMgnPTZhdjdmwVA8oyudFfnbxSNE/oA792qy1KoibUFV2hr6j4QJiiulj4vWo1o
	 ujtRQdfBXdClUqYBymvl9qUBEk06l39RpW6DtGUT1SpoGVel9lO/dohsvfhS5Bd7HSOty
	 QHsWTJEO7Tv0W7iy6pq7m1bFkJu+51mDNks+tnrPwL48vFx/g4oY3LYjEZQuqJg+OYrFm
	 568uc/Ee4/ZfvAysFsQVvrLiOUYaN9Nm4wmoiY9Zn+PM/WBulsiK1/Z7d+Ieu7rD7nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=baKoNllX;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC170606A690
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 13:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC170606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=baKoNllX
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-4b28d9537bcso4902685b6e.0
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 05:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798635631; x=1799240431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JOiXGqPdgn3zZBPVCiKTcGlPCIxdNAoc+01utchcLYY=;
        b=baKoNllX99ZqBBNevTVC3e+PwdXtTlx9xhAicWyXZd48tlCTLPD02bvye5LrrwIMMY
         RnGsS6H6jLzlQtzjjWtUF1JjIFH1MongmdSF/+ayN9y/HwOTEJA67nj45OAM2URoJoKE
         W+UTa8OhKzHzdqFYjrZO/7BjAarMIZIiZRh/ssGjjGuOOsF62Q7wqzMyUMx9EljnQYCm
         Ht4fQHZ4uf9pv3WLzrgzAWb5GLJolkvhcQ8TNcXvSmhnR2mq4wF0wQ7ihmkt/oBWofp+
         yGO4mxtRvIuuU4XZeNvY1vdZyNY0hOxJTeqrcwKZZ/jR8/0pkDjnG0EKm1vUbHTT2prD
         I9hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635631; x=1799240431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JOiXGqPdgn3zZBPVCiKTcGlPCIxdNAoc+01utchcLYY=;
        b=2dMz+3H5u4gWjzc9p6uwOrOU56McA6cCRiuf4UKmpcHVnI85+kYKq8D1D9FKyORG5s
         hjGMqum7OOGAqNNftZsRTpKHJzmlLkPNc3FXRwqe+aU3YhxnueZqnnndGwBvHIB62v+2
         4XIsJsXtrac9/LEmKixMvojRRJbMbE+8LH3zEUU7jS9//zbagS50h72UXnAUeSFDza6q
         KEPeMbC/BartBG6kbJu3s+OqEvLQ0k5cGPzZHVVMN+H7X/WUwEjF+Eg01Gu8mOf8BH1I
         ivtH9NU3AWRsoi8Ukdleqi+ftOFuMgaImmKrm6mDNAaMB60Mb2sh4tfuFY9FZbdctsae
         JN9A==
X-Forwarded-Encrypted: i=1; AL+hErHbVnLJKesEbjuJxnXEPUj7DosvCVHW36jIDZZsAgpUCLHCR9T8N7y6WNfMqL05QTxnj5oM/OL4@vger.kernel.org
X-Gm-Message-State: AB4q+uFHFII441PUAw8SxkdruaYuO0G/vQzkLcpZIwMPrcmOHXx7wbbJ
	XzyMEEFgDriWa1Oxks59+GtkPMJ8h3ikI/rHUz1tB/1nBakH3NQSa/mr
X-Gm-Gg: AZFdTZdTs+CeMGvH10nCU8vcbKmgPeXQSIvhegHD7Y+Cs+db1ytU8fCWgndOaU/13/s
	YYGyhZvc8KjZZvFgmw1v/Gim5hF6DaKr+lRTR8xkqpJJa148NNww3D9UbdTnTD8d9VZBQoHC3fJ
	JxshjbLo7iSO8M9deqgpAICn+2i3AZ3mOL3SoxDA/sKZfSeMVMVn7VWYXQqDzRE8+F36IefklSC
	BCJatMYcjWwiD1z375hGoGEjmzQQWzPTfAP5bJkSCtwKqt5giovjkTBtDaRvOk2jMvA1FaVw1rW
	eO0hyhfM8Kg+ZUBC7Hk005zqBy2eVKWZ+BdEQPom40TypJKHXCC1BBmhKxp0FISufozm0YYJfEA
	f2anpeEvVIAazZAku81dMHafx6s3CXEx/3s7pl6QnZMrV8wnQxcOcxKO1hr/nS/n0S3wTzibNPc
	g9Ul/gnvftBAOrtS5sug8Sgl8DlYyoxp+MBRsNlYEzJPWAdBTYK58tJs126dSinYPmEO2oxe/eL
	2EkwrHNdtPTf8TaATG7q20Y7i9L6EAWQ7SUNQywM6L6748QWAZKWVXKAfkXQxZooYSlP4/F18Ae
	0yKESGrmS7vFCwKI981miiAgzVvM7QUwcjQnLteYN/o+qfjRfC1Ye1GQR1jd2em8zcUJ4dmiSuB
	KnQpcuD2x91Pd0bbgoJBb+s/w5x+OWVb/Bnko8L8=
X-Received: by 2002:a05:6808:14c5:b0:4f4:e6eb:1283 with SMTP id 5614622812f47-589a396c8demr16026685b6e.28.1798635630375;
        Wed, 30 Dec 2026 05:00:30 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587ffecfdc8sm20389228b6e.16.2026.12.30.05.00.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:00:28 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>
Cc: =?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Christian Brauner <brauner@kernel.org>,
	Serge Hallyn <serge@hallyn.com>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH v2 1/2] selinux: don't check setfcap when creating a nested user namespace
Date: Wed, 30 Dec 2026 07:00:24 -0600
Message-ID: <20261230130025.11225-1-danishkhateeb03@gmail.com>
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

Since commit 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP
snapshot for mapping uid 0"), creating a user namespace asks the LSMs for
CAP_SETFCAP, and if they deny it, the namespace can't map uid 0.

Existing policies never had to allow that.  In Fedora, xdm_t can create
user namespaces and has cap_userns { sys_admin }, but not setfcap, so
bubblewrap fails there:

  bwrap: setting up uid map: Operation not permitted

"bwrap --dev" maps the user to uid 0 in one namespace, and then maps that
uid 0 back to the user in a second one.  It has all capabilities in the
first one, so this used to work.  GTK loads images in such a sandbox, so
lightdm-gtk-greeter aborts and there is no login screen.  The check isn't
audited, so nothing is logged either.

Only skip it if the parent isn't the initial user namespace, so that root
without setfcap still can't map uid 0.

Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
Reported-by: "Dr. David Alan Gilbert" <linux@treblig.org>
Closes: https://lore.kernel.org/all/ayr3aPtaYJyujvp4@gallifrey/
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    v2:
    - Only skip the check if the parent isn't init_user_ns. With v1, root in a
      domain without setfcap could map uid 0 again, like before 2397c70f7645.
      Found by Sashiko.
    - I didn't add the Reviewed-by tags for v1, because the check has changed.
    
    v1: https://lore.kernel.org/all/20261225024254.88465-1-danishkhateeb03@gmail.com/
    
    Serge: I kept CAP_OPT_USERNS_CREATE, because SELinux needs it to tell this
    check from a normal CAP_SETFCAP one. If you'd rather do it another way, I
    can change it.
    
    Reverting 2397c70f7645 would fix this too, but then a task that Landlock
    denies CAP_SETFCAP (new in 7.5) could still map uid 0. With this series
    that is still refused.
    
    2397c70f7645 is marked for stable. If it gets backported, it needs this
    series and 8db7265b44a2, which adds CAP_OPT_USERNS_CREATE.
    
    Tested in a VM with Fedora 45 (selinux-policy 45.23-1, enforcing) and
    a79543c10b20, with KASAN and lockdep:
    
                                      before    v1      v2
      lightdm login screen            missing   shown   shown
      in xdm_t, as user lightdm:
        bwrap --unshare-all --dev     EPERM     ok      ok
        unshare -r unshare -r         EPERM     ok      ok
      in xdm_t, as root:
        unshare -r                    EPERM     ok      EPERM
    
    The namespaces setfcap_test selftest passes, and the results of Landlock's
    cap_test are the same before and after.
    
    An LLM was used to help with this patch.

 security/selinux/hooks.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 54bec0ff7680..1b105d705fbc 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -2261,6 +2261,10 @@ static int selinux_capset(struct cred *new, const struct cred *old,
 static int selinux_capable(const struct cred *cred, struct user_namespace *ns,
 			   int cap, unsigned int opts)
 {
+	/* Policies that allow creating user namespaces may lack setfcap. */
+	if ((opts & CAP_OPT_USERNS_CREATE) && ns != &init_user_ns)
+		return 0;
+
 	return cred_has_capability(cred, cap, opts, ns == &init_user_ns);
 }
 

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.1

