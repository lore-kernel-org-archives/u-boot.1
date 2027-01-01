Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB18606A688
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 18:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ji5ZTYVf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DGdQbv0H
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0225E80C0B;
	Fri,  1 Jan 2027 18:12:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pTPDpYQMrSoX; Fri,  1 Jan 2027 18:12:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 19BEF80B5F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798827156;
	b=Pyyc3YzDGjeW58+Gz/gLKaez8n8EZhPhG630cjzmiKqFqIck6SBvmPWbde3PFTbhx/jx
	 MJW6WbcCqEGNtenTk0QP0+XUgOAcQ2zcpV/tZTU6VS8HU6AoOx7FHOCb1hK631eNoLfyy
	 kjbMZANvqo8bGqf5pMmN0mZLRxI+vGUNLblpyiG+UDm4h9aVvrQL6B+sVyol0ey8KNr02
	 UTDKCXuUj4HBSPLmuHi4keTWtl904LCtrqyUEQr43qvLhAPgEzHyYrMh+3Zd41OvNm8x+
	 EE7MV6XRD05xbgxlg13+ApoIvqHYxcbg5GE+VrmU05L5nuBueOnsYFfKStkhMHXdFoA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827156;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=UWIW7yOVz4ke1luJEx/Nb2C60m0yFIZGo++aWsyrma0=;
	b=ZsBUB1pq5Pq0kBsrvNyWwS4Bt2QWrQS4/X4FXwX9zZLlKxUV7UVPg267osqULnNGXvFf
	 CSDYdU2jzS+pR8U6l6ALZF4exlSvDwUc7ZDuh3XIeL/X2Z1tv6Q1JHAJfhHaUbY06WTO0
	 J2vzavsQNyLnaVR4N6ac8IRxXSSFT7i6lGus+m1Gj+rdIpl20eGp8ISy3HYPl6KTd+mPj
	 Z+zaLE0p5ZtwPt9xHuPng5VE9NpO9duBgN33P2xYHUp5K+GwOIbkrKHaQnpSZ74+H5pxK
	 3b9xzBkCp1rtKG5SeKWwCRzhAJf3lASRJHtFjWtgz0cp3gOBKp40Mlceje2rBdTRChw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798827156;
	bh=UWIW7yOVz4ke1luJEx/Nb2C60m0yFIZGo++aWsyrma0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ji5ZTYVfaI7FzvnSGe9poe518vyt7csaaEbUB6Be3H2b7m2pBkGpWIEVFGRllc1lG
	 35HUYCVB5K3EvXVbkR1brB0/QL2o8Qg6FgNFu2+uhBizFWHq8t3GiDQal3EAblKora
	 ukpDOgij35DadxHp4fposw1nVxByg4k6Fg89b7m0O6kyGztrpcEi6/t2W76UHrH7EU
	 cPPTN6p9K/z17PT38A9EEC70pYnulDhki1vLhqhETbral0BJW6NLb3IxqpQDr9/SQW
	 gYw4pX0+aDbjrwyFqSDWkzfFYio+cihJn3lpfZs/sg/wObjhWLzMAoEh+5NI13npvr
	 YKeHuEDchZPqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 19BEF80B5F;
	Fri,  1 Jan 2027 18:12:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5B460960
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 18:12:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4CF3440177
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 18:12:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tug0NfNPv-_O for <u-boot@lists.u-boot-project.org>;
 Fri,  1 Jan 2027 18:12:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 7106D40076
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::1336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1336; helo=mail-dy1-x1336.google.com;
 envelope-from=clamor95@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=DGdQbv0H
Received: from mail-dy1-x1336.google.com (mail-dy1-x1336.google.com
 [IPv6:2607:f8b0:4864:20::1336])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7106D40076
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 18:12:32 +0000 (UTC)
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-38a456f1491so102613eec.1
 for <u-boot@lists.u-boot-project.org>; Fri, 01 Jan 2027 10:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798827152; x=1799431952;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UWIW7yOVz4ke1luJEx/Nb2C60m0yFIZGo++aWsyrma0=;
 b=DGdQbv0HqiG1DAOktX9WhV3wFfqan/eatOCg9ZMIVYOG08ErD2d76E+jY/3tfrTBX2
 8jvWZ8Ix9OgBT/0nF6w7SjMKJiO134/GxFRABWDeL0OpwtY1BowIzGSBqf1IZ3OmV35d
 j6i05QptQGcYJrkgsblgpeInzwh5JXqtTsPz7KqpisUJBzuIwL5XvHVrwsFgDC/luzWF
 qJxwM+jkAOv7awhiHUoBj5Z5WX2wisF5eNcYlqihaatNYFooTlir+yUJ1Bqg1GXeIQIb
 wqiU38CKq2BK8fJyQEJ/dGdmXw6y5xOvffTCgPou9sGwdlotKbHyjl4GakcMf8yz7F6m
 qC5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798827152; x=1799431952;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UWIW7yOVz4ke1luJEx/Nb2C60m0yFIZGo++aWsyrma0=;
 b=GHgj47hcPLUTON3FnDxv2zejhByxPvUypyIB4zaKUhIXGA6AE40qrFhDRuZYpDShOD
 ZEV4FwL64qvBblk0AJLuStuoH7tQdXYAdng+5dtwg7FhItBbrbzhS50wJd/zuWxvVbCp
 97hbRQc9koZGxpIOGbOGj+SEQACuBHUIEMwRzu6oNnd12FihNFyZRtUU10YEIAbtjouz
 za6oG1YTRrCUDGyusGMADCsc7qnOEP2lNQXRr8CZOkxM2IhOlUEIttFFKnmEyCqOrFw0
 mOsikKlZ+JRiuxj43bkk2Go+LJ5feAqVpFVZnp1cjHf1YVdHrViFteIbSv5T/va32/Qo
 CYSg==
X-Gm-Message-State: AB4q+uG/xM0cfp7JdsCAeJwCh0o8BAat39qcHtvL4gvczP05GWbo3PF+
 84lrM5Ad9vOHOqZZXoixo9EPfoHmG7es7DPFcNSsrXdb/jC7/0R4g9iS5fyO14Gsr9cCfFz4P51
 zGtfvyyv+yU1wnkW5RJTPgXJ41MO7ahY=
X-Gm-Gg: AZFdTZf5qTJJbmb6E9mN2pbe70966nA5SGG1s4EddS+LFkDqFy8hBKoDcltOgCpzwPx
 pAtQ424XdbWx8lVxu1TQFbjll2uZG2qiBHMALySE+TPXd2JF3EAdwCmNerMycOwP/50bfxRWjjr
 3uA9r+t8tIs5l97B7EQxFEJ0OFt0Yirml+A+mVk1BgEAxyq9WT9IQ3cmND47c9wFl4ng64h0Eap
 q9XXHzcfsXEXMzWot5bfasbAbSBn/I3xPE7hRNGmqpYUVANHh34mI5IufwJ2WtLfVrf4N4OtRfu
 M2qoemZnOZE5Vi3+ZD/nndgzphnqzE1hIkOYQJFJHpir6GBAAmRJJoHyiLzJa8l3J/LVu1bMbjh
 iEUhZuCngfiUyOMU2Wg1PFk4R3ei/Faunhc6TtUppXrukzJLYuLYVMVg3tjA4xAQJLTXNmsz7fz
 iOh3cXgkMeV+f7eYMZdkZUgLw3D1C3CrCPuyOlneRxHnNOpHiQRf11
X-Received: by 2002:a05:693c:2202:20b0:38c:ff4f:45a7 with SMTP id
 5a478bee46e88-38cff4f46f4mr35898957eec.1.1798827151788; Fri, 01 Jan 2027
 10:12:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229071130.2111174-1-pranav.vinaytilak@amd.com>
In-Reply-To: <20261229071130.2111174-1-pranav.vinaytilak@amd.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Fri, 1 Jan 2027 20:12:19 +0200
X-Gm-Features: Aa3M54p6b3tXnCWQYLvZLcWg97_1JtDVbg79_BJjnZ2aHOhTxJzF7ZirwF6FJ4k
Message-ID: <CAPVz0n2C0Hu-0WMJe1uGZ4mCdvpzyPjtFDLqyuwYr3XXkfj3PA@mail.gmail.com>
Subject: Re: [PATCH v2] boot: image-fdt: Skip FDT regions that are already
 reserved
To: Pranav Tilak <pranav.vinaytilak@amd.com>
Cc: u-boot@lists.u-boot-project.org, michal.simek@amd.com, git@amd.com, 
 padmarao.begari@amd.com, Tom Rini <trini@konsulko.com>, 
 Jonas Karlman <jonas@kwiboo.se>, David Lechner <dlechner@baylibre.com>,
 Randolph Sapp <rs@ti.com>, Daniel Golle <daniel@makrotopia.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=D0=B2=D1=82, 29 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 09:1=
1 Pranav Tilak <pranav.vinaytilak@amd.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> lmb_init() already reserves the memory regions described by the control
> FDT. When booti or bootm is invoked with $fdtcontroladdr, the same FDT
> is processed again and its regions are reserved a second time. This
> causes lmb_alloc_mem() to return -EEXIST, and an error is printed for
> every region.
>
> Add lmb_is_range_fully_reserved(), which returns true when one
> reserved region covers the whole range and has exactly the given
> flags, and use it to skip a region that is already reserved.
> A different FDT still replaces the previous reservations, while
> genuine reservation conflicts continue to be reported as errors.
>
> Update test_boot_fdt_add_mem_rsv_regions() to check that processing
> the same device tree again produces no output and that the starting
> address remains reserved with LMB_NOMAP.
>
> Fixes: 623f6c5b6ab7 ("boot: image-fdt: free old dtb reservations")
> Signed-off-by: Pranav Tilak <pranav.vinaytilak@amd.com>
> ---
> To reproduce, boot with the control FDT on a board whose device tree
> has /reserved-memory nodes:
>
>   =3D> booti $kernel_addr_r $ramdisk_addr_r $fdtcontroladdr
>   ...
>   ERROR: reserving fdt memory region failed (addr=3D0 size=3D20000000 fla=
gs=3D2): -17
>   ...
>   Starting kernel ...
>
> There is one such line for each reserved region.
>
> Changes in v2:
> - Update test_boot_fdt_add_mem_rsv_regions() to check that processing
>   the same device tree again is quiet and keeps the reservation.
>
>  boot/image-fdt.c      |  2 ++
>  include/lmb.h         | 14 ++++++++++++++
>  lib/lmb.c             | 19 +++++++++++++++++++
>  test/boot/image_fdt.c |  8 ++++----
>  4 files changed, 39 insertions(+), 4 deletions(-)
>
> diff --git a/boot/image-fdt.c b/boot/image-fdt.c
> index 7098ab068db..7b3bd00cd45 100644
> --- a/boot/image-fdt.c
> +++ b/boot/image-fdt.c
> @@ -108,6 +108,8 @@ static void boot_fdt_handle_region(u64 addr, u64 size=
, u32 flags, bool free)
>         rsv_addr =3D (phys_addr_t)addr;
>         if (free)
>                 ret =3D lmb_free(rsv_addr, size, flags);
> +       else if (lmb_is_range_fully_reserved(rsv_addr, size, flags))
> +               ret =3D 0;
>         else
>                 ret =3D lmb_alloc_mem(LMB_MEM_ALLOC_ADDR, 0, &rsv_addr, s=
ize,
>                                     flags);
> diff --git a/include/lmb.h b/include/lmb.h
> index 157a24baf97..c108bc6d359 100644
> --- a/include/lmb.h
> +++ b/include/lmb.h
> @@ -161,6 +161,20 @@ phys_size_t lmb_get_free_size(phys_addr_t addr);
>   */
>  int lmb_is_reserved_flags(phys_addr_t addr, int flags);
>
> +/**
> + * lmb_is_range_fully_reserved() - Test if a range is reserved with give=
n flags
> + * @base: Base address of the range
> + * @size: Size of the range
> + * @flags: Memory region attributes
> + *
> + * The function checks if a single reserved region covers the whole rang=
e and
> + * has exactly @flags. Adjacent reservations with the same flags are mer=
ged, so
> + * a range reserved in several parts is found as well.
> + *
> + * Return: true if such a reservation exists, false otherwise.
> + */
> +bool lmb_is_range_fully_reserved(phys_addr_t base, phys_size_t size, u32=
 flags);
> +
>  /**
>   * lmb_free() - Free up a region of memory
>   * @base: Base Address of region to be freed
> diff --git a/lib/lmb.c b/lib/lmb.c
> index 8067f184f44..dbb9adf5548 100644
> --- a/lib/lmb.c
> +++ b/lib/lmb.c
> @@ -834,6 +834,25 @@ int lmb_is_reserved_flags(phys_addr_t addr, int flag=
s)
>         return 0;
>  }
>
> +bool lmb_is_range_fully_reserved(phys_addr_t base, phys_size_t size, u32=
 flags)
> +{
> +       struct lmb_region *lmb_used =3D lmb.used_mem.data;
> +       phys_addr_t end =3D base + size - 1;
> +       int i;
> +
> +       if (!size || end < base)
> +               return false;
> +
> +       for (i =3D 0; i < lmb.used_mem.count; i++) {
> +               phys_addr_t upper =3D lmb_used[i].base + lmb_used[i].size=
 - 1;
> +
> +               if (base >=3D lmb_used[i].base && end <=3D upper)
> +                       return lmb_used[i].flags =3D=3D flags;
> +       }
> +
> +       return false;
> +}
> +
>  static int lmb_setup(bool test)
>  {
>         bool ret;
> diff --git a/test/boot/image_fdt.c b/test/boot/image_fdt.c
> index 13d2f83983c..8612ddd7935 100644
> --- a/test/boot/image_fdt.c
> +++ b/test/boot/image_fdt.c
> @@ -29,8 +29,8 @@ DECLARE_GLOBAL_DATA_PTR;
>   *
>   * This test depends on the UT_DM device tree and ensures the following
>   * statements hold true: The default reservation in test.dtb exists.
> - * Re-reserving that region will result in an error. Loading a new devic=
e tree
> - * will remove old reservations.
> + * Processing the same device tree again keeps that reservation and does=
 not
> + * result in an error. Loading a new device tree will remove old reserva=
tions.
>   */
>  static int test_boot_fdt_add_mem_rsv_regions(struct unit_test_state *uts=
)
>  {
> @@ -44,10 +44,10 @@ static int test_boot_fdt_add_mem_rsv_regions(struct u=
nit_test_state *uts)
>         /* Default reservation should exist */
>         ut_asserteq(1, lmb_is_reserved_flags(start, LMB_NOMAP));
>
> -       /* Attempting to re-reserve should warn the user */
> +       /* Processing the same device tree again should be quiet */
>         boot_fdt_add_mem_rsv_regions(gd->fdt_blob);
> -       ut_assert_nextlinen("ERROR: reserving");
>         ut_assert_console_end();
> +       ut_asserteq(1, lmb_is_reserved_flags(start, LMB_NOMAP));
>
>         /* Loading a new_blob device tree should be allowed */
>         fdt_sz =3D fdt_totalsize(gd->fdt_blob);
> --
> 2.43.0
>

Tested-by: Svyatoslav Ryhel <clamor95@gmail.com>
