Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E835606A31A
	for <u-boot@archiver.kernel.org>; Sun, 27 Dec 2026 10:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EmcvidR0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lQKYV8Hm
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CBCFA605ED;
	Sun, 27 Dec 2026 10:39:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EGZvEfjYxd3m; Sun, 27 Dec 2026 10:39:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E4DF5605DF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798367946;
	b=aBCMev4K1xroyGp8n3nFx9YVaeadVFkcdCkDsUjQaamY05oyXTg/n/kgBB7xwq4wUqDs
	 6A+IjCKbwmtw/IbNYcpDpA0AkW185NZbPDwT+KsFI1uSEZWiDoqDdV372gnmfrbiY+069
	 KtPwYL/oA6i5ypeiRmZs0C4BimMtdNUDYETk+DCo2aDBDsT97/KcNnDP5pc9pXy46V2LJ
	 Czoqe8oZv9MdcRTuQApYKbddbaL9hJgQBYyNAaBfKIeHDy7fedqAqL+vmE6R8I8GSklbJ
	 2cg7t8HLduA0MwFae8xQ3mNYcruI2Uh8QUPMbCTFUihOZeViEzZ2BPuQUw4Nqiku9gw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798367946;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=+Zs9SCOposWeHkTbZRBWpIGf2HqAxuiW79q9wqIHoPo=;
	b=A4iKryZCMcTKmYzrfGgeQP/kZOtzDiI66N8q7SS1CZAAIAv3qC1l44VMqv19J9QM+qKF
	 8E8EH2FuzihEVb4TMnMhTFEzHPhuYaPgSrrEpqOUJZtfUdjs64flqE0+vrDBh+Lb85ywG
	 4bslLiN8OOjbihBwGgWTOOdg8lcyB6quNRrDwfuTbWf6MeUCQh1jr1E7i5YXopTkWjQDz
	 xJO+uBXa0TYBcwr2BTSqZP0qbVhvx/ePyZyWiSz7jkX4CwDDtywt8YnzKWgLCs60Dzkga
	 zHLDj4UeERSrywT+b0vWDT9SUMsEnLRyuGcN2Bzbxcw4G7yfCBzX4wFlWEd1ykdskVA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lQKYV8Hm;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798367946;
	bh=+Zs9SCOposWeHkTbZRBWpIGf2HqAxuiW79q9wqIHoPo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EmcvidR09ZJMu+Ns5fw1SLj1I7eV80qaEnpE/qyyj4Jp4wFjgQ96wIOtHYMvUN6Y5
	 J8lynXg3u8Cd1mGKug15LqByyFT9YG6re2ySPOFbjpUllRmXHIUIBiPr757+GWD4qU
	 4PENvUJB9cMDr7n7Fr/i4mBbuuX42shhnc9MSbWqkiOA4juo15076xRzfHIIjV8KDF
	 CR8ki/HLpZkVx+cXsGl1LNCM7IZGHMTc0RyUrl+Zz4yvdCAev5VO0goNCXCtY2TAQV
	 C9DxEt/susKlDq5vN/3ptWzqpYRK0eJOW3uNzbnjUI3/C2teF96kd8o746xXHi9AM9
	 fRPKsAwbdA0vg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E4DF5605DF;
	Sun, 27 Dec 2026 10:39:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 86B31D3
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 10:39:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 78407605DF
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 10:39:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fo9YhQuIsr3d for <u-boot@lists.u-boot-project.org>;
 Sun, 27 Dec 2026 10:39:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5EB42605B7
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62e; helo=mail-ej1-x62e.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=lQKYV8Hm
Received: from mail-ej1-x62e.google.com (mail-ej1-x62e.google.com
 [IPv6:2a00:1450:4864:20::62e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5EB42605B7
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 10:39:03 +0000 (UTC)
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-c59fa9b695aso589706766b.0
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 02:39:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798367941; x=1798972741;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+Zs9SCOposWeHkTbZRBWpIGf2HqAxuiW79q9wqIHoPo=;
 b=lQKYV8HmK0hSkYtbEtD5xXnKPZehNgTYQ3yjqWQk78nL96GtodIPwrqI37KGZQkMCe
 SYwSaI18NtDfGM7Ua9029O+xuORj0StXiWTU7d1rIdFzb6/M4MYjBLGVSnT+Wp2tuvgA
 OohyHMjwBD2TK0C65+opXqAVEg9hOMzIAMDDD7ISitUHm94PMLOyfgl5w34kZYUshw0g
 MVASSCY6pB1+oo1dNi0gGJhCJGunNC4yyGFfoKviV3HnqZhGSfUKhLS9vFGRFJjn7ev9
 TT2l5Z74h6r27GQ7w3keUrgImgSt8TsTYgwFYrbL89fYjGS/HYYw1Vperw/w79BjUikk
 fFow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798367941; x=1798972741;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+Zs9SCOposWeHkTbZRBWpIGf2HqAxuiW79q9wqIHoPo=;
 b=G8InCyaqpreuYeAy0/bY/blDowBaYWiZwF/TsTDHJRpsjSbTTf1a19qntfrRqhbfU2
 MWIr537MBIxWh2P5kX+scVD/QEQcayL24PRboNgPm4xraAs4rb+e6bbTr/jMjZcdopm2
 c5UhzQhH1w8UnpurTdhYQzoknshU+SGumTIgyeAyywnzCc211sxkSElSqrLE0H0Om629
 R3OrXnnnFh+yYp7nhWsrlGx0XXf6E/vHYU44ZRbVfaKxfr1n7VG+M88ni3a6aWHTkW3C
 5XCRP/Sjgq995OGdwsa3FobK2T4gxeubFh0WSvXHleiQFAAfOwx907RH1rkUNpAFJ5SV
 FSEQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEW4Q7Ug0GE09CdWCVIKJAlp2mmShITw8DrNbNS/90ZXAk8hxHPIt2SX+sT44tzNOZKZ9t0t3U=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFAKaGeCORqXBBCFx3XkVw9jDmpJQEpWdImEfE/G5k9RYthuxVR
 hvn6gRUMEf9uVIIKS7NKYeDRy5CMFbEyrsRDhaIHBP/BpbsTG8WUBwX6F+Uz6B83vfIn0eOjgv4
 S9tqhk533DYQrcrp4zGdnjqAzaph03pU=
X-Gm-Gg: AZFdTZcPsGrCMkHFbOyCgdwmv+fLI0kOBHC6ZLGAgdvYnQ/v7xCiWu0BYeDZW6a4lYJ
 qIArfpFtaSWqsogP/L5wDPb9qvfoefHa/EIRWD4jER2/+/GATOyIToYRyXo8JYVOMErDZ6cXTCT
 Df+CzQJO0YkfiIWfqq2o18Zt9KSPWhaYuUHLZjQgKI0CQRc5N7UkSnOknwkzHRHxEj7bSzYF8XS
 hxGMcuD3O1SuOPyseR3KJvfqSx72NjKvs1AD18fSrfxPLevpLaHab8jyQSVK86Y2iDXdJ09lXpL
 X1xkh7WMlQXpkKBP4pX4zjQSVqLPGiH3mvcDi1/AabEM0FG8ar3mWmmCXrlO/MJ6NsodEMih8Pz
 Vtlg2MlC7VZsfLtLCuvmOjefuKwtUWoGYUIBWKH4fTXXe2yNrUZpSPzoicw==
X-Received: by 2002:a17:907:659f:b0:c55:6b54:5ed8 with SMTP id
 a640c23a62f3a-c59ea7be6bbmr968105666b.12.1798367941034; Sun, 27 Dec 2026
 02:39:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261224064209.321099-1-mizo@atmark-techno.com>
 <20261225010157.404767-1-mizo@atmark-techno.com>
 <20261225010157.404767-4-mizo@atmark-techno.com>
 <9383fd74-5adc-4c6e-98f2-63a3c26a9856@suse.com>
 <CAC928HZdR7xCwqp3S8tgttG=DG=5MPHcHZA8W=WFf0C2e5E1AQ@mail.gmail.com>
 <706dba14-cd73-4488-8950-13055f9e90fb@suse.com>
In-Reply-To: <706dba14-cd73-4488-8950-13055f9e90fb@suse.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Sun, 27 Dec 2026 11:38:49 +0100
X-Gm-Features: Aa3M54q1gN1CufXDx2O_5UOz8dZFhSwpwWD4CbWJFfj9aZxkcDwLAE0PVshdsIM
Message-ID: <CAC928HYe530z3kW2Oq6sw9SLQJtBcUBmOPKtEvBmSchQPBmdUQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] fs: btrfs: limit the total number of symlinks per
 path lookup
To: Qu Wenruo <wqu@suse.com>
Cc: Daisuke Mizobuchi <mizo@atmark-techno.com>, u-boot@lists.u-boot-project.org,
 kabel@kernel.org, trini@konsulko.com, linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Il giorno sab 26 dic 2026 alle ore 21:42 Qu Wenruo  ha scritto:
> =E5=9C=A8 2026/12/26 21:26, Massimo Pegorer =E5=86=99=E9=81=93:
> > Hi,
> >
> > Il giorno ven 25 dic 2026 alle ore 02:17 Qu Wenruo ha scritto:
> >> =E5=9C=A8 2026/12/25 11:31, Daisuke Mizobuchi =E5=86=99=E9=81=93:
> >>> U-Boot can resolve a path that Linux rejects with ELOOP when several
> >>> path components are symlinks. btrfs_lookup_path() passes the remainin=
g
> >>> limit by value, so each component can use the full allowance again
> >>> once the previous recursive lookup returns.
> >>>
> >>> Share a single counter across all components and recursive calls in
> >>> each lookup. Decrement it for every symlink followed. This matches
> >>> how Linux applies MAXSYMLINKS and bounds the work spent following
> >>> symlinks even when the recursion stays shallow.
> >>>
> >>> Suggested-by: Qu Wenruo <wqu@suse.com>
> >>> Signed-off-by: Daisuke Mizobuchi <mizo@atmark-techno.com>
> >>> ---
> >>> Changes in v2:
> >>> - New patch to count symlinks across all path components.
> >>>
> >>>    fs/btrfs/inode.c | 35 ++++++++++++++++++++++-------------
> >>>    1 file changed, 22 insertions(+), 13 deletions(-)
> >>>
> >>> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> >>> index e08c51a534d..345f442dec4 100644
> >>> --- a/fs/btrfs/inode.c
> >>> +++ b/fs/btrfs/inode.c
> >>> @@ -236,14 +236,9 @@ out:
> >>>        return ret;
> >>>    }
> >>>
> >>> -/*
> >>> - * Resolve a full path @filename. The start point is @ino of @root.
> >>> - *
> >>> - * The result will be filled into @root_ret, @ino_ret and @type_ret.
> >>> - */
> >>> -int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *=
filename,
> >>> -                     struct btrfs_root **root_ret, u64 *ino_ret,
> >>> -                     u8 *type_ret, int symlink_limit)
> >>> +static int __btrfs_lookup_path(struct btrfs_root *root, u64 ino,
> >>> +                            const char *filename, struct btrfs_root =
**root_ret,
> >>> +                            u64 *ino_ret, u8 *type_ret, int *symlink=
_limit)
> >>>    {
> >>>        struct btrfs_fs_info *fs_info =3D root->fs_info;
> >>>        struct btrfs_root *next_root;
> >>> @@ -300,12 +295,12 @@ int btrfs_lookup_path(struct btrfs_root *root, =
u64 ino, const char *filename,
> >>>                                return PTR_ERR(next_root);
> >>>                        root =3D next_root;
> >>>                        ino =3D btrfs_root_dirid(&root->root_item);
> >>> -             } else if (type =3D=3D BTRFS_FT_SYMLINK && symlink_limi=
t >=3D 0) {
> >>> +             } else if (type =3D=3D BTRFS_FT_SYMLINK && *symlink_lim=
it >=3D 0) {
> >>>                        /* Child inode is a symlink */
> >>>
> >>>                        char *target;
> >>>
> >>> -                     if (symlink_limit =3D=3D 0) {
> >>> +                     if (*symlink_limit =3D=3D 0) {
> >>>                                error("%s: Too much symlinks!", __func=
__);
> >>>                                return -EMLINK;
> >>>                        }
> >>> @@ -319,9 +314,10 @@ int btrfs_lookup_path(struct btrfs_root *root, u=
64 ino, const char *filename,
> >>>                        }
> >>>                        target[ret] =3D '\0';
> >>>
> >>> -                     ret =3D btrfs_lookup_path(root, ino, target, &n=
ext_root,
> >>> -                                             &next_ino, &next_type,
> >>> -                                             symlink_limit - 1);
> >>> +                     (*symlink_limit)--;
> >>> +                     ret =3D __btrfs_lookup_path(root, ino, target, =
&next_root,
> >>> +                                               &next_ino, &next_type=
,
> >>> +                                               symlink_limit);
> >>>                        free(target);
> >>>                        if (ret < 0)
> >>>                                return ret;
> >>> @@ -349,6 +345,19 @@ next:
> >>>        return ret;
> >>>    }
> >>>
> >>> +/*
> >>> + * Resolve a full path @filename. The start point is @ino of @root.
> >>> + *
> >>> + * The result will be filled into @root_ret, @ino_ret and @type_ret.
> >>> + */
> >>> +int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *=
filename,
> >>> +                   struct btrfs_root **root_ret, u64 *ino_ret,
> >>> +                   u8 *type_ret, int symlink_limit)
> >>
> >> I think you don't need such wrapper, as there are only 5 callers, and
> >> only 4 of them are real initiators.
> >
> > The effective initiator is the first non-recursive call to btrfs_lookup=
_path(),
> > and considering that all non-recursive calls to btrfs_lookup_path() use=
 the same
> > constant values for the second (ino) and seventh (symlink_limit) argume=
nts, I
> > would drop them from the btrfs_lookup_path() prototype and move them to=
 the
> > wrapper, thereby keeping it instead. Something like:
> >
> > int btrfs_lookup_path(struct btrfs_root *root, const char *filename,
> >          struct btrfs_root **root_ret, u64 *ino_ret, u8 *type_ret)
> > {
> >          int symlink_limit =3D 40;
> >          return __btrfs_lookup_path(root, BTRFS_FIRST_FREE_OBJECTID,
> >                  filename, root_ret, ino_ret, type_ret, &symlink_limit)=
;
> > }
> >
> > This makes the interface tighter but tailored to current use cases. If =
new ones
> > arise, it can be expanded as needed later on. What do you think?
>
> There is already v2 moving the symlink_limit declared in the callers.
>
> And v2 is already reviewed.

You missed one: the latest and reviewed one is v3. Anyway, got it, my fault=
 for
not replying to the latest version. BTW, 3 versions in less than 24 hours s=
eem
a little excessive. And in the end, answering a "What do you think?" questi=
on
does not necessarily mean dropping a reviewed tag or a patch, whatever the
answer is.

Regards,
Massimo

>
> Thanks,
> Qu
> >
> > Regards,
> > Massimo
> >
> >>
> >> You can modify those callers to use a local @symlink_limit, and pass t=
he
> >> address into the newer btrfs_lookup_path().
> >>
> >> Otherwise looks good to me.
> >>
> >> Thanks,
> >> Qu
> >>
> >>> +{
> >>> +     return __btrfs_lookup_path(root, ino, filename, root_ret, ino_r=
et,
> >>> +                                type_ret, &symlink_limit);
> >>> +}
> >>> +
> >>>    /*
> >>>     * Read out inline extent.
> >>>     *
> >>
>
