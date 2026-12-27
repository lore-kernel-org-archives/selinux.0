Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.130.186.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798399432;
	b=v+JB3xM17YpyKCSpv3tzV20uYbtVCubF5EC8s+ODUirwWJyLLVQf9KIcBir0G9mo9hbT
	 oS+7W2kgHXPqYd8GoftvG20Cqudxh+b5I7a4+G35pJNXkyIiM2A/14GBvTe06SSg2QRf7
	 RxwPPne1UUW3oCqC7NX+5TYhqzi8lh26ySTwSkU83OHPW4kYF5Hv3MVP1suqnPDgXGCOt
	 stXSIJIyQ+bJRNZ486EzLteYVB2BEDN7y8EOOBa5swLpDcbRsTiMNnUrp8k4tav3Y823P
	 YqfPFG3DIsXjPlViXuJqAJvyV0fjrKhJxxXD0c6JrSPSOWFHVT0/ngp9SaB7p7YVM2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798399432;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UCZfOblHaNxv249II3zy0WKklpwa94q25AAAaqPkRvk=;
	b=gaCGCuxTbrHzxGiA+sFUS1CbcthQybtxmX2KcRFJF7/GcdqtOUIOBUL1SKeyZbOkPHcV
	 vUs92pJ2K/4TQ/MDJIGxhKBSC3aoK2bKo5lVjkLYKTBULA8Q8viOHQF6WxIwKc+jhQYJ9
	 0FckfpyHuXCm2NWQ1Q9Y4A4jok/ASnAGCm5+m1Amtalhv9k49Fs0VgETNkv23/F4hoPTa
	 rSA+37rlG2rYFQlEE+M19oEKvgbsNuxwBWQm1aN5o3JnhqzmolxzwxyN6fdzABU+V6owi
	 RohzaRCB7vE4RVKt/uhMVSnVuk5CPEqMCjocapKPLuwzN3yFIr9nJOgMweAy73mfC2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hardeman.nu;
	spf=pass smtp.mailfrom=hardeman.nu;
	arc=none smtp.remote-ip=94.130.186.121
Received: from thor.hardeman.nu (thor.hardeman.nu [94.130.186.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C2F5606A31A
	for <selinux@vger.kernel.org>; Sun, 27 Dec 2026 19:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C2F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hardeman.nu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hardeman.nu
Received: from thor.hardeman.nu (thor.hardeman.nu [IPv6:fd27:2a41:8fcb:2::f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "thor.hardeman.nu", Issuer "Hardeman Internal Mail Relay CA" (verified OK))
	(Authenticated sender: nullmailer@mil.hardeman.nu)
	by thor.hardeman.nu (Postfix) with ESMTPSA id 4jy8XF0BlqzFpgW;
	Sun, 27 Dec 2026 20:23:40 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=hardeman.nu;
	s=202611-ed25519; t=1798399421;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=UCZfOblHaNxv249II3zy0WKklpwa94q25AAAaqPkRvk=;
	b=KLIDWceBT3t3P6VWCuYkF17v7oqp0Uh9w4QmgtvhuyxESUfxHzIT/fqMkTT/FlsR51kg5m
	FobCjChbo12STADg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hardeman.nu; s=202611-rsa;
	t=1798399421;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=UCZfOblHaNxv249II3zy0WKklpwa94q25AAAaqPkRvk=;
	b=CQ2KAPksPaltwbVk7BreCOCJyVoHkyObntXfGh8Q91KDqk/ugZgGdK1pH7Hmy//VSgnuIh
	FUz7EFFD/+lbIOS69z/GtciX/2gHyvWsxdErsi/Bhh1fh5WvZfAUJHOSiJzZ6a5AoxdpLl
	NF6ixjrqm6nqSydlUI3h0JzEbxHdXniie6GFl+gffDOhAHR6mO39hnybRzkJAkvnFEr+PW
	QucwWbRXwa9FX0G6gK9ZGWJYDAanvjihFaaDsJG1bEiDH6KFyXhvlZP/HDqtzpJkogpWaK
	VNYKAqIKZCGGy1b12BPfl6bPZDEQaCLNK7Re8nn5QM95xLKm37o0v33U1z4nFg==
Received: from mil.hardeman.nu ([fd27:2a41:8fcb:2::f])
	by thor.hardeman.nu with ESMTPSA
	id 1OJEMrxlMWteijgAWTs42w
	(envelope-from <david@mil.hardeman.nu>); Sun, 27 Dec 2026 20:23:40 +0100
Received: (nullmailer pid 24621 invoked by uid 2002000001);
	Sun, 27 Dec 2026 19:23:40 -0000
From: =?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?q?David=20H=C3=A4rdeman?= <david@hardeman.nu>
Subject: [PATCH] libsemanage: genhomedircon: don't fail if an NSS service is unavailable
Date: Sun, 27 Dec 2026 20:23:35 +0100
Message-ID: <20261227192335.24609-1-david@hardeman.nu>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a login mapping exists for a user that is not in /etc/passwd, and sssd is
configured in nsswitch.conf but not running, getpwnam_r() returns
ECONNREFUSED. genhomedircon treats that as fatal, so the policy can't be
rebuilt at all:

  # systemctl stop sssd
  # semodule -B
  libsemanage.semanage_direct_commit: semanage_genhomedircon returned error
  code -1. (Connection refused).
  semodule:  Failed!

This can also happen while the system boots or during an upgrade. It is
especially unfortunate if the policy is what keeps sssd from starting, since a
fixed policy can't be installed then.

The user might not exist at all. E.g. Debian's policy comes with a mapping for
the user sddm, whether or not sddm is installed.

getpwnam(3) lists the errors that are real failures, and says that others can
mean that the user wasn't found. So only fail for the former, and otherwise
skip the user with a warning, as is done for users that don't exist.

The downside is that a mapped user who does exist, but can't be looked up at
the moment, is left out of file_contexts.homedirs until the next rebuild. The
same goes for home directory roots that are only known from such users, as
get_home_dirs() already returns an incomplete list in this case. The warnings
name the users that are skipped.

Signed-off-by: David Härdeman <david@hardeman.nu>
---
Tested on Debian sid with SELinux enforcing, with a mapping for a user from
LDAP: with sssd stopped, "semodule -B" fails without this patch and works with
it. An EIO from getpwnam_r() is still fatal. The unit tests pass.

The patch is based on main. It also applies to outgoing-20261225, and the
unit tests pass there too.

 libsemanage/src/genhomedircon.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/libsemanage/src/genhomedircon.c b/libsemanage/src/genhomedircon.c
index bc729f71..c35f329f 100644
--- a/libsemanage/src/genhomedircon.c
+++ b/libsemanage/src/genhomedircon.c
@@ -1424,11 +1424,29 @@ retry:
 		goto retry;
 	}
 	if (retval != 0 || pwent == NULL) {
-		if (retval != 0 && retval != ENOENT) {
+		switch (retval) {
+		case EINTR:
+		case EIO:
+		case EMFILE:
+		case ENFILE:
+		case ENOMEM:
+		case ERANGE:
+			ERR(s->h_semanage, "could not look up user %s: %s",
+			    name, strerror(retval));
 			goto cleanup;
+		case 0:
+		case ENOENT:
+			WARN(s->h_semanage, "user %s not in password file",
+			     name);
+			break;
+		default:
+			/* an NSS service is unavailable, see getpwnam(3) */
+			WARN(s->h_semanage,
+			     "could not look up user %s, ignoring: %s", name,
+			     strerror(retval));
+			break;
 		}
 
-		WARN(s->h_semanage, "user %s not in password file", name);
 		retval = STATUS_SUCCESS;
 		goto cleanup;
 	}

base-commit: f7a94d7695754094712d81d725965466cd06e575
-- 
2.47.3

