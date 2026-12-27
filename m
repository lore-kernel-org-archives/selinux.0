Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798384224;
	b=VhSLPciTUEQt026hPYgvrnkKv9reEe1dFyr40kFwgcl0p0QLXgZvPikh4sTTra8yzlDM
	 GJ4eAXeAyO1HbM2VklCFCzoQaSOy+Ktj1vJ0jIohNU5NVNgiiQlLiQoxKze8/DhufeCet
	 CX+iQ0RTmh/snDsNTn6YCwBPvyRBRq6cGIC43ruhUlSMe59dKnA1LIhLNgY2POJawRze4
	 IoSWnbYmdgfac1PM5ZrHCbvNAGOROwV2gzsnZKlmWu4dAJ5NpfgS4YbNHZfO+Nfcy+Nbq
	 Nzm9Q9cZ2mX4xOGW9SKbqP6qXDbHpZvsGPUo0g+LTS6n0afKcdXaiK6dWJTX8DQTbmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384224;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1kznrXNuSR7xyLZKGSc1pCV4wB85zaN0N7+KZP3LzTU=;
	b=ctg+DapQWUFI3+HCOFB9yJBrvkc0MK0eCTPA3Hnt4bgDRKtFRjujrXofClyN6wv0ZYsr
	 +Whbae/fRyYX2GsL+/uwIF3vt/SJi/JqPEU7Ti/Obc6Z+xHQgjaUppUpmyCQlXKhsOMRv
	 qNprR7QuDJtu2OzG9AXSU8QwSWrwnxqWQJRdO1LpFMCDDZ8MYlA/icGUWtbAg7XIuB4zU
	 gE4fOd6myx/dps5OFaMJoSbL1I2+7uTZF/E2bzezsb8bEaQDKYejhPTTDV28g9aEvcgek
	 TAuAvwj3s/EWY0TODnqJQBN0Ohv0k7NdogkuqdPYhNGTsoXpQC+FbUzQcrIaiuevi8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APEbsTF7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F406C606A31A;
	Sun, 27 Dec 2026 15:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APEbsTF7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9704D1F000D9;
	Sun, 27 Dec 2026 15:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798384223;
	bh=1kznrXNuSR7xyLZKGSc1pCV4wB85zaN0N7+KZP3LzTU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=APEbsTF73fvKIrC9UhfjUZBLSkyL/5SikAxy9lVNJA0hiNB3SPKcr5r8tS8uFEThe
	 lyLSp8W7EAI1qeeqzPf3TKAKiygeUSNkx3FoSo/WdZPzsgYGjArKkxmcJL2P5+NvdP
	 0RRX5Lo1OKeqqQ8JORnj00HdxgbjM+VZj38LQziE2L+RW4bJBbE4oBYvt3I+llOV41
	 bu6/fW9vb0hTHxh/b4VYa0dHsqyp/CGN6Vt1ATh/e6pePs8zQxCgWGFZ2V13wtyZaD
	 TErH85nQ/0o8iuqtiS9qCuZc3pAKQWtXn9ffd4fuCRFqO+ZfOHHYvsq2yfnq383egw
	 YyTZDTX0l8puQ==
Message-ID: <sashiko-outbox-289633@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 3/4] of: Create the sysfs files of properties on
 demand
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengfei Zhang" <zhangfeionline@gmail.com>
Cc: devicetree@vger.kernel.org, selinux@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227145429.71634-4-zhangfeionline@gmail.com>
References: <20261227145429.71634-1-zhangfeionline@gmail.com>
 <20261227145429.71634-4-zhangfeionline@gmail.com>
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
Date: Sun, 27 Dec 2026 15:10:23 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] of: of_node_property_populate() rescans on every readdir with
  O(N^2 log N)
- [Medium] of: of_node_property_lookup() takes global locks for O(N)
  scan on misses
- [Low] of: case-changing SPARC update skips hidden-property warning in
  sysfs
- [Low] sysfs: unmarked kobj->sd write races with READ_ONCE() in lazy
  file creation
--

commit a9723daf4676ec65555cbd7e58ef172d9e8f0e75
Author: Pengfei Zhang <zhangfeionline@gmail.com>

of: Create the sysfs files of properties on demand

This commit switches devicetree property files in sysfs to on-demand
creation via the lazy private binary file callbacks, removing upfront
file creation when nodes are attached.

> diff --git a/drivers/of/kobj.c b/drivers/of/kobj.c
> index cf12396ae1850..68a86ec067cfc 100644
> --- a/drivers/of/kobj.c
> +++ b/drivers/of/kobj.c
> @@ -34,8 +34,84 @@ static ssize_t of_node_property_read(struct kobject *k=
obj, void *priv,
>  	return memory_read_from_buffer(buf, count, &offset, pp->value, pp->leng=
th);
>  }
> =20
> +static int of_node_create_property_file(struct device_node *np,
> +					struct property *pp)
> +{
> +	/* Important: Don't leak passwords */
> +	bool secure =3D strncmp(pp->name, "security-", 9) =3D=3D 0;
> +
> +	return sysfs_create_lazy_priv_bin_file(&np->kobj, pp->name,
> +					       secure ? 0400 : 0444,
> +					       secure ? 0 : pp->length, pp);
> +}

[Severity: Low]
Can sysfs_create_lazy_priv_bin_file() race with sysfs_remove_dir() on
kobj->sd?

CPU0                              CPU1
of_detach_node()                  kernfs_lazy_lookup()
  ...                               sysfs_lazy_lookup()
  sysfs_remove_dir()                  mutex_lock(&sysfs_lazy_mutex)
    spin_lock(&sysfs_symlink_...)     of_node_property_lookup()
    kobj->sd =3D NULL;                    sysfs_create_lazy_priv_bin_file()
    spin_unlock(&sysfs_symlink_...)       READ_ONCE(kobj->sd)  <-- data race
    kernfs_remove(kn)

This patch wires the first in-tree caller of sysfs_create_lazy_priv_bin_fil=
e(),
which reads kobj->sd with READ_ONCE() under sysfs_lazy_mutex.  Concurrently,
sysfs_remove_dir() clears kobj->sd with a plain store under
sysfs_symlink_target_lock before kernfs_remove() drains active directory
references, producing a data race and KCSAN reports.

Using WRITE_ONCE(kobj->sd, NULL) in sysfs_remove_dir() would pair with
READ_ONCE(kobj->sd).

> +
> +/* The names of files are case sensitive, of_prop_cmp() is not on SPARC =
*/
> +static struct property *of_node_find_property_exact(const struct device_=
node *np,
> +						    const char *name)
> +{
> +	struct property *pp;
> +	unsigned long flags;
> +
> +	raw_spin_lock_irqsave(&devtree_lock, flags);
> +	for (pp =3D np->properties; pp; pp =3D pp->next)
> +		if (strcmp(pp->name, name) =3D=3D 0)
> +			break;
> +	raw_spin_unlock_irqrestore(&devtree_lock, flags);
> +
> +	return pp;
> +}
> +
> +/*
> + * lookup() and populate() use properties outside of devtree_lock. sysfs=
 calls
> + * them under the mutex that of_node_property_changed() takes, and a pro=
perty
> + * is only freed after of_remove_property() has called that.
> + */
> +static int of_node_property_lookup(struct kobject *kobj, const char *nam=
e)
> +{
> +	struct device_node *np =3D container_of(kobj, struct device_node, kobj);
> +	struct property *pp =3D of_node_find_property_exact(np, name);
> +
> +	return pp ? of_node_create_property_file(np, pp) : 0;
> +}

[Severity: Medium]
Does of_node_property_lookup() allow unprivileged lookup misses to contend
on global locks?

Every miss in kernfs_find_ns() enters sysfs_lazy_lookup() under the global
uninterruptible sysfs_lazy_mutex and walks np->properties linearly under
devtree_lock with local IRQs disabled, regressing from O(log N) read-shared
kernfs_rwsem rbtree lookups.  Creating any lazy file in the directory also
bumps parent->dir.rev in kernfs_link_sibling(), invalidating cached negative
dentries and sending subsequent probes back through sysfs_lazy_lookup().

Because /sys/firmware/devicetree directories are world-readable, an
unprivileged user probing non-existent names in large nodes such as
/sys/firmware/devicetree/base/__symbols__ can induce repeated IRQ-off
latency spikes on devtree_lock and starve concurrent devicetree updates in
sysfs_update_priv_bin_file() under of_mutex.

> +
> +static int of_node_property_populate(struct kobject *kobj)
> +{
> +	struct device_node *np =3D container_of(kobj, struct device_node, kobj);
> +	struct property **pps =3D NULL, *pp;
> +	unsigned long flags;
> +	int i, n, max =3D 0, ret =3D 0;
> +
> +	/* Files cannot be created under devtree_lock: take a copy of the list =
*/
> +	for (;;) {
> +		n =3D 0;
> +		raw_spin_lock_irqsave(&devtree_lock, flags);
> +		for (pp =3D np->properties; pp; pp =3D pp->next) {
> +			if (n < max)
> +				pps[n] =3D pp;
> +			n++;
> +		}
> +		raw_spin_unlock_irqrestore(&devtree_lock, flags);
> +		if (n <=3D max)
> +			break;
> +
> +		kvfree(pps);
> +		pps =3D kvmalloc_array(n, sizeof(*pps), GFP_KERNEL);
> +		if (!pps)
> +			return -ENOMEM;
> +		max =3D n;
> +	}
> +
> +	for (i =3D 0; i < n && !ret; i++)
> +		ret =3D of_node_create_property_file(np, pps[i]);
> +
> +	kvfree(pps);
> +	return ret;
> +}

[Severity: Medium]
Will of_node_property_populate() rescan all properties on every
getdents64() call?

kernfs_fop_readdir() invokes kernfs_lazy_populate() whenever KERNFS_LAZY_DIR
is set and ctx->pos < INT_MAX.  KERNFS_LAZY_DIR is never cleared, and
kernfs_name_hash() bounds ctx->pos strictly below INT_MAX on every non-EOF
return, so every continuation buffer of a multi-buffer readdir and every
subsequent listing re-enters of_node_property_populate().

Because no per-node populated state is tracked, each call does two
IRQ-disabled devtree_lock walks, an unaccounted kvmalloc_array()/kvfree()
cycle, and N kernfs_find_and_get() rbtree lookups under sysfs_lazy_mutex.
Listing a large node such as /sys/firmware/devicetree/base/__symbols__
degrades to O(N^2 log N), permanently regresses repeated listings contrary
to the commit message, and lets unprivileged users monopolize
sysfs_lazy_mutex and devtree_lock with small-buffer getdents64() loops.

Tracking whether a directory has already been populated (or clearing
KERNFS_LAZY_DIR once populated) would avoid rescanning on subsequent
getdents64() calls.

[ ... ]

>  void __of_update_property_sysfs(struct device_node *np, struct property =
*newprop,
>  		const struct property *oldprop)
>  {
> -	/* At early boot, bail out and defer setup to of_init() */
> -	if (!of_kset || !of_node_is_attached(np))
> +	if (!oldprop) {
> +		__of_add_property_sysfs(np, newprop);
>  		return;
> +	}
> =20
> -	if (oldprop)
> -		__of_sysfs_remove_bin_file(np, oldprop);
> -	__of_add_property_sysfs(np, newprop);
> +	/* On SPARC the names may differ in case, which makes them two files */
> +	if (strcmp(oldprop->name, newprop->name))
> +		of_node_property_changed(np, oldprop);
> +	of_node_property_changed(np, newprop);
>  }

[Severity: Low]
Should a case-changing property update on SPARC go through
__of_add_property_sysfs()?

On SPARC, of_prop_cmp() is strcasecmp(), while sysfs filenames are case
sensitive, so a node can contain both a property "FOO" and a child directory
"foo".  When of_update_property() replaces "FOO" with "foo", oldprop is
non-NULL, so __of_update_property_sysfs() skips the KERNFS_DIR collision
check in __of_add_property_sysfs() and silently hides the property without
the pr_warn().

Calling __of_add_property_sysfs(np, newprop) when
strcmp(oldprop->name, newprop->name) is non-zero would keep the warning
consistent for all newly introduced property filenames.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227145429.7163=
4-1-zhangfeionline@gmail.com?part=3D3
