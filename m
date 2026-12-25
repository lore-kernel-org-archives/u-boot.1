Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B3DC606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 02:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pnBI5dNr;
	dkim=pass (2048-bit key, unprotected) header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=google header.b=Z8cW6XFA
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D064E80BE9;
	Fri, 25 Dec 2026 02:29:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qJSpKu1sVZkt; Fri, 25 Dec 2026 02:29:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1E98180DD6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798165776;
	b=aUolBQL84vuRjsq0zmEhN3YRP+jSDYpo0f+VU/OMb6f87TP9kHVJSExGtyAaCVMQqi6p
	 zXuAoB/ayiCVIU4ku7WgLPoyV+ap1KyklHHmpYqlONrPZKF/tIA21Fsj5nz/0YSGeBMeM
	 fYBZXNRYHfcn/nl2y8sw06plTSjmL92ASQ23G7FKfKH+HwK104YraY+5zUJbs5oFSVjh8
	 fFljrzHNSh1PuESNYMbA8AkSpVBP41QhgSBGkvXDwwz8ThLMK+gHmY2vh2V4FTzL5UqFz
	 O8xVs/3SdAZUHOyJpHe6zJz0MWY8HSAr9Bmo+uOFZqREcdhlAOWYuD+Ijz9l+tKo6xA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798165776;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=gihi0JvIEpTwrdMtf10ypdzPZmOffggSlwO/C4IFe6o=;
	b=jqb0s4vBOzSgrtjA0seVeTqIyJRUBjYfpwVgvfU7KvHzZ8oYE16GdhI1lcuQh7qr2YJE
	 vtI4WjlY1fXOBnKSaz1YtSOMBD7Kiz54nXmfq1O02ayuFX1UE8J/WTXyP1l8EuBxdv30G
	 AOvF+ZE6xczKet/vRYBY50KpV9qjqiuMmqAWbv+HvOXu1Mc1evv1mRf/PXAPpSHdEn4II
	 Im/cEPi4mHZzSdgJut+7h5UbVr+RqvJSHsKLq2D/OS6ni6VJ0FeiWu0tYHxTE/cvn6Y+n
	 xnFlLQzlSaeBy8Qb2JePv5UXuDRxjphf9kmiHF4Gyl//UyHKOfsK0Y7osimdrMZRSXQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798165776;
	bh=gihi0JvIEpTwrdMtf10ypdzPZmOffggSlwO/C4IFe6o=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pnBI5dNrMZcXUGoN8xCfaWz04kUfjQdCOvB+rn6RJ2qTmB2kzYdMPM7rWrp8XhlUt
	 CV1BV/O0NeV5Z9OQSzSUx07/K07oP/Ve+7kge33IM7ehSF9rJyyR4ARLkRXaiX/erc
	 fP5K4Hxu4wcYxPrluwQHV6vi6NVR597yX3ijwmMvqsw1smt6fW+Q2YgNCE+6TKhkmu
	 y9WEmdXaLrbCfh2iSxOUFx71q7SarNCQ55qbBiPXkeKZXsS1ckex30FbyAxbGzS0C4
	 XwAc9xw3xb1meGcNcfWxfOC4PeRagdURDKfrifE00RunOcQN71o4OP6ELKZkvVAFA3
	 Ph31PgHOYX1Dg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1E98180DD6;
	Fri, 25 Dec 2026 02:29:36 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DDCFBD3
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 00:02:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DB6A560627
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 00:02:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AUZEm2j8HNmS for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 00:02:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 62F87605F3
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=35.74.137.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=35.74.137.57;
 helo=gw2.atmark-techno.com; envelope-from=mizo@atmark-techno.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=atmark-techno.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=atmark-techno.com header.i=@atmark-techno.com
 header.a=rsa-sha256 header.s=google header.b=Z8cW6XFA
Received: from gw2.atmark-techno.com (gw2.atmark-techno.com [35.74.137.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 62F87605F3
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 00:02:10 +0000 (UTC)
Authentication-Results: gw2.atmark-techno.com; dkim=pass (2048-bit key;
 unprotected) header.d=atmark-techno.com header.i=@atmark-techno.com
 header.a=rsa-sha256 header.s=google header.b=Z8cW6XFA; 
 dkim-atps=neutral
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com
 [209.85.221.198])
 by gw2.atmark-techno.com (Postfix) with ESMTPS id 12EB51F1
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 09:02:09 +0900 (JST)
Received: by mail-vk1-f198.google.com with SMTP id
 71dfb90a1353d-5f040f23d0dso1082483e0c.2
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 16:02:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=atmark-techno.com; s=google; t=1798156927; x=1798761727;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=gihi0JvIEpTwrdMtf10ypdzPZmOffggSlwO/C4IFe6o=;
 b=Z8cW6XFAx7K11aMzim9rjDd/W4c07Xm2OBsurDnNKdg47tPs6GYX1HHPcXnDYLT9uu
 h8D4xRpZVdORYoa7dOp28n3aXRa+QTSHJCOk0g1NTywORuDZv9ET+yAC5e3GEaQz0C+L
 kEy0ML6wFWKgvyG1aCGJqwBcW8042cJOwx/zbrmxquBxP3FwRaV2kKVTZtZNW0E/x2h7
 GYDtcb+R+fVplxIQqp46pKgf9QmdnpiWDqG+7O9VVq184sSWMLCZf49rT+yL7dimXcyf
 uAtM4IsaKJlhJ1/bUl4RLQ8BMcYilZWzIRuF8AGY0jzX6KF8ukkpmMOZRkVN+ydKZYP7
 vX+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798156927; x=1798761727;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gihi0JvIEpTwrdMtf10ypdzPZmOffggSlwO/C4IFe6o=;
 b=W+bnJ6qhVVs02NdgfntLnXDcQfuVEMT8bvJg7s852/8QfoaXSvgXgLeCKGQKhHFQv3
 MbxnJYrryvOSkhEygHegHC3NyIcfLh2WFW4xisx44GoHv6P68RBtnv4O+pm/dJAXQUpx
 EUK3tSf0oC558MJQoaJBTv/ZVUGdF1xbJTa90c/TPJdkmYAywU3KkSNvUpettgrBhZD2
 LD8N5+1iPYn5hB5apkWaAOd5O/2bQDxneatgBgD9fxAHW1NzP7TJGBpTChTdpnnFqM8V
 +TqlciWuc/vwkCRE3+w/wnQ6wpbLuXLKkCu5qf5LDsnfCgs5bLhS1Ei7KeMp+b2zD4tQ
 9tFw==
X-Gm-Message-State: AB4q+uHL22AdU092pp+sjU2sWgTSRCQC9DGorawI3B8/RicrU6SDAEx6
 TqTTK1GFumJSp/0bwVC1zEZ9bx3HA6kjCapauZT/aCW+rAXQAoeXw8+O/MqeWafJhwFu2mmg/vQ
 dTM7KVz8PCRG9XRPbQcx69gauPSH1qZSXnLC1UsB9RjpOtJT3Xa5YSgZ8sf4dwjjf1E/S9wSm7C
 IvtCrJOqG5k4aN2tsi9blNFIXvRqZ/YwCIeaJaWVLI62TFsQ==
X-Gm-Gg: AZFdTZdCZKsoy1+e6CIFaIdXlpPvgSb6yqlLzm+5xaCoMnSXDVQsDHcW4+XzKYwhEiB
 sg6h5mAgv4dLhe7D1yMJNlue72v/fmIQIZTVm10xY/IljTEk4gTOxkfMPP7f4jAi27avrj+44nQ
 1Ytqi+piUfwZlpSiqoc2MUfiZlWRMP2R9EsAdeaw/ZT1DuFtm2Na+kJr8izB96z5feH6bszb0iG
 CY5/56w0bSFJsm0sysl6lrVEoXV+WT5cGM6qt7JiXlp6LJswoZlktulPjMFI0tHDZLeNMVzhnGg
 SW0+Zx1cftm0Gj1DoXTj5rl6RAsv7ziWVzIH7PNjHpKt2DcPtDZ3lAJXyHM8CowWE1uNEQxNi8X
 AibM=
X-Received: by 2002:a05:6122:20a4:b0:5ea:b1f5:a657 with SMTP id
 71dfb90a1353d-5f1f4b7732cmr3616332e0c.7.1798156927534; 
 Thu, 24 Dec 2026 16:02:07 -0800 (PST)
X-Received: by 2002:a05:6122:20a4:b0:5ea:b1f5:a657 with SMTP id
 71dfb90a1353d-5f1f4b7732cmr3616324e0c.7.1798156927160; Thu, 24 Dec 2026
 16:02:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261224064209.321099-1-mizo@atmark-techno.com>
 <20261224064209.321099-3-mizo@atmark-techno.com>
 <d4fde028-c722-4493-86d9-224cb07bbecb@suse.com>
In-Reply-To: <d4fde028-c722-4493-86d9-224cb07bbecb@suse.com>
From: =?UTF-8?B?5rqd5riV5aSn6LyU?= <mizo@atmark-techno.com>
Date: Fri, 25 Dec 2026 09:01:55 +0900
X-Gm-Features: Aa3M54oieIVTvQ-o4kXmxJYY9RJi7dYPPYzfXaP3gFavQQQ1mAAJGCXOlDQMerM
Message-ID: <CACWOwiGQacc=NzXNn+hpC_hHZK52wToXJYO8AiM=YGjG3c1K4w@mail.gmail.com>
Subject: Re: [PATCH 2/2] fs: btrfs: enforce the symlink recursion limit in
 btrfs_lookup_path()
To: Qu Wenruo <wqu@suse.com>
Cc: u-boot@lists.u-boot-project.org, kabel@kernel.org, trini@konsulko.com, 
 linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Fri, 25 Dec 2026 02:29:34 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Qu,

Thanks for the review.

I agree that limiting the total number of symlinks followed
during a path lookup would be more consistent with ext4 and
the Linux kernel.

I'll consider addressing this in a separate patch.

Best regards,
Daisuke

2026=E5=B9=B412=E6=9C=8824=E6=97=A5(=E6=9C=A8) 16:54 Qu Wenruo <wqu@suse.co=
m>:
>
>
>
> =E5=9C=A8 2026/12/24 17:12, Daisuke Mizobuchi =E5=86=99=E9=81=93:
> > A symlink loop can exhaust the stack because btrfs_lookup_path() passes
> > the same symlink limit to each recursive call. The limit therefore neve=
r
> > reaches zero.
> >
> > Decrement the limit on each recursive call so that the existing check
> > prevents recursion beyond the depth specified by the caller.
> >
> > Fixes: c921aa20c368 ("fs: btrfs: Implement btrfs_lookup_path()")
> > Signed-off-by: Daisuke Mizobuchi <mizo@atmark-techno.com>
>
> The change itself is good, fixing a real bug.
>
> Reviewed-by: Qu Wenruo <wqu@suse.com>
>
>
> Although this exposes a behavior difference which I only noticed recently=
.
>
> The @symlink_limit here is how many *level* of symlinks we can resolve
> in a lookup, meanwhile for ext4, it's how many *total* symlink resolves
> we can have during a path lookup.
>
> I think we should follow ext4, as that's also kernel's MAXSYMLINKS
> behavior. Feel free if you want to submit a new series to address this
> problem.
>
> Thanks,
> Qu
>
> > ---
> >   fs/btrfs/inode.c | 2 +-
> >   1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> > index ff766e5c9a5..e08c51a534d 100644
> > --- a/fs/btrfs/inode.c
> > +++ b/fs/btrfs/inode.c
> > @@ -321,7 +321,7 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 =
ino, const char *filename,
> >
> >                       ret =3D btrfs_lookup_path(root, ino, target, &nex=
t_root,
> >                                               &next_ino, &next_type,
> > -                                             symlink_limit);
> > +                                             symlink_limit - 1);
> >                       free(target);
> >                       if (ret < 0)
> >                               return ret;
>
