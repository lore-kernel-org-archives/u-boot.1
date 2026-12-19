Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D955C606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 15:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=n1pypbyK;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=bxNPB47b
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A4FE860638;
	Sat, 19 Dec 2026 15:22:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DMLGYnuFtzJR; Sat, 19 Dec 2026 15:22:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EED7360664
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797693750;
	b=Kx7ZWMJow+cbxCkFdYCyTQlCj1BGd/+rbw7F4oz0W64zI8L/iWV31smZpcAv97+FAErp
	 H9wdoSY3K+zQkS+3Ek2AH/e/gvwwxc78vnf2rm3DeRXteI8DRL9cq4Gon/GYWzSy+OQ26
	 EYkBIQyqMH2dTNHN9zsC7HbJBD6rR5vDpVk+nlUQbhMa5/WqeUiimJkAZyapDqZkjPEPl
	 Bc7py1wS7u0TbGJQCJAY/Q6Oakjmk3egC/Z8mMmA2ODH/Ft4YPGgcoTjV/kJo/BTFA+FX
	 DFZRQMOHtFtLIRUVvi8lzcIHdLJSlNAl6EgglUZFlh0rndFbwXHwnGLxN076CWxUJ1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797693750;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=Gc4/bQiIpxMPt+21eHeBZ59ROggD2ufrIfxb1pZwHiM=;
	b=rxJ9TMXi1qzvVlEORVN/shVVH86jgxPPWqgAVqESgCujpri+zHnY8zew86yi+qvSxZr9
	 EFOA4tGBtoGr+fmCrHXhxMtEC7wh963ZKHc2pBOOLN19izqBbFCDYzD+hdwdelfjSeTsz
	 dBTsRzNn9vt64NPzopWZKRVxhgkTiSp5o0Nu/Wf8NBrovgX7+bQgSWwwtnaKNJEhLoHNv
	 J33RpUZoRj9rtgFPa2h2nv8E3Iy+bnGpeOQ+q+Zacff6D4XW5ZQAX8cAJJLC27nIcRH2/
	 MJ1kDctnEnDmtZv8jAtCSog3spEna8aEnXymwAnUY+Mh8NGFVhiWxXaIdrazNs49D2w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=bxNPB47b;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797693750;
	bh=Gc4/bQiIpxMPt+21eHeBZ59ROggD2ufrIfxb1pZwHiM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=n1pypbyKEzocjlB2L4/HKEakhqiVtDw9w1xLTOkSbvEyBfLCoxCBTVGTK2N0slex/
	 uxeA5GOH18pKwBo9R/2aLkO90iB/qV2G+SSr6jBlZhyFFwgN3oJsAs95Okl+WAk8FS
	 pcWNeRoyCd/wmZ7czeq9sXDZQufCJA9nZbndJlbfPqDVr9iTCh7VDeg7UsAoZ+zzR1
	 YGNu9HN8Y4OQXI/vjXGHNHzM9aquj2/Q2H7ITYkBtTSkic8Yvjur+nCmfoGQYaiKUM
	 l4cVKjOM/CMAu8Xp0bXUDHJiG0ezPGBwfWcq21sn964aEzJRdiuyU7ZE7l4zmhTfzv
	 +pA3Tk2p5Ra+g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EED7360664;
	Sat, 19 Dec 2026 15:22:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id F13756C
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 15:22:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E339460664
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 15:22:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pin45MG7Ig8U for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 15:22:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3762F60638
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c32"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c32; helo=mail-oo1-xc32.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=bxNPB47b
Received: from mail-oo1-xc32.google.com (mail-oo1-xc32.google.com
 [IPv6:2607:f8b0:4864:20::c32])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3762F60638
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 15:22:27 +0000 (UTC)
Received: by mail-oo1-xc32.google.com with SMTP id
 006d021491bc7-72fdbc0d8f7so136936eaf.2
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 07:22:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797693747; x=1798298547;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Gc4/bQiIpxMPt+21eHeBZ59ROggD2ufrIfxb1pZwHiM=;
 b=bxNPB47bJAWyCtTHM/CUjcG7/PA6KpxrQkXbI0Vk7My/92Fa6og5NkbhkdCL0L+Gbk
 NMgax1aiOIta+zv/7P9ha/AXlv5C4ATyEkPgz11reFDESw2gXDKF5WgoVJQg6bhdqX1g
 jVHgazOS6a05aRtHVV+UA0vlcL1e9iHBp8YVQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797693747; x=1798298547;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Gc4/bQiIpxMPt+21eHeBZ59ROggD2ufrIfxb1pZwHiM=;
 b=f785b+3pUJuzKPR0xQAd8L7jc9hjR2GnYMW/y1XzZIqYrs+CYhtm8JeGaqFJPlBnm5
 yWG0W9bZs+LXsPI7/P6nV2fSE9DfUQKXtF28IS/vBWaWVHAxbPpWT0ilxbrl10xgbHvh
 l0uN70qUAPsk3v+dNPkUILk65j9jxvXwxFA2VRe7rZRCIz+NCJfsnwKFnl6AGez5W7mW
 Nobs/AyYKbkv2IXNHAqphvxdN7seoxESHvCNe5ty+SYjlMreZ+DQPODcdELuPBX2D3cW
 W2kQcAqlRR/shAQFPcukWMU291eKi+Ttcv1VB0u5ara7IwuW69CKMBgQV1YHMVXhUC2s
 /nyQ==
X-Gm-Message-State: AB4q+uHExkoVURtjQRn5/0hE+RZjx4f07qB8cML5WaNbA7IKSzz7zeAT
 iTksPeMViTUnsPEi6FiTjI4/j4k9dsqalu1CAoV9yHTfr+zg/HGcHiCvmNudqrAooIykQNL7LHV
 2CPl4Xi9a37gi
X-Gm-Gg: AZFdTZfNTaY9CY+w5iVpFb5S7wfvvtQk8FlXJCKnOaBr0eFQdM3JzqPQc5jGc9c/sb7
 eSJOmyg3mqfHXstLu4Jgu2+mcYElEQo/cpYnJ8S/bjwAgAxFnKuiTo1n56vmYpvVjoc+tqgHBOO
 Lgof1ULvwHz739GKl93DmMGCc3K+6OvepyKLLDkycKJyjqKDDpnTWezG1Azjo+QEtOS35ydfrFm
 AxNaBK1s7Ldq6OzJks2+vyLaTxWXiyMvdeSYxaT4WIaLLBh1uYI/BoJ1JSvd2jii0rG5DMfIOR8
 iHsylq3yNnvvau4DY76c8H1WgZoCP+9pf7DBs1rb+OJmYlwxNjs5k2bjvPYEux0N9szoP4LzeXA
 +ItLCMKYNyoFwhbsAHAaJHBKaNPoMPPO6ug++3fePDyk2szHhtJPl78dnGUqEPqh36ztOpnax+l
 NFsy8k8mvw04I0dSfHMYYCAd7OeCGtvFEok+l6mGLDowTjuwwe5180/5Ym/QmSaQzU3h4e2CQES
 9BKU9Nu2nrkr/c+ppWdBUMa/QcqYjj2ba3WPNDD81QOmCD87Fp7BEFClg3N7k4Je9IgJ4SbhXU/
 stghDRE2SzWyYwzfilUgl/H78dFdEqhQDmvojblVp6BP7i0uhUSEmNufNtpGpNnZwpOLb8dWqaF
 88YR1FG8+JkB90jci39LmEfuzUFTBZitlInmZa5aN8LgkrVpGGZodzyKSuOnLP99HuFLEoh+v3Y
 iFe5D0o9bDHHWlvjnn0yJt1FcX/xIbyTHbeO9tD7mOt8/+M/yo0Cll
X-Received: by 2002:a05:6820:f028:b0:730:fc8:bee8 with SMTP id
 006d021491bc7-7300fe744a7mr637826eaf.38.1797693746863; 
 Sat, 19 Dec 2026 07:22:26 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-5120b71c487sm2008850fac.15.2026.12.19.07.22.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 07:22:26 -0800 (PST)
Date: Sat, 19 Dec 2026 09:22:24 -0600
From: Tom Rini <trini@konsulko.com>
To: Aristo Chen <aristo.chen@canonical.com>
Cc: u-boot@lists.u-boot-project.org
Subject: Re: [PATCH v1 0/4] cmd: pstore: handle the dump records as Linux does
Message-ID: <20261219152224.GB3263933@bill-the-cat>
References: <20261128074801.11306-1-aristo.chen@canonical.com>
 <20261217221928.GA1236623@bill-the-cat>
 <20261217223612.GI3263933@bill-the-cat>
 <20261218072806.869652-1-aristo.chen@canonical.com>
 <20261218161612.GM3263933@bill-the-cat>
 <20261219114117.2336269-1-aristo.chen@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="IWgXwboYqoI+UPmh"
Content-Disposition: inline
In-Reply-To: <20261219114117.2336269-1-aristo.chen@canonical.com>
X-Clacks-Overhead: GNU Terry Pratchett
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--IWgXwboYqoI+UPmh
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 11:41:17AM +0000, Aristo Chen wrote:
> Hi Tom,
>=20
> On Fri, Dec 18, 2026 at 10:16:12AM -0600, Tom Rini wrote:
> > On Fri, Dec 18, 2026 at 07:28:06AM +0000, Aristo Chen wrote:
>=20
> [...]
>=20
> > > The same limit gives the same timeout on my x86 machine.
> >
> > Ah, OK, thanks. And I wonder if there's not something to do to speed up
> > the graphics? The CI runners aren't M4-speed, but that does seem slower
> > than expected.
>=20
> There is. On my x86 machine, most of the time goes into copying the
> frame buffer again and again, and little into drawing the text. With
> CONFIG_VIDEO_COPY, which sandbox enables and sandbox64 does not,
> video_sync() copies the damaged area to the copy framebuffer on every
> call, but it only clears the damage when the sync is not rate limited.
> So within the 300 ms of CONFIG_VIDEO_SYNC_MS the damaged area only
> grows, and once the console has scrolled, each character that pstore
> display prints with putc() copies nearly the whole frame buffer again,
> which is 2 MiB.
>=20
> It came with 70dfd674782a ("video: Use VIDEO_DAMAGE for VIDEO_COPY"), in
> v2025.07. On my x86 machine, "pstore display" of the three sample
> records of test_pstore.py takes 0.26 s to 0.39 s on the commit before
> it, 3.4 s to 3.8 s on it and 3.4 s to 4.0 s on main.
>=20
> With a second bounding box for what is not copied yet, it takes 0.20 s
> to 0.25 s. The four in-tree tests of my last mail, again on the M4 with
> the container limited to half a CPU, in the CI image of next:
>=20
>                                            main   with the change
>   test_pstore_display_all_records       12.98 s            0.39 s
>   test_pstore_display_one_record         4.80 s            0.19 s
>   test_pstore_cut_dump_header            4.41 s            0.21 s
>   test_pstore_zone_layout               19.12 s            0.69 s
>=20
> I will send the change as a separate patch, as it is not tied to this
> series.

Thanks a lot for digging in to this more!

--=20
Tom

--IWgXwboYqoI+UPmh
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayahLwAKCRAr4qD1Cr/k
CmbgAP9LvSkcZ505pFDJI+sswQ1/xSwfCFpJ5mano1JyTYzBwAD/YtBg7rJm0/j0
Gd8rOkxsMaZGvTmA8uT1n9+gUB83LAI=
=O4My
-----END PGP SIGNATURE-----

--IWgXwboYqoI+UPmh--
