Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B47A606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 14:28:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SHp5h0HF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NVCPKnq8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D269440975;
	Thu,  3 Dec 2026 14:28:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zS7UX61RQjCB; Thu,  3 Dec 2026 14:28:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2EC3540A58
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796308103;
	b=W/DZK/RacXJA97UzWwt8fcNbhCV+HGK00b0S4bGk6I/my5AEoTXPQ/9Pz/NJvQ5H+b8/
	 my58BXF8mv0LaNaD5jyWORpMo1gVN2z6mWeYy6pJSaw0XqGyEhpWY8DQu9EEwC585en/q
	 3cOkx5eoWiGnHSnpGGkr8CMKevnqY+oI5Eoc7W98328ku096sddtXK44Pe/tre+rSl/pL
	 Cpx2rHYLsdO/ISZZz9fWkNFugQtJ7+B1q6nldAc5Jw9IrKyuG2xJB8GlOEtT7SMNhx8vX
	 kXM+HqE1H1yFcNOWK6aYZ9TsRmdGFDpCwVDV9J+zTvE+T/i5+6jFxZSH1T39GiSSryA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796308103;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=0heYwTvtGfOIUVD2yxApQq/fzFcIGMWcHNRXmPoiIEw=;
	b=kb6auh4Bk7UWn0Uj1JCMVsabruiWSbHJDQFuhWt2/njZmwirYsK2YvF0hCarat9PmrOv
	 6KduURCJLUsUfQgTjgI4UZEZP5qZdnv5D+jajISXnoX2GqFRYxdn1FSMPDWda3CjiCpq6
	 fJ81+caBuw6Svvlsm+sRbZjLuuQ+LPaDQMmImmy0TrTlOtWnTgzxSlGMVNLdYjLcssWUO
	 2qDAUPCFH/5iLYn36xlP9X0aqL6jSh7f/U9Peu77F1HvofmB+glh6MZ/rXVdy6nBeYXZC
	 Z90ECqTP/xedcIqFDyAk0HVnbU91J3Vw8XMAjG65B3x+iALHCx2KnLLehp9PTdJHs3A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796308103;
	bh=0heYwTvtGfOIUVD2yxApQq/fzFcIGMWcHNRXmPoiIEw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SHp5h0HFLaNrZnTwnIyG/SUxdzgb9uqox/tNLvSm4syoO1hBStH5p/JqPnpEuEj6Q
	 m5lcWhiV/LhNHlA1xintze9tJWzjbPmQYBI0pRm8H9z/xu+tOXKbNZc7o70oZNoRjV
	 s810yN3jaRJaz7oRPt0AM7jHW/tXuHxY7QbfgcYXAagRas2vE6DWyi0v0NCkq2iRQg
	 mGePmTUuIiufpdlBkpbqF0Gzt7fXNXxW2DksG3pFRka2G0/t7xcZFYeTYoFDSIiL4T
	 bEp47l7cfOo3j95pWogzOifrc9weZF8c51Powea/h3pQZU3c77GtxFC16UHLksyuSr
	 3QukVJaQVd/uA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2EC3540A58;
	Thu,  3 Dec 2026 14:28:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0C73B3DB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:28:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F23AC40A72
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:28:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pn0QhyiQjApW for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 14:28:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2BF5440A45
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::a30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::a30; helo=mail-vk1-xa30.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=NVCPKnq8
Received: from mail-vk1-xa30.google.com (mail-vk1-xa30.google.com
 [IPv6:2607:f8b0:4864:20::a30])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2BF5440A45
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 14:28:19 +0000 (UTC)
Received: by mail-vk1-xa30.google.com with SMTP id
 71dfb90a1353d-5eac01ff101so5420852e0c.2
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 06:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796308099; x=1796912899;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=0heYwTvtGfOIUVD2yxApQq/fzFcIGMWcHNRXmPoiIEw=;
 b=NVCPKnq8QGf3Os5E8ly0GD95fG/CI0tEf5dOhu9vtFGhJC7+xn+mozpNk6kwaT6nug
 nZEHT46B/NFYdYwZkoV50OA2mysx3L88KkshaVe/ePCYqglu0V9dFpNoCXYVMQMnBbuK
 C/cv6/vobbWu/4TZRH9LZhl6MasqTaitM3wQejQ2kFiICDwrruaYdU2CN+OcgnqBIsdT
 p1WdUnO519d8O8wkFDvXoYMVAaXY5sHO31k699VGlLm+CB57kVi606flNurw4gz1afte
 gVmlQMoc3H5Pml4zVu42yC4elZ1LhRIetPSdKlgggxlXN7aIzJdzDT8OaxwtitgD2GPi
 /eDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796308099; x=1796912899;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0heYwTvtGfOIUVD2yxApQq/fzFcIGMWcHNRXmPoiIEw=;
 b=qTIWyXceZJRCwDiXKAOGcesB+DpeVWID320dm3YmTL0Cc7D/gpK9uYPaKQdmrnId9U
 j7+UqitYMnZ7d87df1Rw8Hmp8T9IRMswEp0OgTeY5WPXrZTPOs8T76VkYPlzt4cCVW+c
 JPtyJY9by+9WQUFGVa3qye+giVG53repOixzzO0UHOrszw6t6TKeOrsmiz62WlkkOMR4
 DoNm7vmazL46caZYfUdvNPTM0uAGQ3I+BdzbQ1RUBF5+w9Hto3hN9cFnWk93dmHw419J
 VEUzeRFs8M/deWEdUuCg13rNrQ/QzDSuYMGIJ64dDXEdQT55j8bcOH7SaZQPAvRQhOPq
 5I2Q==
X-Gm-Message-State: APuU4Z8A/WO7lfAvncC9MQehUEkRyWIgctHiTg7BS+8sOMgxZDpPZbOe
 wbuLS+NnYua7M7wha8dbafkP9q2p/LG8CvKluCg1bcdjAOlHFpPM5MYl71FBV7KNIOq8OeypaDo
 49YxuxMof7wUb5DEhP/kjNR2+5FKEAtWdWtiADes=
X-Gm-Gg: AZFdTZdZ0N1yA+qzejF7ndWi1GYzebE+WFDKE7FQvfoasexvTptBSyFTvi2QMr1Dyex
 C1fZAlV7Fjavn/D7uQhLeLVzsL9vac/JjhLKvmzVsutjZU9bBr1Fm1+7ST3cW/BDjW+iZ6M3rOc
 PVyj+69EIwxU4w67gGwGsuZpSeqY1V5e+1Y5PbCMj3FfmDmJs6dEsMa2zgEKyUEh2e1iMcljr1n
 atrWXQziBkn8srVC+NpeumbU6ZqJ1hp3Wrd8q+vGKZlrV5h6ESOQJYGQgVxUsdkXFaW1Zbv75Xm
 jQ7PPR+j+jOOkj8RZRJqYRtXDIwBk8xTO24JkRDq5Kj4zIyuKirpzqkcwf89geGRcZGIHVS2g6d
 rRRfLTYjebXzWBgFgnRlgYuMZcq4wYY/D1EX8Wg==
X-Received: by 2002:a05:6122:3b10:b0:5ef:f645:f785 with SMTP id
 71dfb90a1353d-5eff645f87fmr7424123e0c.3.1796308098525; Thu, 03 Dec 2026
 06:28:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203022028.03-00-dholmesm@google.com>
In-Reply-To: <20261203022028.03-00-dholmesm@google.com>
From: Raymond Mao <raymondmaoca@gmail.com>
Date: Thu, 3 Dec 2026 09:28:05 -0500
X-Gm-Features: Aa3M54rwAP86wINqP1QbTY426oi3e5BGcdloMx0hgi9tqLkkxWauQkjIBM5j3UE
Message-ID: <CAMDkj5wKjBtMGGaJhV3n_jxiifzf8pzvmi_D9fKA7+rPAtOtJQ@mail.gmail.com>
Subject: Re: [PATCH] smbios: Guard invalid ofnode in smbios_scan_subnodes()
To: Dan Holmes-Mitra <dholmesm@google.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 =?UTF-8?Q?Frank_B=C3=B6wingloh?= <f.boewingloh@beckhoff.com>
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dan,

On Wed, Dec 2, 2026 at 9:21=E2=80=AFPM Dan Holmes-Mitra <dholmesm@google.co=
m> wrote:
>
> Return 0 early in smbios_scan_subnodes() when ctx->node is invalid
> rather than passing an invalid ofnode to ofnode_first_subnode().
>
> Signed-off-by: Dan Holmes-Mitra <dholmesm@google.com>
> ---
> Mirrors commit 8327aa9af4 ("smbios: Do not look up children of invalid no=
des").
> Built cleanly with qemu_arm64_defconfig (CONFIG_GENERATE_SMBIOS_TABLE_VER=
BOSE=3Dy)
> and sandbox_defconfig.
> Checked with scripts/checkpatch.pl --strict --u-boot (0 errors, 0 warning=
s).
>
>  lib/smbios.c | 3 +++
>  1 file changed, 3 insertions(+)
>

Reviewed-by: Raymond Mao <raymondmaoca@gmail.com>

Thanks and Regards,
Raymond

> diff --git a/lib/smbios.c b/lib/smbios.c
> index afde6401ae..3ccd612f73 100644
> --- a/lib/smbios.c
> +++ b/lib/smbios.c
> @@ -965,6 +965,9 @@ static int smbios_scan_subnodes(ulong *current, struc=
t smbios_ctx *ctx,
>         int len =3D 0;
>         struct smbios_ctx ctx_bak;
>
> +       if (!ofnode_valid(ctx->node))
> +               return 0;
> +
>         memcpy(&ctx_bak, ctx, sizeof(ctx_bak));
>
>         for (i =3D 0, child =3D ofnode_first_subnode(ctx->node);
>
> base-commit: d1caced3a435607435cb7969e34499051a4ac1e6
> --
> 2.56.1.911.g883d8bcb20-goog
>
