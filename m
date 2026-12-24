Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138361;
	b=lfHHnAdisxsqmjobcXkd2517DPPzTZrthQFWWKlqa434KcYcISdP2lmmXNcqvBHsnL6e
	 WRw6xuFpJKp2WGK8ELrV4NCVAW9N1HrUd8gD0oIwtn5ZqSMikq+Onm2kDZX0/cKkmiq3e
	 d6ZO8g9AugNAeHonE/qyzpUFVP1bZoui97tAkhvedSlwA3Tq6xkbMYSkJguNyz0sXH3KO
	 NhGP6uoFK5X6kLUZfotTT3MotBvTRcosLXn0aIe/TtK3GWvusUaAa2kOWFBXZpCSkly0z
	 v61P/bxrbHCu9bagGC0gZSZEJmTgQNvCyT64NO+mDQTyYlm3ukhw6VRSw55//NiC3Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RQKksay9TwES2MpmnUsUJ6HwEC6EkZLVJpI3Ht8LpDY=;
	b=P6PJKy0eCUsrQGAUSOJYoNbY/AZ0tu582egiuLMjUO622njQAdnaElmCKi7ZuRp6nlPX
	 Jxq6a/gBc3HEZNV3PaD8p2NGa6+zIzjV3MNmjrHgTOdR5/FvhqfgkfcdkhwJCltX0wDUZ
	 Uplk3lvS3bheTb9ylSUdR/Qsy9YMcWiaeLY9FzkWno20qFvHgoTTin7/st9m7J4MhJ0jr
	 lK569angkqmR8iQ/1btZBiC+i2/JBKL8TLBeJ1HpgYmI+CPOc282dltbVUWI4iWZ2d11+
	 BhxoT3mwTPls8/+lOjpFwTJnbIH6O+zau5SVTflFt9afyaT2rl01p2CRqamQVYIWDxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NaLyBOG3;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80941606A320
	for <selinux@vger.kernel.org>; Thu, 24 Dec 2026 18:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80941606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NaLyBOG3
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-92110499585so32249966d6.0
        for <selinux@vger.kernel.org>; Thu, 24 Dec 2026 10:52:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798138359; x=1798743159; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RQKksay9TwES2MpmnUsUJ6HwEC6EkZLVJpI3Ht8LpDY=;
        b=NaLyBOG36OPOzXl3hv21SfShTMaPWfPIqxfHX2wLzdhl/FGzkG7RUdI2yHlqw5ADfo
         SRMk43aXqvCGfeifAwAzfWBiggt5dvDhs70Dzsl+pw2xlze+zrJE9wnwyB4axhRgTQGm
         OVl/anYd7vll6oMXQzmhfB7Zoh6xT7VHLbN/U4l3L0niDH6qQiEVLfUVL0nxKyZb/0Ot
         u1yz+rduEQmKKtzh+RmtGZWwA6gXM9FndtIIgupn9HAiPIJm78bLPclDCD9Gx33skVKm
         U/bJSInpDBryEnUqdgcU5MVMks3/ehhDKkpq4WEPfEHlnS9wKCpIYjM9Bd0ZJtOJRxDX
         6Svw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798138359; x=1798743159;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RQKksay9TwES2MpmnUsUJ6HwEC6EkZLVJpI3Ht8LpDY=;
        b=0W6Ahpedx+9IJHxA7a30JvllTYaqVCZqumyooif/6bQjNR/6ltgHQzHsvnvasmJ4KX
         BlYNoPvYMluCbosTikUyz69r+qQBTXmlNehze1dGTwoTv0O1EvGMB6sCmUkBQLDKwoZB
         uJykOfum7wvXS0Hu+boWnq2e9m84sPNP2gNeSpXNiRIM33qfN8EOaqdGCu99KJNbqVQG
         ZdGv/b77Wm2IbH3u8Z8loxo2IGMn4D7TtJ0zMWrNsI8VcNq7LilBbKLC0RAF/j/I0scP
         Iu/A7L2+6vvt5c5bI1MlEJVarpb4trSJ3zw5AESyuAab2XRAimvWkqryUpBEOeG2n5VM
         z6yg==
X-Forwarded-Encrypted: i=1; AL+hErEuzm6J5KWxY5KEdFEfL2lZtPWrrAfy5Vz3Hax+Qbkl2cgN/COvh+GaDf7dJfDDE+DBw202hQA3@vger.kernel.org
X-Gm-Message-State: AB4q+uHtVOIxxw6SBKA+tqjHyRmsuNLHsRPPuPph0486mCtlGoDYeiF8
	anJPxr6z6B4AUzWmuG4tjpOw8DlV1JkMlKsMd8/D1J7pX1sSx+Weeb50Wegedw==
X-Gm-Gg: AZFdTZc0dH36821RX5FbqyQBRd4/1vUH3gzOKW/I8wNj88cqhqgso3oLMv51yWatKlU
	Ji1tOnPZtnD5I+5+cUfoVxeL7+Ivypn8LDPMtjYoZbj3AD5spFdInB8uJO5q4XqpbEzd9hEbtMo
	pjEJisAph/XLsD4P4cY1enTKt4iPDLI35fhEfCFEShm93RFLN2N4g5OntFBkke0GSbpPtTt0p1Z
	vRRg1H+FijbiYOvuDFGSrIFOUdU16ONSieIDTAOXdvomU4g1XCjAOwzXs16y8x0hKVDuj/sgUQD
	XM5S836dSF44Ak6cBIVWYJr/dDH/ahdatMmzgYK/He5hUmaA4jOsoGii7u48L+a1clapZHEnD7k
	9Lmjypk5zOrfHHXTRDSIJMW7FyNyGG5NMMDtRL9vEGk3c+D0rIJCMahku3AzuRxsv/bLalPNn26
	GPiuj6CI39eBuCQbjdVHphiah2vs8P/H2KLmpD4Y6OXtJLpO0wd8swoCDV+BBNdyoeqAXL3Fz5T
	BvMum0OYJVxQPZpo2BNnRhbizlzMoBWEf+Ba/OThhH8BS6OMXGsLKeICTwvZYK2jG7cpKEG94QB
	kX4oDr2vJpAyCAWjhRODE0pniosjtLUh+5GjUWJ4mkkCzFK8VPjKGMWgQO5u/3DmvE4f4eF4bB1
	CAsQCbZC/Vvw6/NT3nWDTFSBT9WiZcdogzmR+BNgjZMYyn/bD595VA7jQmTBlJ5o/9aefBgDnp4
	pMKdyDM1aHrtvTQ1PkgR4wvde0LWqK2MtpqLsxWEeR/qg8PQ==
X-Received: by 2002:a05:6214:224d:b0:923:e168:5e46 with SMTP id 6a1803df08f44-9249fd368ffmr168798646d6.12.1798138359271;
        Thu, 24 Dec 2026 10:52:39 -0800 (PST)
Received: from ehlo.thunderbird.net (dyn-153-115-54.myactv.net. [24.153.115.54])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm66734416d6.31.2026.12.24.10.52.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 10:52:38 -0800 (PST)
Date: Thu, 24 Dec 2026 13:52:38 -0500
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: Simon Fairweather <simon@lime-technology.com>, selinux@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BRFC_PATCH_userspace_v3_2/2=5D_libsemanag?=
 =?US-ASCII?Q?e=3A_recover_interrupted_final_policy_rollback?=
User-Agent: Thunderbird for Android
In-Reply-To: <010101a2a7a85640-4ac9ef7a-16ea-45e1-9e8e-8eb5aa2b41e3-000000@us-west-2.amazonses.com>
References: <010101a2a363e495-c1807d65-d5cb-4364-bf4d-e4614b2b4c93-000000@us-west-2.amazonses.com> <010101a2a363ec6d-462fc9a2-e47a-4f00-9818-29dd291863b0-000000@us-west-2.amazonses.com> <010101a2a7a85640-4ac9ef7a-16ea-45e1-9e8e-8eb5aa2b41e3-000000@us-west-2.amazonses.com>
Message-ID: <422BA11A-3300-4357-A2B3-36972CF06326@gmail.com>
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
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 5:45 AM Simon Fairweather
<simon@lime-technology=2Ecom> wrote:
>
> Before replacing active or its final files, record the original
> active directory and which final paths existed=2E Keep hard links to
> existing policy files on their own filesystems=2E Leave the record and
> links in place when any step of rollback fails=2E
>
> Check for unfinished recovery under the transaction and active locks
> before copying active into the next sandbox=2E Restore the original
> files and remove paths that were absent=2E If the original active
> directory cannot be verified, stop and explain how to restore it
> without discarding the previous store=2E Keep ambiguous backup links=2E
> Only remove differing links after the commit or rollback is resolved=2E
>
> Tests fail restoration of an existing policy file, removal of a new
> local file-contexts file, and restoration of the active store=2E Fresh
> handles verify the loader inputs and file-context lookups=2E Also cover
> an absent original binary policy, with no old policy to reload=2E
>
> Signed-off-by: Simon Fairweather <simon@lime-technology=2Ecom>
> ---

Thanks, this covers what I asked for on v2=2E With a loader that rejects
the new policy, the final files are the originals again and the
original policy is reloaded, where main leaves the rejected policy
installed=2E I also killed a committing process before each
rename/link/unlink it makes and began a transaction from a fresh
process each time=2E Whenever recovery ran by itself the result was
consistent (final policy matches the active store, no backup links or
pending record left), and every refusal still had the original store
in previous=2E

Two things need to change before this can go in: the new test does not
build with the default flags, and a pending record locks the store
whenever policy cannot be reloaded=2E The remaining comments are about
cases where the store now refuses transactions that it could recover
by itself=2E Details inline=2E

> Fedora 44 aarch64 and native x86-64 passed the libsemanage test target
> and format checks=2E Each run passed 168 tests and 3,396 assertions=2E

With the default CFLAGS from the top-level Makefile the test target
fails to build for me:

regression/test_final_rollback=2Ec:35:5: error: no previous prototype for =
'__wrap_rename' [-Werror=3Dmissing-prototypes]
regression/test_final_rollback=2Ec:48:5: error: no previous prototype for =
'__wrap_unlink' [-Werror=3Dmissing-prototypes]

See below at the test=2E With that fixed I get the same 168 tests and
3,396 assertions, the new test passes (also under ASan/UBSan), and
the format check is clean=2E

> diff --git a/libsemanage/src/direct_api=2Ec b/libsemanage/src/direct_api=
=2Ec
> index e87c05dff=2E=2Efcbaa1e3b 100644
> --- a/libsemanage/src/direct_api=2Ec
> +++ b/libsemanage/src/direct_api=2Ec
> @@ -471,6 +471,8 @@ static int semanage_direct_begintrans(semanage_handl=
e_t *sh)
>  	if (semanage_get_trans_lock(sh) < 0) {
>  		return -1;
>  	}
> +	if (semanage_recover_final(sh) < 0)
> +		goto err_unlock;

semanage_begin_transaction() now takes the active lock and can run
load_policy=2E Please say so in the commit message=2E

> diff --git a/libsemanage/src/semanage_store=2Ec b/libsemanage/src/semana=
ge_store=2Ec
> index ee018e506=2E=2E8ab9adec9 100644
> --- a/libsemanage/src/semanage_store=2Ec
> +++ b/libsemanage/src/semanage_store=2Ec
> +static int semanage_move_store(semanage_handle_t *sh, const char *src,
> +			       const char *dst,
> +			       struct semanage_final_recovery *recovery)
> +{
> +	int status =3D rename(src, dst);
> +
> +	if (status =3D=3D 0 || errno !=3D EXDEV)
> +		return status;
> +
> +	/* A copy-and-remove fallback can change the store without changing
> +	 * the original directory inode=2E Record that it cannot prove recover=
y
> +	 * before entering that non-atomic path=2E */
> +	recovery->inode =3D 0;
> +	if (semanage_write_recovery(recovery) < 0)
> +		return -1;
> +	return semanage_rename(sh, src, dst);
> +}

I made the store renames return EXDEV (with a preload, not a real
overlay) to get here=2E A commit that succeeds is fine=2E A commit whose
load is rejected rolls the store and the final files back correctly,
but with the inode zeroed semanage_is_original_active() fails in
semanage_commit_sandbox(), so the restored policy is not reloaded and
the record stays=2E Every later transaction is then refused, and the
message tells the admin to restore a backup although nothing is wrong
on disk=2E

The process that has just completed both moves knows that they
succeeded=2E Only a later process needs proof from the record=2E Please
let the committing process finish its own rollback in this case=2E

> +static bool
> +semanage_is_original_active(const struct semanage_final_recovery *recov=
ery)
> +{
> +	struct stat sb;
> +	const char *active =3D semanage_path(SEMANAGE_ACTIVE, SEMANAGE_TOPLEVE=
L);
> +
> +	return recovery->inode && stat(active, &sb) =3D=3D 0 &&
> +	       (uintmax_t)sb=2Est_dev =3D=3D recovery->device &&
> +	       (uintmax_t)sb=2Est_ino =3D=3D recovery->inode;
> +}

st_dev is not stable across reboots on a number of setups (anonymous
devices for btrfs subvolumes and NFS, dm and NVMe minors that are
assigned in activation or probe order), and a reboot after an
interrupted commit is the main case for the record=2E I have not
reproduced that with a real reboot; I changed the device number in a
pending record by hand=2E Recovery was then refused although active was
the original directory, and the advice in the message does not apply
because there is nothing to move=2E

Could you compare the inode only, or compare against the store root's
current device rather than a saved number? Recording commit_num would
be another way to identify the original: the rejected store has the
next number, and it would survive a reboot and the copy fallback above=2E

> +static void semanage_recovery_error(semanage_handle_t *sh)
> +{
> +	int errsv =3D errno;
> +
> +	errno =3D 0;
> +	ERR(sh,
> +	    "Incomplete policy transaction recorded in %s=2E "
> +	    "Preserve this record, the final policy backups and the active and=
 previous stores=2E "
> +	    "If active was not restored, move the rejected active directory as=
ide and "
> +	    "restore the original directory from previous, then retry a transa=
ction=2E "
> +	    "If the original cannot be identified, restore a known good backup=
 of the "
> +	    "active store and final policy files before moving the recovery re=
cord and "
> +	    "its backup links aside=2E",
> +	    semanage_files[SEMANAGE_RECOVERY]);
> +	errno =3D errsv;
> +}

This one text is printed for every refusal=2E In the cases in this mail
where everything is already restored (no reload possible, copy
fallback, device mismatch), moving directories or restoring a backup
is the wrong advice=2E Please say which condition was hit, and give the
paths of the active and previous directories and the name pattern of
the links instead of "the final policy backups"=2E A short description
of the record and the links in a man page (semanage=2Econf=2E5 or
semodule=2E8) would help an admin who finds them=2E

> +int semanage_recover_final(semanage_handle_t *sh)
> +{
> +	struct semanage_final_recovery recovery;
> +	int pending, resolved, status =3D -1;
> +
> +	if (semanage_get_active_lock(sh) < 0)
> +		return -1;
> +	pending =3D semanage_read_recovery(SEMANAGE_RECOVERY, &recovery);
> +	if (pending < 0)
> +		goto refused;
> +	if (pending) {
> +		bool reload =3D recovery=2Ereload &&
> +			      recovery=2Efiles[SEMANAGE_KERNEL] !=3D
> +				      SEMANAGE_FINAL_ABSENT;
> +
> +		if (!semanage_is_original_active(&recovery))
> +			goto refused;

A process killed anywhere between the rename of the sandbox to active
and the rename of the record to =2Edone ends up here, and that window
includes the whole policy load=2E Every later transaction is refused
until someone moves the directories by hand=2E I followed the message
(move active aside, move previous to active) at three points in that
window, including after a completed load, and the next transaction
did restore the final files and reload the original, so the procedure
works=2E

On main the next transaction simply proceeds from the new store, so
this is a new way for an interrupted commit to leave the store
unusable until it is repaired manually=2E setsebool -P has no signal
handlers, so Ctrl-C at the wrong moment is enough=2E

At each point I looked at, previous was the directory named in the
record=2E Both locks are held here, so could this function do the two
renames itself when previous matches, and refuse only when neither
active nor previous does? I did write "recover or refuse", and
refusing is right when the original cannot be identified, but here it
can=2E

> +		if (reload && semanage_should_reload(sh) !=3D 1) {
> +			ERR(sh,
> +			    "Recovery requires a reload of the active policy store=2E "
> +			    "Retry with policy reload enabled=2E");
> +			goto refused;
> +		}
> +		if (semanage_restore_final(sh, &recovery) < 0 ||
> +		    semanage_sync_final_dirs(&recovery) < 0)
> +			goto refused;
> +		if (reload && semanage_reload_policy(sh) !=3D 0)
> +			goto refused;

This makes every later transaction depend on being able to load policy=2E

I killed a commit before it renamed active, so nothing on disk had
changed=2E A transaction with reload disabled (what semodule -n,
semanage -N and setsebool -N do) was then refused with the message
above=2E So was one from an unmodified handle on a system with SELinux
disabled, since do_reload defaults to is_selinux_enabled() > 0=2E That
is the selinux=3D0 boot, rescue image or chroot from which one would
normally repair a system after a bad commit, and package scriptlets
that use semodule -n are refused too=2E

I also used a loader that fails for every policy=2E The commit failed,
the store and all final files were restored, the reload of the
restored policy failed as well, and the record stayed=2E After that
every transaction was refused, with or without reload=2E On main the
next transaction with reload disabled succeeds=2E

Please don't refuse here=2E When the handle will not reload, restore
the files, resolve the record and warn that the loaded policy may
differ from the installed one=2E That also gives a way out when the
loader keeps failing=2E

The ERR() above runs with errno left over from an earlier call, so
the default handler appends an unrelated "(No such file or
directory)=2E" to it=2E

> @@ -2144,8 +2566,9 @@ static int semanage_commit_sandbox(semanage_handle=
_t *sh)
>  		goto cleanup;
>  	}
>
> -	if (semanage_rename(sh, active, backup) =3D=3D -1) {
> +	if (semanage_move_store(sh, active, backup, &recovery) =3D=3D -1) {
>  		ERR(sh, "Error while renaming %s to %s=2E", active, backup);
> +		semanage_recovery_error(sh);

Nit: this call and the next one test =3D=3D -1, the three further down
test < 0=2E In its copy fallback semanage_rename() can return -2 to -4
from semanage_remove_directory(), which passes as success here=2E That
predates your patch, but please use < 0 while you are changing the
lines=2E

> diff --git a/libsemanage/tests/regression/test_final_rollback=2Ec b/libs=
emanage/tests/regression/test_final_rollback=2Ec
> new file mode 100644
> index 000000000=2E=2Ea98209baa
> --- /dev/null
> +++ b/libsemanage/tests/regression/test_final_rollback=2Ec
> +extern int __real_rename(const char *src, const char *dst);
> +extern int __real_unlink(const char *path);
> +
> +int __wrap_rename(const char *src, const char *dst)
> +{

This is the build failure mentioned at the top=2E Please declare
__wrap_rename() and __wrap_unlink() before defining them, as
test_genhomedircon_user_home=2Ec does for its wrapper=2E

Please also add tests for the cases above: recovery with reload
disabled, and a record left by a process that died without rolling
anything back itself=2E

Have you run this against the real store on an enforcing
system?
