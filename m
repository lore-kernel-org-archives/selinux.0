Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797262736;
	b=hxN7V5JIX93yRNVwLhd4JJLuPw/FghRhD4J1Bpfv/O+4AEZaPENEynwK1UTMOrf1JBPH
	 T8PYtz5D2IOf/lv4PrI5vZy64S8YAIMuRndszluP7jhtvM1I+0KWLP3rA5Hho8QmdKbBZ
	 pnqXePL/hsw1B+PFr/j+O4pV94p61XvelBWYERXOSXWQRmrZXregqx0nPX6NLl+8UQpYh
	 OD+wbIsGjO+/cUikJgJE8jUfyOPNZ2s1RNLbPMz5QLHMItP1t+rrDMlHvq1IAxr2v2Xej
	 3hbDHmRKWNQMMOOmAnjMwol4NsYzMhU3Uvlq+ZEFP/a6mdkQZaUuwbFM4RdFnN9cYDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=XuN1rQVh7vOHzimdrh5SvJZ6Qd5QbIB+4mUAWVOPI1U=;
	b=3q3/WSiym5SDsZJxD4px8U8VRIngB2LEAUi0L6soaqtHhpRBHy7a/NwMcSGgWdEKyY7c
	 MHyxaolomkK1UXisLKhn+KPko9/olQenxIQrs2xfE/hxCYB/fh/GgJKGVxVtxtUtLOizj
	 M+Dj6MSBWo25hVUprTqtCTA9hS27e+KeR/f5VnZ4B+pWSadtbqzAaW0WSQzT8AtAyDwRI
	 Gq7iPHWfybJaW3v3GzbhufRUBdT5F6WkevZ4T1iyI/6sbd/h2OTy9LBejSfV69V/n2tJU
	 OhvO1cFL3Jy9RUJbw7YG0uN6b0j4KQevUwnRleHwytbHUz/I7Ff2jSqc5bJhjxzMezg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9INFA7G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6257F606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 15:38:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6257F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9INFA7G
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b5f67966adso31000157b3.3
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 07:38:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797262735; cv=none;
        d=google.com; s=arc-20260327;
        b=IIr2aoRv1pOzicHvx4j6X+k1W8hofQPk2XgjdL0OpMC1JBgfQInnsFbOzNJHS5vrNl
         t6w17UoN63J+otat3QuRxsdahylsIFquBvfhu98VWreLxm/JyQUlSFM+yL6FZbuQf/6H
         sJyndlfzSGBf5aGBDoRpfNup3Fv3gqCUdxhYKErzgpHLHfz/18tl77FJmMgaCid48quq
         bjJjOAEEGtIgEeLCd8Ytk3I3XIB+81Snoz9Cf/WuVPTJjaKCUisFsIpKwRFNkW98FYYz
         N6qiyV2ogFo0IuhTt669n+YXPQUxdPOc4Y+g7m4AtXlD+k7u/Tfi3G6XacItkbcoh9+P
         Baow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XuN1rQVh7vOHzimdrh5SvJZ6Qd5QbIB+4mUAWVOPI1U=;
        fh=VWwbX+H1Sc8ilbX5LEN836EN17/lKaPP6kwZv2JuZcs=;
        b=f2dVbHPQlocvEIWTYjv7ug0WVoqQzguNqKPe77XTCyTm0qoECN2bV7zwisegBoV70K
         tV0FnZfXWBJ/BQfmA2O3TDyIXvAOdjBT89nQ0RC6je+8yTDNF+jKZ5RpFtq/1/qCkDYE
         aCdm95pbtbVu55VCD2vodPfoIBoAHBSWkTB+TbfEUNjGKS6vUaMjsRb2t3kG3N1PFDpW
         tZ1mM8Zyq2j9gb59Hmf6ZPKGMAW3XRQyRVDtJhJvARrunWJHye7W4p1A2NdcCtwPAsPr
         /akqfZz1O54kWr1649oebx1AiEEd8jL6c4UgvhZHZHeKDve42VktM0VYGUb+eIGwS2NM
         ACZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797262735; x=1797867535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XuN1rQVh7vOHzimdrh5SvJZ6Qd5QbIB+4mUAWVOPI1U=;
        b=L9INFA7GD1EhOmuvFnnWXQiWKW5erhWRObWInnhSBXu99NqVXLx4JCci5RjyAeemVq
         W3mgXadv+iYByz8mbEebut5scVLcY8ZXruvM4tbyNZhKNSUMlN0k0lUCsDbCJmONtJrs
         0yroqy/85bRnIKc+EbNVHGiGY31ixoapmgT0dgVFU6pM38Rf/oQZYeioKmkUlNrC4kIL
         2MNUFgBiZR/pgjGiClGSq4u8fJkRGl2NJajGQwmmeAdeas2YDu1exlZ/kN9tMN2QSHss
         9RFSguJTUdGDdpzF9B78sl0BodPnX8wzTqmExIIZxuC+6XwaCyBzLELPyvr2cPnPLqxS
         Ov+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262735; x=1797867535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XuN1rQVh7vOHzimdrh5SvJZ6Qd5QbIB+4mUAWVOPI1U=;
        b=GGXD/1N3+MII2KktiyLlUNHYiVD759+rGZ/3IZvd7Z0h6brlVgPkY3PBuULxvuDqSP
         RJFg+qguulSYJvVRTL8ec1jIwe+Wyr9McMT7YKTBEm+bpsx3uS9uISPeQ5NaViVVcaOK
         b/CIK2vz39qfE2hjG2H7xYCxMX7WP2EogREuO+ojufsuYIJfRGQp2CcAoDZ7R6nV4rTJ
         oyidaz7nbdc9glRq0Ie/QcKQaBfnD/1Mhq1SYgL1nuqRdWbZ2PYgiaBAKhFv273Sz5VP
         2gkWPAr0Jpcqg1ApGAMg/Mu3xjsTCqEbInwQemv0uAzZVY7Dvyjx9fruLj80sF9LcJ5P
         zqcQ==
X-Gm-Message-State: AB4q+uFZLSC+dsK+GECrrDXl9VAcsZ2m+fFaSfM9QwzN/tehE6ujz4nw
	/f+boUSKbRtNG3ukER8ADVtHkCfB7/pp+lMSfZw5KsbN+wCFzm0rE5LOULdr3mRg7jeBczrJChO
	Xbx1xa6T/dU+vXskqT+Y8B54PA8MHu+0vUvCQO4o=
X-Gm-Gg: AZFdTZf6S+1Mq9/QwkPXbYEozhwqhx9DrYTcWznhCzjtC5p68Kb+rebDetjhQyr7Fxa
	2KyZS52uaIK6Y2WZnDqn/xAgV8fksrpanW7rw2pzM97QMs00BsocP4UIMiJ8s4mhxG/YujqenPj
	Y7W5G+VTiM+X9w3CiW4pKf4s2Ge/cGb8mcYxR40SdOf5bE5tWJSJuNNWTg0XcvlavK8V64AFoTr
	0GTa+6SatbLXsojDeWWOFLAN6CxJv8ONJSMxmFy6NmvvDrU9gpBLAMiKqgdk4H9FkDllWON6qU3
	4npZ8C8MEbOSpteafLggtm/6klynSCnr1xjSeM3TecqCUJCO7BpedauLJ+hBSaBc0+hh1dP9xmB
	6iP4nnFKcB19k6xPWpb2PVafdMyr1J6641+9xRPgm7xIPQA8m0HaO/Yo8821GxNdNqKbUjURQwX
	ja7zgCXSCYT1MhXgB/4LynWyIOdPjTX6NRGvAo+hkQyxuVEVA2zf1XV2SOMtcyLrlC34Xt43uSk
	DwU518v
X-Received: by 2002:a05:690c:6:b0:8b5:9429:f0cb with SMTP id
 00721157ae682-8b77779f358mr35414227b3.11.1797262735244; Mon, 14 Dec 2026
 07:38:55 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pjdecbjvq0r.fsf@plautrba-thinkpadp16vgen1.rmtcz.csb>
In-Reply-To: <pjdecbjvq0r.fsf@plautrba-thinkpadp16vgen1.rmtcz.csb>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 14 Dec 2026 10:38:44 -0500
X-Gm-Features: Aa3M54oX_6lFk-012yGWCuYo4Qq12ylr7zYsexh1-QFo8PYxs1PJjCu3SdlMsKc
Message-ID: <CAEjxPJ5qnvY=2tVey1Mj2J6T3sFfOhE9k2oc-DMqKhswbweLwg@mail.gmail.com>
Subject: Re: ANN: SELinux userspace 3.12.1
To: Petr Lautrbach <lautrbach@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 10:33=E2=80=AFAM Petr Lautrbach <lautrbach@redhat.c=
om> wrote:
>
> Hello!
>
> The 3.12.1 release for the SELinux userspace is now available at:
>
> https://github.com/SELinuxProject/selinux/wiki/Releases
>
> https://github.com/SELinuxProject/selinux/releases/tag/v3.12.1
>
> This is an async security and bugfix release.
>
> I signed all tarballs using my gpg key, see .asc files.
> You can download the public key from
> https://github.com/bachradsusi.gpg
>
> A big thanks to Stephen Smalley for all the hard work!
>
> User-visible changes since 3.12.1
> ---------------------------------
>
> - Fixes for type aliases, tunables, and abstract blocks in libsepol, chec=
kmodule, and
> checkpolicy that previously prevented compiling Fedora policy
> - Fixes for libsemanage's layered/ro store support
>
> Security/hardening changes
> --------------------------
>
> - Fixes for mcstrans, sepolgen, sepolicy, setfiles, newrole, seunshare,
> the dbus org.selinux service, restorecond, libselinux, gui, and chcat

Security advisories fixed by this release can be found via:
https://github.com/SELinuxProject/selinux/security/advisories?query=3D3.12.=
1

>
> Shortlog of the changes since 3.12.1 release
> --------------------------------------------
> Petr Lautrbach (1):
>       Update VERSIONs to 3.12.1 for release.
>
> Stephen Smalley (67):
>       seunshare: abort the rsync file list on a directory read error
>       sandbox.8: document -Y and the -X/-Y combination
>       libsepol,checkpolicy: do not count a typealias as a declaration of =
its type
>       libsepol,checkpolicy: preserve the identity of required type aliase=
s
>       libsepol: omit aliases declared in disabled blocks
>       libsepol: use the alias declaration predicate during expansion
>       checkmodule: document rebuilding affected binary alias modules
>       libsepol: keep a promoted scope declaration last
>       libsepol/tests: exercise scope promotion in a binary module
>       libsepol: preserve base alias identity in module requirements
>       mcstrans: account only for categories handled by a modifier word
>       mcstrans: cache only canonical raw levels from client requests
>       mcstrans: cache computed translations only in the requested directi=
on
>       sepolgen: test BADTCLASS where a second BADSCON test stood
>       sepolgen: validate audit operands emitted as policy identifiers
>       sepolicy: print audit records to audit2allow without expansion
>       python/sepolicy: run nm without a shell in gen_symbols()
>       sepolicy: keep relabel paths literal in generated scripts
>       sepolicy: render file-context template fields in one pass
>       policycoreutils/setfiles: take names read with -0 -f literally
>       newrole: send the failed USER_ROLE_CHANGE audit record before writi=
ng the error message to the caller's stderr
>       newrole: keep the saved tty contexts raw in relabel_tty() and resto=
re_tty_label() so restoring the label needs no mcstransd
>       seunshare: stop forwarding signals before reaping the sandbox
>       sandbox/seunshare: bind the -h home directory with MS_REC and clear=
 the unbindable mark in the new namespace so no mount below it is left out
>       sandbox/seunshare: give the caller access to the runtime tmpdir wit=
h a POSIX ACL entry for its UID instead of through the caller's group
>       dbus: reopen the file contexts for every restorecon request in seli=
nux_server.py so labels follow the installed policy
>       restorecond: rescan the watch list on IN_Q_OVERFLOW in watch(), and=
 make watch_list_add() watch a directory before scanning it
>       restorecond: install a libselinux log callback that escapes control=
 characters in messages written to stderr
>       libselinux: load customizable_types before the restorecon walk and =
fail the relabel instead of resetting the label when the list cannot be rea=
d
>       libselinux: keep later exclusions when one exclude path is missing =
in selinux_restorecon_set_exclude_list()
>       libselinux: make selinux_check_access() name lookups atomic
>       libselinux: accept logins/<user> entries without a range in getseus=
er() instead of silently falling back to seusers
>       mcstrans: accept a modifier word in compute_raw_from_trans() only a=
t a word boundary and fail instead of dropping text it cannot split
>       mcstrans: end a category range at the last set category in mls_leve=
l_to_string() and mls_compute_string_len() instead of at the next visited e=
bitmap bit
>       mcstrans: do not cache the upper half of a range in untrans_context=
() when it contains '-', so it cannot shadow that text as a whole range
>       python/chcat: pass "--" to chcon before the file names so a name st=
arting with '-' is labelled as a file, not parsed as a chcon option
>       python/sepolicy: make gui browse_for_files() reset the shared file =
chooser's Import/Export mode, action and title so Browse never imports or e=
xports
>       libselinux: avc_audit() passes scontext/tcontext/tclass/permissive =
to the log callback directly instead of appending them to the full 1024-byt=
e buffer
>       libselinux: bound the supplemental AVC text in the log format
>       python/audit2allow: open the -i log with newline=3D'\n' so a carria=
ge return inside an audit record no longer starts a new record
>       python/sepolgen: do not use interfaces when generating dontaudit ru=
les, so audit2allow -D -R emits dontaudit rules, not allowing calls
>       Revert "libselinux: bound the supplemental AVC text in the log form=
at"
>       Revert "libselinux: avc_audit() passes scontext/tcontext/tclass/per=
missive to the log callback directly instead of appending them to the full =
1024-byte buffer"
>       Revert "libselinux: load customizable_types before the restorecon w=
alk and fail the relabel instead of resetting the label when the list canno=
t be read"
>       python/sepolicy: put the relabel_files macro after the spec header =
again and do not leave an empty spec on error
>       newrole: omit the rejected context from the failure audit
>       newrole.1: document terminal sharing and TIOCSTI input queuing
>       chcat: start chcat -l from the login mapping in effect
>       chcat: check login ranges before applying category changes
>       restorecond: read whole inotify events in the user instance
>       libselinux: clear the AVC lock pointers when the locks are freed
>       libselinux: report status events since selinux_status_open()
>       libselinux: preserve open status on AVC initialization failure
>       libsemanage: tell the CIL cache of a read-only module from a local =
module
>       libsemanage: distinguish incomplete writable HLL modules from cache=
s
>       libsemanage: validate writable module metadata before extraction
>       libsemanage: read policy records from a read-only store
>       libsemanage: stop policy record lookup on store open errors
>       libsemanage: test layered policy record lookup after an open error
>       libsemanage: skip a ro-store-root that is the writable store
>       libsemanage: recheck fallback identity when creating a store
>       libsemanage: test fallback filtering on new writable stores
>       libsepol/cil: mark sub-blocks below an abstract block as abstract
>       libsepol: keep tunable rules on their conditional when expanding
>       libsepol: handle selected tunable rules as unconditional rules
>       libsepol: test binary tunable assertions in both expansion modes
>       libsepol: own extended permissions for expanded neverallow entries
>
>
