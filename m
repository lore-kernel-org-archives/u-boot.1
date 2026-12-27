Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C839F606A31A
	for <u-boot@archiver.kernel.org>; Sun, 27 Dec 2026 11:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WL/k9yyB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yeaxLCNN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 40D86807DD;
	Sun, 27 Dec 2026 11:17:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HwAx2t1JKxYs; Sun, 27 Dec 2026 11:17:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7F88180759
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798370227;
	b=M6pWMv6EiU6m9acZcuDnI2Q/CBTBp73HOtBES6U/9Efle1lxT2l22skGIc3VFbhgpBof
	 Xqqiyu2ucO8Mocj316LVb/EEVI6w52pQHbufx479P6u9Xs/aZqcYubGTopO0drlSaduPS
	 Pw/QC415kqFmVbX8Y4Zs4nNmNvOUXpIDuikXX5q155zJGXkB/86xgij1izEoy8IdbK7jr
	 0bXNcRIPRNgbN139YCupXgitHns7QRPWIxl87YeYJIl+J+sQQqIpoS4YtzKgvqSkwuCYV
	 q3VDtnt0AxTWQgRFqtMix1OszxuTdofkzguk6y/XJ6xI3k/b2MPQfCB8xcSCl0xZ2LQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798370227;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=BQezEIVP28h4aDCT3D4fTMhObZb2EJDk4Nkph8Px2sI=;
	b=jrCcjQljmCxMvSCaoMtXsLG7OITs8U+qVdYrr0QPwB1Va1wUPd+7dDkmpUdI6WWSdo60
	 /vbiNnbeahS7bXOW20yJbevI5rTxiacnyiQ5fbYAbyYySapof/n3Q84M2nSYMcBmZ1poP
	 5ew1bwCvhmYS5ISHIlfPiGgxhjun6Ub/Eg/ja18bFh7ve/Z/r3qTgPP6pntLzRahLCLjD
	 8r3LIaFQg26chyknR/RcHzJwkMjRgWbR8otYLG/e1ZNT5PHqKdfkUEa/Yrw0YBbftAwVj
	 w4BrIdyJb+vawUCGgIuGU3ra/rt5khRse1j0SPwmqzOm7lnaimcMNGlLGDkRkp/Fjmg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yeaxLCNN;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798370227;
	bh=BQezEIVP28h4aDCT3D4fTMhObZb2EJDk4Nkph8Px2sI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WL/k9yyBUanjlB1A9s1WYorUZLvi++XZ89XXcHO3shSJJZ2QJKnMo8X1/tnjRJKcI
	 tIFWb+jtbIOXod9nmsxG8qtFYGeJPtlB50jFkweUWt9jg8AbUj3p44oXLabYEUVIC/
	 WWpdMlWNcxd/o83JhGn9Y5ib1UChnh/Wn0/WY3Psnx1eZjefNMmEg4nc9qcH9PZEg/
	 Ug74l79kuQJXNy70RxvpRSU2gbxc990l0ASXwTLFkaOEkNUC6quOZ4tbvBCwCD5gsi
	 m4eHACkhyaUD4mCeevAFJlXgs/J9k6w3B1v12niz+7J5+7LdkcfBlSLyLVK1TaLo4b
	 N6vYiA3F+jQ6A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7F88180759;
	Sun, 27 Dec 2026 11:17:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DC0CC2A8
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 11:17:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C1B0E80759
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 11:17:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XXOG1qtYc8J3 for <u-boot@lists.u-boot-project.org>;
 Sun, 27 Dec 2026 11:17:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BC7CB8074B
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=massimo.pegorer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=yeaxLCNN
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BC7CB8074B
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 11:17:04 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c5588e01920so716675566b.0
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 03:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798370223; x=1798975023;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=BQezEIVP28h4aDCT3D4fTMhObZb2EJDk4Nkph8Px2sI=;
 b=yeaxLCNN/wV64Sm8wfXMn86HqORj32axMbbL5YTvxBLUCdbbguZNsGL1IcMBUpvmzB
 clcY4kcNOeLvY4swlTc+3YFMmoxA1hj+iGrZVW+Er3vgL/6Wn4HmwoCEClM8KsL9TAFE
 tyzHYr9FMZ9PM2+pSOR7oFLG6VvVs6NcdLjDjTmweghhQvpYkNmYbxxZx+jhnwZLzJeN
 TKYtd+XJuElDUImJPQJXjF7z3ySifHbeLIZ++Wg2zvugAozNVDE7UZSR/hMGyu2+xgtE
 KsNha2VzZnGXZJhFRjdNo1pc4kCvUmC9XKmNC1onm22t+VXRq32RZGRKB2rjtpvJ0PbB
 l8Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798370223; x=1798975023;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=BQezEIVP28h4aDCT3D4fTMhObZb2EJDk4Nkph8Px2sI=;
 b=a2o3r94IoPAIieIVjsHXGWYAtIAS81qRyqhdXTShSgloUp1VPUBaSdbQV4CluRlKHy
 gWzyihfNpca7W9CRWSOjzT0geRD5mmdFIC1BuTcch/6g7CUpZIEzrvcGaNOW+lZUbHHP
 /q9Uqqq/T24vBpWBQEnbfJr7bQ2NwwiwYqmbptaPjfto8XFrK3P18yubwip97VvQ1Tj/
 q+j+DzblNGzm6pjZTujoVjIraj2N4ayis2/wuZLXvoC05hicKmHaZzX3+YudFiC6MdGE
 jCkz9X7DhwH0064H7kiqn9/l8EoGDX3Xe/oA4IGhD+8nR4dFYQxIITx9uQKDmym0VLDr
 pJ0A==
X-Forwarded-Encrypted: i=1;
 AL+hErE/U6Pp0u35A0pSnBJHtWx4svoVpw64dT7ivmPlJAlg3rl4+6frmuzyS1NLLK5tqGAkdiyox7U=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHdH0JY+tCOzw67PeHHTs7gQslQ6FpM/+RBzBrrz1yLOAE1qGqO
 pt1PhGPf4cu7lbqZysn8akgxDMBEA6E/0gQSRAxbkI1zqPDDmjlNPRRpbVY7PE5bpPVkU6M169x
 4UMWLYJpmYJEuJJVupFei4lRvPAVR4Iw=
X-Gm-Gg: AZFdTZd9ySvaI38dycjvnFaNW2Ib4S/BUWF+9lZCG9rn7tR2LJ4NzpDb4omDPwkAKr8
 K/weI6NTgLwg8YbgavDE7NHwyqD+MpFUolMbL820vWu1uUiVR+zvd35+9N4ZIlKXiWnhJKxpWHa
 ava7iXH077U+abCvcVDR1pRxLA+qTUL2xNqjscvX7dI1R5b/1QDdCwqOSIS2xy3fEMc6YI2uV1a
 JRyN9vdt62OBdOtIOyn49Qlv4AaCJ1U1Hd1OEo1SiwZ6ZRewMjnkO2YZpiP16GlDh6zdULn6gNQ
 xQAKWi69P8FVlVwufJR3/7Hr1Tc1y3mHHKTxemaXiAIZIcj9eVglLQ2X0+GJJ8YsvevRcxoAv2i
 SD8240Q5QBc/BPN93NTphgs0E11gHivrPqQnPFamow9s1GWIzfGanAakqIg==
X-Received: by 2002:a17:907:b410:b0:c59:eed7:309a with SMTP id
 a640c23a62f3a-c59eed734b8mr895917366b.30.1798370222378; Sun, 27 Dec 2026
 03:17:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261226190320.179319-1-prasanth.padarthi10@gmail.com>
 <20261226190320.179319-2-prasanth.padarthi10@gmail.com>
In-Reply-To: <20261226190320.179319-2-prasanth.padarthi10@gmail.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Sun, 27 Dec 2026 12:16:51 +0100
X-Gm-Features: Aa3M54oV26SeJLF8K9NVzzKDYYIpBvwfVi6HL53NVcJbv7FNzMUG6pA9reZdar0
Message-ID: <CAC928HbnK1K-rMbAH4OgMJ_jw4M_Cts9YY9Yz8qvDvNPakSAqg@mail.gmail.com>
Subject: Re: [PATCH 1/4] spl: fit: do not ignore FDT load errors for loadables
To: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Cc: trini@konsulko.com, ilias.apalodimas@linaro.org, ryan_chen@aspeedtech.com, 
 chiawei_wang@aspeedtech.com, BMC-SW@aspeedtech.com, joel@jms.id.au, 
 u-boot@lists.u-boot-project.org
Content-Type: text/plain; charset="UTF-8"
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Prasanth,

Il giorno sab 26 dic 2026 alle ore 20:13 Prasanth Kumar Padarthi ha scritto:
>
> When the "firmware" image takes a device tree, spl_load_simple_fit()
> stops if spl_fit_append_fdt() fails, except for a U-Boot image, which
> may embed its own device tree. The same call for a loadable ignores the
> result for every OS type.
>
> A loadable such as an OP-TEE or Linux image whose configured FDT fails
> to load or to verify is then handed off without a device tree, and
> spl_image->fdt_addr is still updated from image_info.fdt_addr, which the
> failed call did not set.
>
> Apply the firmware path's rule to loadables: return the error unless the
> loadable is a U-Boot image.
>
> Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> ---
>  common/spl/spl_fit.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/common/spl/spl_fit.c b/common/spl/spl_fit.c
> index 46ebcabe56a..8bf2ab723b5 100644
> --- a/common/spl/spl_fit.c
> +++ b/common/spl/spl_fit.c
> @@ -904,7 +904,10 @@ int spl_load_simple_fit(struct spl_image_info *spl_image,
>                         debug("Loadable is %s\n", genimg_get_os_name(os_type));
>
>                 if (os_takes_devicetree(os_type)) {
> -                       spl_fit_append_fdt(&image_info, info, offset, &ctx);
> +                       ret = spl_fit_append_fdt(&image_info, info, offset,
> +                                                &ctx);
> +                       if (ret < 0 && os_type != IH_OS_U_BOOT)
> +                               return ret;
>                         spl_image->fdt_addr = image_info.fdt_addr;
>                 }

It seems your patch is not based on the latest next: commit 088e6f84ba52 ("spl:
fit: reject failures loading an explicitly requested FDT") has already changed
these lines, albeit with slightly different logic. Have a look at it.

Note that the current mailing list address is u-boot@lists.u-boot-project.org
(I've updated it in this reply).

Regards,
Massimo




>
> --
> 2.47.3
>
