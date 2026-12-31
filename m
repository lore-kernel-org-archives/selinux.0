Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798744280;
	b=M8wNADX3G4y/JJql7n0Jpe92yuZ6uUFBGnaE+LEtlqLLZ6+dymui7l3tWbaoU7lVz4qw
	 kfI7jIdEalJYHSPzspGeZ1thAztfuIq4jppLnWXYmI1rQlflVrnEgPHsJHAC3F/Sx23uz
	 8sJ79zqbezZaJkwV8wYI+QZBZ++2arDqoPtlhf6zG7Z72f04VpHt6pxCbiJKKwRBgtK6x
	 44Td+x/vf28EC5tCaWrDMkwbtojpxOiUK+EIHjwBLXE82byw8c9ftC7VrYv7LxAKqfbGV
	 nEGbTkaZNlwtqF8ZaZCl4UFndb716tul9y2uV408v6JKnq8kBjj2IgixiwAAiXltDqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744280;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+4t1etEKfgTkRXrDp7nhKGaGIc+8kzU4gc1UvJRyshA=;
	b=T46uL2cpI9/aKcw00A3ucZT44C2BAqEHqi+Le8wOv6EHSkKwx4KjHDNMoyH3pF9pnaVv
	 wrdRMokHOwZsLFFrLhhdm0r2wkYMvKIJd38SiTBZnMelMJowRu6kXnx5q3ZHIxgLRPiGV
	 GI7lxxbiuVp3WAlz4IOJ8HR0E5ehfci77b2RVAlrcD707zd1jseJyeNPORORFmHyqCIwC
	 dsAIefTSf7pag2plJIUfCjkblg5qXHqEkrNZ/ia+mLDOoK06EbLTDI6aRcLXOwpzQZL61
	 bvcdwWFr0GuDVQ7hvZLA2Kn8ugkLchyzGrpmME2IXXALhiO4ZgTDCxXgvvK3GzgP+yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KJ0xyw4W;
	arc=none smtp.remote-ip=95.215.58.169
Received: from out-169.mta1.migadu.com (out-169.mta1.migadu.com [95.215.58.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71731606A684
	for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 19:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71731606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KJ0xyw4W
X-Envelope-To: selinux@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CAoOTlWWzWuaujlKKt03wrBmFBRLkdwR/jCnOWmcQUk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798744276; v=1; x=1799349076;
 b=KJ0xyw4Wn6sQaTivFDGlAeMDP0tBFCRPRZOWJ0BBG2KZMmmqPzo9RlFBmHS009vwbWzcRWMX
 D+gg9pSrHs6A4p0EuHTKYYx/YBugwdjqSu6D7PDJ5hSaIpi5B4rdDgEqjNyuGdHY7C5F3qGKDgW
 +VJ5dJ88dGnrwoyo8E08mAQc=
X-Envelope-To: selinux@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b2d6e1c6c739c43f;
	Thu, 31 Dec 2026 19:11:16 +0000
X-Mizu-Trace-ID: b2d6e1c6c739c43f
X-Migadu-Flow: FLOW_OUT
Date: Thu, 31 Dec 2026 19:11:17 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Danish Khateeb <danishkhateeb03@gmail.com>,
 Christian Brauner <brauner@kernel.org>, Paul Moore <paul@paul-moore.com>,
 Serge Hallyn <serge@hallyn.com>,
 =?ISO-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>
CC: Stephen Smalley <stephen.smalley.work@gmail.com>,
 =?UTF-8?Q?Ondrej_Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
 John Johansen <john.johansen@canonical.com>,
 Georgia Garcia <georgia.garcia@canonical.com>,
 James Morris <jmorris@namei.org>,
 "Dr. David Alan Gilbert" <linux@treblig.org>,
 Adam Williamson <adamwill@fedoraproject.org>,
 linux-security-module@vger.kernel.org, selinux@vger.kernel.org,
 apparmor@lists.ubuntu.com, linux-fsdevel@vger.kernel.org,
 regressions@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v3_1/2=5D_Revert?=
 =?US-ASCII?Q?_=22userns=3A_security=3A_Infor?=
 =?US-ASCII?Q?m_LSMs_of_capability_check_during_userns_creation=22?=
In-Reply-To: <20261231190023.147890-2-danishkhateeb03@gmail.com>
References: <20261231190023.147890-1-danishkhateeb03@gmail.com> <20261231190023.147890-2-danishkhateeb03@gmail.com>
Message-ID: <EE1D338B-6727-40C1-AD95-4ADDC4967C20@linux.dev>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 31 December 2026 19:00:22 GMT, Danish Khateeb
<danishkhateeb03@gmail.com> wrote:
>This reverts commit 8db7265b44a2fcf613aaf0666573b256bb94520b.
>
>The next patch removes the only check that passes CAP_OPT_USERNS_CREATE,
>and no LSM looks at it.

Huh?? What does this have to do with the bug?????? 

Unless I'm dumb and this is a hidden cause

NAK. This will have a user later

>
>Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
>---
>
>Notes:
>    An LLM was used to help with this patch.
>
> include/linux/security.h | 2 --
> kernel/user_namespace.c  | 3 +--
> 2 files changed, 1 insertion(+), 4 deletions(-)
>
>diff --git a/include/linux/security.h b/include/linux/security.h
>index 16483d552be6..1b58f53cce16 100644
>--- a/include/linux/security.h
>+++ b/include/linux/security.h
>@@ -75,8 +75,6 @@ struct nsset;
> #define CAP_OPT_NOAUDIT BIT(1)
> /* If capable is being called by a setid function */
> #define CAP_OPT_INSETID BIT(2)
>-/* Is capable being called from the user namespace creation path? */
>-#define CAP_OPT_USERNS_CREATE BIT(3)
> 
> /* LSM Agnostic defines for security_sb_set_mnt_opts() flags */
> #define SECURITY_LSM_NATIVE_LABELS	1
>diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
>index 2a5ae7f338f9..46e0ea2bcad0 100644
>--- a/kernel/user_namespace.c
>+++ b/kernel/user_namespace.c
>@@ -134,8 +134,7 @@ int create_user_ns(struct cred *new)
> 	 * audit: the creator may never map uid 0.
> 	 */
> 	ns->parent_could_setfcap =
>-		!security_capable(new, parent_ns, CAP_SETFCAP,
>-				  CAP_OPT_NOAUDIT | CAP_OPT_USERNS_CREATE);
>+		!security_capable(new, parent_ns, CAP_SETFCAP, CAP_OPT_NOAUDIT);
> 
> 	ret = ns_common_init(ns);
> 	if (ret)
>

--- Thanks!
