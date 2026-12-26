Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7998D606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 10:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VIJ2ZtPW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PVK8g9Nq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4EE6260615;
	Sat, 26 Dec 2026 10:56:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6loilfuYRDIp; Sat, 26 Dec 2026 10:56:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 83B0F60619
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798282580;
	b=TUqD5niGh66ecNkctTAbc2WN5quQ5o2iapwgR+/4OWG2hmi+u0T8EsfRwDrs0bGR3D9U
	 we1//2r2HwIVukaFE5E5VSX/3cWeEPF0Quq3haVTZyokGawYLkAefc/6oFP9jViwlzoo8
	 L+ypuX26hf+IetP41J1L+aBjHuQzR9z56aWW8w0iAyp3M9/Kl/QNXCZZURKlKkQgOe4p4
	 fR+fiIn78Vw8f/TtLid841ZEgCBV1v5++2Zs8ftieMx+V6s/b1EtJx/43bpgUvV1HHpoe
	 pYjuvlAM8vcpdMZ5+baP/1DpBruUGEaBEZ64/e6998SQJvUaP40cxj68ZHrsBRxuPng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798282580;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=YAiRjYx7mkOvWMEFkOe5FIdkCF8rOKL1eAPGBygqG38=;
	b=rQtBuhZFpStNXVKY9BrrZsITkaw41QnNsPrcLjG8A4s6WTno52PrXjceduaxBXoa8LEx
	 /IMPb0JsWCSrLjzbudkZB4zfL8qrW0/+ICZgfz4cCr5AM6he57nyvq70LQGnWZ93OhXXf
	 0S6jDAxEZ3otx9NwekWDFlKJFRyI4olZ/p9Y9QEMQJKRil2z8GC0RfyEYqY25kqyXzCu0
	 Jr+9rdZ2fFJIUGgY5fzhU/5ctZgCjal2rjKdCMNfdYNOMCp/VT06e1PYIN4E1RDVY48fX
	 cRvLiqzuP40H5GeUrV1zlcALCIEODldaHGMs7lX9Ds4gZa0g3O6mLUcCM2iLzbdSsTQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798282580;
	bh=YAiRjYx7mkOvWMEFkOe5FIdkCF8rOKL1eAPGBygqG38=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VIJ2ZtPWnpX25ERSmXnRU1hu+RDzaHX1Pe6suCUS3/TQEX+uCCVu9TbXWYnShOFkI
	 BeetPlUdj257hnGqNW7ab7m9dhPTZGpqqfA9pm4wQQ03YiUMC3/3oWxx2NIeyk9c80
	 9ZLs/M443R2jqvfldEiXiMqUC+EYXq/JF7Qhk/0nuD8tF1LYNWqZo+VAx9t1oya2oD
	 9n2NEuHPwLT2KgGd7+RpQKiVtdKrIXHdXSXJYk3EV2Zvh4nNKGxfHLhI8S7sX4p/fF
	 lP+CKtjfjH2GMCCj59/LbGNe5VExjRHu6hffcawBI8KXf1JwjDxPqTzatoSVY5kFZU
	 Q+Xzpk64rELvg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 83B0F60619;
	Sat, 26 Dec 2026 10:56:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 770922F5
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 10:56:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 67C7680B88
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 10:56:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xYPm-JeaQs5X for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 10:56:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 40BD280B7D
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::631"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::631; helo=mail-ej1-x631.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=PVK8g9Nq
Received: from mail-ej1-x631.google.com (mail-ej1-x631.google.com
 [IPv6:2a00:1450:4864:20::631])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 40BD280B7D
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 10:56:16 +0000 (UTC)
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c5990c7b0cdso561498466b.3
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 02:56:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798282575; x=1798887375;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=YAiRjYx7mkOvWMEFkOe5FIdkCF8rOKL1eAPGBygqG38=;
 b=PVK8g9NqZ2roT4M86+1jSCrX7XtSbYSLGbYkhl8XkgNw2JffUEXNVHaZVCuBn6+yGC
 8AAGO89LfoIQulW4C38/45X3xDYuX8Qp/lhQzXmWOfb9/oB/IE/a/9dRfMRej2iPcono
 rBx1GQ5E370zmNHNY4ZsAJS0YH+fKSZYRQR2ns3IrYM1JEF5tsnlEHpCP6hDNvlZOobk
 c/JNFmgPFrUyj5A+74IEHtWS90MyiEhhFFVuN4XwNZkAwv7XXyfpxezQmSWSIHTN85TL
 JaW4Pg+joUP9SHvg/j5/LmKnXu2qYjy9UDMWP1ksVM2UqjchpNM0duyMuTIL1Eaa1kmk
 URpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798282575; x=1798887375;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YAiRjYx7mkOvWMEFkOe5FIdkCF8rOKL1eAPGBygqG38=;
 b=LBhBTc9rfTE0nnBzSstfUojLmfH1n2bC49FNTuG6ObyBvSKxy/k2vG5DTKU/utePf2
 il1BJ0chLxqP0GvJvb4lF/R+j7/iXH4Tn9aDBsLy0mWAPIZrpN5lZB7bI9DA2jhaMLlV
 7wBJIlbWXDRcnzpQtx8f7r6ATlL13fQW94PtUmjnoyEKVG9xV9E94kNl4M4e//T4uFRm
 NQeZmBlEDXr4l0iIueaS9mxFlaUR2v/TAoJehL/4hiLqHsZa6kWjmRHAPBxUOcDkQvXO
 7M0231ulkDX97NqVSZ/+hzq84XVHaBNkxNZaqdSZotwTw3CPnfJk0KSkHcJ075T09waB
 5yqw==
X-Gm-Message-State: AB4q+uGePPixDTKG9PpJO52suCihsNqlvo8mmp47U6iBfSX7x8bM44RC
 AmflwB4JsrKSev3Huh0B5rpUUHBh+o+3xZxWOJsvGzwKr2fcVynLNlKF1wNNb1oHcpr4+O5ifyd
 Xquv9DLAB34OxqlkGrcRT56nMYKiAmnM=
X-Gm-Gg: AZFdTZfuL+bqoy1IXv77/2krdDcCQDMTi0M33VZdfmqwjqvLbirnQdHcYxju05He3IP
 82YAbhF62mxxpa3hbYEd0nO/3MDd3dSbV1V5Z7h3NVD309A0IWwhQWR2KvExjgbWxVq4RQJlzbq
 Ooa9pCTk8M5wYxZWba654uLgQ0Mr4YqadLaIZ7r6NY1Gb3fJMDzAGIKju+QBcmX3KjraV8O9yDG
 FMMWUHLzsXanIlP4rPtf0pxEfckN6nHny1UuV03bZ1ZHyjdtmqet3jHulPd/nqnkSV6Y6LK9jE6
 zc1jiZOLpbba0I5DqTe7SfGUdMEm7jDsiAlYELjnHqP5VmsRxHnkHFC+zAomlqDjfZPig80XQtU
 0S2YnifWz5HbcFJQq55D6NBUlEZC0ztoMLm2XOQhXATyxwAHUhuxLpYNlaIuLHG4YTPW/wAkUHQ
 8wFg==
X-Received: by 2002:a17:907:3e1e:b0:c59:90be:18a4 with SMTP id
 a640c23a62f3a-c59ea5fbdf1mr815120566b.7.1798282574896; Sat, 26 Dec 2026
 02:56:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261224064209.321099-1-mizo@atmark-techno.com>
 <20261225010157.404767-1-mizo@atmark-techno.com>
 <20261225010157.404767-4-mizo@atmark-techno.com>
 <9383fd74-5adc-4c6e-98f2-63a3c26a9856@suse.com>
In-Reply-To: <9383fd74-5adc-4c6e-98f2-63a3c26a9856@suse.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Sat, 26 Dec 2026 11:56:03 +0100
X-Gm-Features: Aa3M54oYkqUvTO4w7yrRQMriVJx2HInaGCDjBXEGdWFHjffpJpJOxEo7Beto9Zo
Message-ID: <CAC928HZdR7xCwqp3S8tgttG=DG=5MPHcHZA8W=WFf0C2e5E1AQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] fs: btrfs: limit the total number of symlinks per
 path lookup
To: Qu Wenruo <wqu@suse.com>, Daisuke Mizobuchi <mizo@atmark-techno.com>
Cc: u-boot@lists.u-boot-project.org, kabel@kernel.org, trini@konsulko.com, 
 linux-btrfs@vger.kernel.org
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

Hi,

Il giorno ven 25 dic 2026 alle ore 02:17 Qu Wenruo ha scritto:
> =E5=9C=A8 2026/12/25 11:31, Daisuke Mizobuchi =E5=86=99=E9=81=93:
> > U-Boot can resolve a path that Linux rejects with ELOOP when several
> > path components are symlinks. btrfs_lookup_path() passes the remaining
> > limit by value, so each component can use the full allowance again
> > once the previous recursive lookup returns.
> >
> > Share a single counter across all components and recursive calls in
> > each lookup. Decrement it for every symlink followed. This matches
> > how Linux applies MAXSYMLINKS and bounds the work spent following
> > symlinks even when the recursion stays shallow.
> >
> > Suggested-by: Qu Wenruo <wqu@suse.com>
> > Signed-off-by: Daisuke Mizobuchi <mizo@atmark-techno.com>
> > ---
> > Changes in v2:
> > - New patch to count symlinks across all path components.
> >
> >   fs/btrfs/inode.c | 35 ++++++++++++++++++++++-------------
> >   1 file changed, 22 insertions(+), 13 deletions(-)
> >
> > diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> > index e08c51a534d..345f442dec4 100644
> > --- a/fs/btrfs/inode.c
> > +++ b/fs/btrfs/inode.c
> > @@ -236,14 +236,9 @@ out:
> >       return ret;
> >   }
> >
> > -/*
> > - * Resolve a full path @filename. The start point is @ino of @root.
> > - *
> > - * The result will be filled into @root_ret, @ino_ret and @type_ret.
> > - */
> > -int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *fi=
lename,
> > -                     struct btrfs_root **root_ret, u64 *ino_ret,
> > -                     u8 *type_ret, int symlink_limit)
> > +static int __btrfs_lookup_path(struct btrfs_root *root, u64 ino,
> > +                            const char *filename, struct btrfs_root **=
root_ret,
> > +                            u64 *ino_ret, u8 *type_ret, int *symlink_l=
imit)
> >   {
> >       struct btrfs_fs_info *fs_info =3D root->fs_info;
> >       struct btrfs_root *next_root;
> > @@ -300,12 +295,12 @@ int btrfs_lookup_path(struct btrfs_root *root, u6=
4 ino, const char *filename,
> >                               return PTR_ERR(next_root);
> >                       root =3D next_root;
> >                       ino =3D btrfs_root_dirid(&root->root_item);
> > -             } else if (type =3D=3D BTRFS_FT_SYMLINK && symlink_limit =
>=3D 0) {
> > +             } else if (type =3D=3D BTRFS_FT_SYMLINK && *symlink_limit=
 >=3D 0) {
> >                       /* Child inode is a symlink */
> >
> >                       char *target;
> >
> > -                     if (symlink_limit =3D=3D 0) {
> > +                     if (*symlink_limit =3D=3D 0) {
> >                               error("%s: Too much symlinks!", __func__)=
;
> >                               return -EMLINK;
> >                       }
> > @@ -319,9 +314,10 @@ int btrfs_lookup_path(struct btrfs_root *root, u64=
 ino, const char *filename,
> >                       }
> >                       target[ret] =3D '\0';
> >
> > -                     ret =3D btrfs_lookup_path(root, ino, target, &nex=
t_root,
> > -                                             &next_ino, &next_type,
> > -                                             symlink_limit - 1);
> > +                     (*symlink_limit)--;
> > +                     ret =3D __btrfs_lookup_path(root, ino, target, &n=
ext_root,
> > +                                               &next_ino, &next_type,
> > +                                               symlink_limit);
> >                       free(target);
> >                       if (ret < 0)
> >                               return ret;
> > @@ -349,6 +345,19 @@ next:
> >       return ret;
> >   }
> >
> > +/*
> > + * Resolve a full path @filename. The start point is @ino of @root.
> > + *
> > + * The result will be filled into @root_ret, @ino_ret and @type_ret.
> > + */
> > +int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *fi=
lename,
> > +                   struct btrfs_root **root_ret, u64 *ino_ret,
> > +                   u8 *type_ret, int symlink_limit)
>
> I think you don't need such wrapper, as there are only 5 callers, and
> only 4 of them are real initiators.

The effective initiator is the first non-recursive call to btrfs_lookup_pat=
h(),
and considering that all non-recursive calls to btrfs_lookup_path() use the=
 same
constant values for the second (ino) and seventh (symlink_limit) arguments,=
 I
would drop them from the btrfs_lookup_path() prototype and move them to the
wrapper, thereby keeping it instead. Something like:

int btrfs_lookup_path(struct btrfs_root *root, const char *filename,
        struct btrfs_root **root_ret, u64 *ino_ret, u8 *type_ret)
{
        int symlink_limit =3D 40;
        return __btrfs_lookup_path(root, BTRFS_FIRST_FREE_OBJECTID,
                filename, root_ret, ino_ret, type_ret, &symlink_limit);
}

This makes the interface tighter but tailored to current use cases. If new =
ones
arise, it can be expanded as needed later on. What do you think?

Regards,
Massimo

>
> You can modify those callers to use a local @symlink_limit, and pass the
> address into the newer btrfs_lookup_path().
>
> Otherwise looks good to me.
>
> Thanks,
> Qu
>
> > +{
> > +     return __btrfs_lookup_path(root, ino, filename, root_ret, ino_ret=
,
> > +                                type_ret, &symlink_limit);
> > +}
> > +
> >   /*
> >    * Read out inline extent.
> >    *
>
