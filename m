Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798168327;
	b=YYZvmW7lU475aqx+MaLGCsfsb0AWLR7di8ypOGWq8KeBtycgCX39gXArNOYpiguZs3EM
	 +wT49QkRzWA18a/jj48N7QuioX7TwjVG/Ywbf0rZbXWlR7saZFVEhMWzKsoX+dBO+hHgk
	 3L6tHe+ohfYO9/0ZamKUts8X8O5qD9rBuR49AlyISD/1ARbTVlmAmmhsv8YMg+Gz0ue/2
	 3R+w5l2dV2C7CzjNaFb0oEZnIF0ea/oJUJgfO31k3u4JUJ6nwEkAxTtiUByWBEPE8Twun
	 upndeS1WbFfeaM1yUMG3wb582XblpVxmZCw5sm0XjTB14AJsiMf81lpttXDFcNE+CKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168327;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VcQLANS2IvS3/6Em9QZDimZepDadou1+8fc2p1M6cCM=;
	b=qTWWKRIlFQalLrx5Nk63BhUfgqAZkuaXwQi+DWQecZm5IaINL7tioHe7IJ57xIf5WVv8
	 gaPxl61kSgLMvSku2QepqC2T65ahvpBZiuzxm2PMADWwdZPlBSIng69bKjwZPFfunJ/Y2
	 haO37yQPaJUOvdcxLGW+4pgec5kNmHHdT2yg0LnfcrNIDLXUiOjzWd9goxOV2f6giRQ1l
	 TBmMqOnlBos9fbIgAwKT6e8ktOP8T7fZHlJeNx9m6CkE8rI+8chLYP2gDN6vssCT+XJT5
	 GsPzT8We8GA6R6YHeUJDB1MKMjaMTIZYnH1wfvpZnRVYMSWOqVv5VvqXzI+tBMznMJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OD8YH8GO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3919B606A31A;
	Fri, 25 Dec 2026 03:12:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OD8YH8GO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD0181F000D9;
	Fri, 25 Dec 2026 03:12:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798168326;
	bh=VcQLANS2IvS3/6Em9QZDimZepDadou1+8fc2p1M6cCM=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=OD8YH8GONBbzzsediveik8vl9GM3hOdZmj5cwT7ym07qr6Mwh9OFW97APnXnaWiBS
	 D5I0m47mVJ51SwJFFKoZKkaNKgPR372lbyHtj+ohzzpH3FJy6uSmNFB31Ckhaxz3ax
	 YrAQui9qKSe3XlHUVcEABvzx4joSUy0UJjheS9pADV56wQEj8ae8/OD2W8D25Fv4iN
	 nmOW4nx9S2u48vgYhdIg1HDlNz2vAZJppzFMXB1DDqDbwFVN9ajJneGLfew4pMgnVW
	 vXZDaGAOCoJzpQ2j1DsVsDqg3esbrZ0AAAYi7hSXG5v1nSd8UlCWG9rsiNiYcwD0b7
	 iX/S5yKDRHYXA==
Message-ID: <sashiko-outbox-287865@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] selinux: don't check setfcap when creating a user
 namespace
Reply-To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org, linux-security-module@vger.kernel.org
In-Reply-To: <20261225024254.88465-1-danishkhateeb03@gmail.com>
References: <20261225024254.88465-1-danishkhateeb03@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 03:12:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selinux: selinux_capable() skips init_user_ns setfcap check
  on userns create
--

commit f545f7a5696cf996fb2295486df5f7fdf93edda1
Author: Danish Khateeb <danishkhateeb03@gmail.com>

selinux: don't check setfcap when creating a user namespace

This commit makes selinux_capable() return 0 immediately when
CAP_OPT_USERNS_CREATE is set, skipping cred_has_capability() during user
namespace creation.

> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 54bec0ff76802..31315f7e5e92e 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -2261,6 +2261,10 @@ static int selinux_capset(struct cred *new, const =
struct cred *old,
>  static int selinux_capable(const struct cred *cred, struct user_namespac=
e *ns,
>  			   int cap, unsigned int opts)
>  {
> +	/* Policies that allow creating user namespaces may lack setfcap. */
> +	if (opts & CAP_OPT_USERNS_CREATE)
> +		return 0;
> +
>  	return cred_has_capability(cred, cap, opts, ns =3D=3D &init_user_ns);
>  }

[Severity: Medium]
Can skipping cred_has_capability() when ns =3D=3D &init_user_ns let a confi=
ned
root process bypass an SELinux capability setfcap denial?

When a root process in init_user_ns holds CAP_SETFCAP but is denied
SECCLASS_CAPABILITY setfcap, create_user_ns() now sets parent_could_setfcap
to true.  With user_namespace create and cap_userns sys_admin, it maps uid 0
into a child user namespace via verify_root_map().

Inside the child namespace, cap_convert_nscap() checks CAP_SETFCAP against
SECCLASS_CAP_USERNS and writes a VFS_CAP_REVISION_3 xattr with rootid 0,
while selinux_inode_setxattr() only checks FILE__SETATTR.
get_vfs_caps_from_disk() then honors those capabilities in init_user_ns.

Scoping the early return to ns !=3D &init_user_ns would still allow nested
user namespaces while keeping SECCLASS_CAPABILITY setfcap enforced in
init_user_ns.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225024254.8846=
5-1-danishkhateeb03@gmail.com?part=3D1
