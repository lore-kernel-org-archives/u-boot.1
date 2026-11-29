Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A00606A31C
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 17:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=C0L5900v;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJEaN0WK
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2A6884055C;
	Sun, 29 Nov 2026 17:52:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K3_VMO-FNBVx; Sun, 29 Nov 2026 17:52:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 56AD34047E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795974749;
	b=rx9andmbGc7f2CW8TZdLPj7AR6h9fAUC3Q//HXWcAn6m4lo18Pptjj/a8hMAN8lWgaiF
	 WfnOyIBr56E+qWfjqAna2Mlpbiusjysfr4yRKLdJL2GdYTGohFLSRVV8KzZhR1vkrmd/G
	 ERMQOPUDIm85eoq0+SzAOIcZrwVpe8IzLh9Ures4/y0LD/Fki6szOTF56qry4VuCAvJHq
	 S2f7VliqQLQJ53aH0XUjhPPuhSL4czTb0LMGRrfk5PQM7jyXm8wPvmgstAFUPOCRS73pC
	 EZzV8vbgWDyGD9bAPBodbD6e5d4EOS7lphvI6rDqgUXt6zBNnvf47qKOgetquZCHzTA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795974749;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=2JJieNk6SMF82GkXMTyR9YTukvsp2WKkPuA4NstlgG8=;
	b=AG8HBYV5qvQpxiN7OZzRbrgSphSp+Hq+rNNYKxTM0kHf6mD787pzvXgSLP7ANcE5LwJ9
	 S8jDB32avRLfUupRNmoiqarouDTmFnRyI4uQrA78y+Og/JrTQGKiTgVx+zo8xyRGVSpFz
	 m1TYxSehtM+YIdI3h49UO2pr0cu6R2swJvfy643hss8/Jo6bM67NuIRR0I+3AFivWiguV
	 6hTePOGbgGBV6nAT5xvTJ/97BszSPzsdiRbVrCozCMQn2S78mvxYh+rsKiV0FUuQZtPNb
	 E5gVmZNPMvTpPy1KWCox0mdYUMvlweAXdqEMQ+UdgLwc88tBNz4gJWE/7ia2DQvfmgw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJEaN0WK;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795974749;
	bh=2JJieNk6SMF82GkXMTyR9YTukvsp2WKkPuA4NstlgG8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=C0L5900vOJxY2bR2yA1X3AA8Gv01w4c4MCGXEsUhIM92CbpfFI7wdXxANzzZsipSF
	 HZILaBnnnrwaTxi0TeVyJc2PC4Ua4IvAvA5mrCpH9uEziDJ8Od4lbu533mTZsWnW4A
	 iHtcbMmW2SgKGGPjoSm3kfJgndRyuGmuUlRYtvDTrn5zC7SMSMrnpEnH7seyxXfI8T
	 x/Onm+dfPp1tWeTYO59ZkNFeF/N+nqPa9wHWXYm/pySlKh1vYahAjiHpLfEghCVpaM
	 XznvU/SQZQMcAya3xPT+t+owOFbEZ2oK7LofNxwjtYLJ7zVnJ46GdyrWYULVMm1ujD
	 zWUv1tjGyj/Gg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 56AD34047E;
	Sun, 29 Nov 2026 17:52:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A207B43
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 17:52:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 93CF14047E
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 17:52:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id psB3fioN0A1I for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 17:52:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C29484047C
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::132c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132c; helo=mail-dy1-x132c.google.com;
 envelope-from=clamor95@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=hJEaN0WK
Received: from mail-dy1-x132c.google.com (mail-dy1-x132c.google.com
 [IPv6:2607:f8b0:4864:20::132c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C29484047C
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 17:52:26 +0000 (UTC)
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-38644aedba1so16141759eec.0
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 09:52:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795974745; x=1796579545;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2JJieNk6SMF82GkXMTyR9YTukvsp2WKkPuA4NstlgG8=;
 b=hJEaN0WKLf5keyCJVpmyjFVfI+ZWqQNr1BO6td9MV1Gd55pEX3IL7VCjasldWagDgf
 CsJVHK8U+J+qBdZgLDDYddk8ynI0AnUolj3KMHWqk39OhMZQHVkQ4OYSAihKlcR2fcz2
 M6p4+t+SUjWo02TTfaLefOT1Ev5bYSCLPrFq3ys5IC9fFtakL6vIPenMckd8xhvGLxxB
 ky6frwksBLlLbEr7Ey2UJZkOGv8BQnyDfFPEFbsgbI8LlBo11qKOibTzWyhKiVG9eRJg
 dFw2cvfIqnVMsqan7Lop/6ER6AHLhXzdUHXpFjNijIgmSUUXUYnjoE0q1fvk9jzInJDo
 kVqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795974745; x=1796579545;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2JJieNk6SMF82GkXMTyR9YTukvsp2WKkPuA4NstlgG8=;
 b=lYyEM2iDeKZzv0y4sJcrvVTP3PVSpuEa6pNfohUISkeO/+nz1PptR8BF4ZsQtR6/Kz
 1pMz0AuI9zD1+0HBfR5v8ezEFV1g8aDg6LcWL1sa5y2gKDCtHr5vC1CLNb561i20XGuD
 g6lLyIyia9ByPT/oaM0sAGZGtt/w45SDcqcFZMUUp7Z9fNcsitZiXbJ0+Hnn5eLjOTEo
 bm8kcsvvaylrpQzD342pYIJjWJ+G2tfaDooVxvDcbm/GPa4/9JPjLEGqG1PYEY/qsIKA
 +r5JwsKvlgToDVsNXGqBriUr2XcvI5onTb+O4nzH0tpoiHOMNKYkFszC8A106+NDmGOq
 MfBw==
X-Forwarded-Encrypted: i=1;
 AL+hErEJcqOFnUlE+OJ2yFnLBg0/P1CbKFq2pV+jGOkWISzYVjfCtELExXIncf03Ytk8mcXn+qcEXbQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+4X/yNzgtcTHYrS8pF1dhOreE+3TU3NoNMwyzI+jT0NtqJuV9A
 74n4uXNl4AIc5EhffIune2LonOu3WO0/mrrchRQNgg3EOf3iScRMW7JGn6lSXq92Ah1fbrIO1gO
 ULc2V/tSm2JPNn7CLlijfZ+1BYqQbJoxorA==
X-Gm-Gg: AZFdTZeipRlNdp8ovXEumvuvCH6BrHzi3PxmzCRl+9vVEN5mW1l8QPaXb707rVKO6YO
 cSh4l27xHlDNH5a9k3TPoDIoTbHzdV8u10xNJBpCZdaUk88tXEVaPyXQ/8S6SunIqxTED62y/Yw
 d7rRuVkFH6KpAyKGvljG++oJTS3Mqc+dv9NTxWmhJDUSln+SvBIiYIJ05lHn5080MDaAz/TvnTb
 kbkI3on8q7t+W2v/mNUAhrj/+gGoSjodpbPZxJdOBkszUxoufsNAOpdaXdQPCr6xwcfPcQwDgEO
 2kkRXQpU4ts5XuDRp1SJbpL/rGdax0CTTvxRPWfQeKT/dgECFw+JBKKPhJJOCermu6E5s4va+/o
 Gzhq/U6XMwTt2N6wXkrtcoS9fPs+CzXYbeGWpROVhZIoxs3lolyx6F1EsmMGDjjCb+7h5hcl/6x
 4k1CthmmKu3hte7a5SydSe1kRYDS1Ztg==
X-Received: by 2002:a05:7300:51f6:b0:384:7b4c:8564 with SMTP id
 5a478bee46e88-3857131a749mr34465943eec.41.1795974745146; Sun, 29 Nov 2026
 09:52:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129-tegra-warmboot-encrypt-v1-1-972cd7fcf791@proton.me>
In-Reply-To: <20261129-tegra-warmboot-encrypt-v1-1-972cd7fcf791@proton.me>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sun, 29 Nov 2026 19:52:13 +0200
X-Gm-Features: Aa3M54pcVM9q5Xx4q6hZaH6DqCpoQuiJPseUkDYmm_7oRIXQKKK2mTkkTid1ZAU
Message-ID: <CAPVz0n0U4CUh93PFgcZR9RBh+fdPC+dBGMvh1Zt-2MJdp4oN8Q@mail.gmail.com>
Subject: Re: [PATCH] ARM: tegra: warmboot: encrypt the header fields and the
 copied code
To: jerome.berclaz@proton.me
Cc: Ion Agorria <ion@agorria.com>, u-boot@lists.u-boot-project.org, 
 Tom Rini <trini@konsulko.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Thierry Reding <treding@nvidia.com>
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=D0=BD=D0=B4, 29 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 19:0=
8 Jerome Berclaz via B4 Relay
<devnull+jerome.berclaz.proton.me@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Jerome Berclaz <jerome.berclaz@proton.me>
>
> On ODM production secure devices, the encrypted warm boot image built
> by warmboot_prepare_code() is corrupt, and the boot ROM rejects it.
>
> encrypt_wb_code() expects its source to have the same layout as the
> image, a header followed by the code, and skips the first 0x20 bytes
> (up to random_aes_block) of both. But it is called with wb_start, the
> bare code without a header, as the source. As a result, the header
> fields after random_aes_block (length_secure, destination, entry_point,
> code_length) hold code bytes 0x20-0x3f instead, the first 0x40 bytes of
> the code are missing from the image, and 0x40 bytes past the end of the
> code are read. The boot ROM decrypts the image, finds invalid header
> fields and rejects it.
>
> Fix this the way the unencrypted case already works: copy the code
> behind the header first, then encrypt the header and the code in place.
> Also stop on an encryption error instead of signing a partly written
> image.
>
> Tested on a Tegra30 device (Microsoft Surface RT, ODM production secure)
> with a port of this code, by decrypting the generated image with the
> device's SBK. Before this change, the destination and entry_point fields
> held code bytes. After it, the header is as expected (destination =3D
> entry_point =3D NV_WB_RUN_ADDRESS, correct lengths), the CMAC is valid an=
d
> the code is intact. LP0 resume itself could not be tested on that
> device, which fails later for unrelated reasons. Build-tested for
> seaboard.
>
> Fixes: f230bc6cf7b1 ("ARM: tegra: Add LP0 support for ODM production")
> Signed-off-by: Jerome Berclaz <jerome.berclaz@proton.me>
> ---
> I found this while porting the Tegra20 warm boot code to Tegra30 for the
> Microsoft Surface RT. The bug is in the shared Tegra20 code, so I'm sendi=
ng
> the fix on its own.
>
> The problem was investigated, and this change and its description written=
,
> with the help of an AI coding assistant; I reviewed the change and
> checked it on my device as described above.
> ---
>  arch/arm/mach-tegra/tegra20/warmboot.c | 20 ++++++++++++++------
>  1 file changed, 14 insertions(+), 6 deletions(-)
>
> diff --git a/arch/arm/mach-tegra/tegra20/warmboot.c b/arch/arm/mach-tegra=
/tegra20/warmboot.c
> index 3fd39fe3c..153d74e03 100644
> --- a/arch/arm/mach-tegra/tegra20/warmboot.c
> +++ b/arch/arm/mach-tegra/tegra20/warmboot.c
> @@ -284,12 +284,20 @@ int warmboot_prepare_code(u32 seg_address, u32 seg_=
length)
>         dst_header->entry_point =3D NV_WB_RUN_ADDRESS;
>         dst_header->code_length =3D length;
>
> -       if (is_encrypted)
> -               encrypt_wb_code((u8 *)wb_start, (u8 *)dst_header,
> -                               length + sizeof(struct wb_header));
> -       else
> -               /* copy the wb code directly following dst_header */
> -               memcpy((char *)(dst_header + 1), (char *)wb_start, length=
);
> +       /* copy the wb code directly following dst_header */
> +       memcpy((char *)(dst_header + 1), (char *)wb_start, length);
> +
> +       /*
> +        * Encrypt in place, from random_aes_block on: the header fields =
the
> +        * boot ROM checks after decryption (length_secure, destination,
> +        * entry_point, code_length) and the code that follows them.
> +        */
> +       if (is_encrypted) {
> +               err =3D encrypt_wb_code((u8 *)dst_header, (u8 *)dst_heade=
r,
> +                                     length + sizeof(struct wb_header));
> +               if (err)
> +                       goto fail;
> +       }
>
>         if (is_signed)
>                 err =3D sign_wb_code(seg_address, dst_header->length_inse=
cure);
>
> ---
> base-commit: b5fc0252c90c6949f9b72a727bc87b066a183986
> change-id: 20261129-tegra-warmboot-encrypt-cb39882b01f9
>
> Best regards,
> --
> Jerome Berclaz <jerome.berclaz@proton.me>
>
>

NAK, you should not change tegra20 specific code especially since
tegra30 differs quite a lot from tegra20 from warmboot perspective.
