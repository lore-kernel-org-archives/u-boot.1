Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47DD3606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 14:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BuJiQwsA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VfJNIRgX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1A280808AD;
	Thu, 31 Dec 2026 14:10:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T7UcJLLs0-ME; Thu, 31 Dec 2026 14:10:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 450F880B4C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798726210;
	b=ErfuW8PDXE4vND2IsQPV76Bzylw68ZPefZY5DOMMx5iqyUIWm1tr97OPHHUI7fkYBSlY
	 nFDy1h7yuLzmC4GDGW7OYwOcuBcC8nw4NkWw2BmImJqoHW/JNmNU8V5cND+vDzgyiYR4f
	 6Ti+JI+v3NQzCJy0EuG83AcrxedLtzkrRishFOfMs+Ly6zxZbq44BqRatZV7SGfUYZse3
	 H+J65WF7d7ip4g2I2PI/FbcrILpzjyi3sZmLkX/Nrihki3RXIaLSoAcXRL7/1RDzdMeB+
	 I1lSmo6LkcgBX3nrb/pilM2N/dhenGwk27R3QGMYHN9zKaEbgEmGGFayAPZtg+FVJDQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798726210;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=LBe4vnbCqYMme41IVip5Hvyk1IILmY3gcW4Nai06I9o=;
	b=IvbONxU7RG3YZoCgcb/EWPvJq1thKzmCnUCppL4WIlS7XIatSxyQ9/tT6+eVjarNkWw8
	 TIU0kxLJLYU13uyAdhvm6qIqU5kSZ4kGONHQ9N+YqDX9F6HD2NMSBdW58flCJRywgMPOs
	 k5qQNNc7fPKwVWSvwdDAsl8iTV41rJVVHR6ddHQwcQKShqyS6y3PHCQLHjIE98rHPB2g1
	 mc+ZT/93M20hYI76imoUpiw/6bT+Y8r0CY57R0Hm1J/lDQZk85kWPFdXRuvqmaDEUXDcq
	 hwPt/85OCaOSL5zJjqpuIWPN6wb7dMDvSUTeJH4QdSF84CzgJJgqF8Jb4NG0qwwWFAw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798726210;
	bh=LBe4vnbCqYMme41IVip5Hvyk1IILmY3gcW4Nai06I9o=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BuJiQwsAQOhs2RJfQkXirWh0MvkXBH6AwSha2LrYAtNm/N2oVbKHjCffnt+lwW4oY
	 lgFzHivlkKQray+ZOf2uCLcGkUvNp8NDeYyKHHBaAjkVGJJTmL61cv4wM/8HqHj92b
	 yoDLmTenKNAjXrJ1Dji7hznJeSKuHKvbkhVAYn71VCfeZfwFfDq2AuHehwKWF3J2Ep
	 rdy90Mxcgt5wfW6JGstA+p/BbTSE78qBm7W5MGtVKkju3L7khmyBu/OqqZ4hIfcc/4
	 6JY2/urE/F/l5wLk/os2h19KfvKoEydUx5gWmmvIswFKHcNZvyNvO6C2bPlbo1yDfP
	 PDTXsS4pHd2yA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 450F880B4C;
	Thu, 31 Dec 2026 14:10:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C9AEC448
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:10:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AF4C9400C7
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:10:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X7vOsa1u8z4e for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 14:10:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 95FD340074
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::132"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::132; helo=mail-lf1-x132.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=VfJNIRgX
Received: from mail-lf1-x132.google.com (mail-lf1-x132.google.com
 [IPv6:2a00:1450:4864:20::132])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 95FD340074
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 14:10:07 +0000 (UTC)
Received: by mail-lf1-x132.google.com with SMTP id
 2adb3069b0e04-5c5aefeaf05so6563436e87.3
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 06:10:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798726205; x=1799331005;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LBe4vnbCqYMme41IVip5Hvyk1IILmY3gcW4Nai06I9o=;
 b=VfJNIRgXg+m0WYksBOLFx8tIKaiVFg+8CIT5eZ+9ia5fQocKc/LDOsiSFRvWgPAEdX
 U4kZDm65/uPy86Xch7WAT/QiuRCokmPE+yo86bktePWRrDjyOmq0pZqajS07KBP1W71y
 Uxd1BOOHxGRMTSBPnX2Ef991W9FWKfLfOni/aYrwFPQgV/SWgyNMDOJzY9Qwogjwv5jC
 0M0MIIiRxEvLOg4C/5AzRgLwdlNs77IvRNsMQp41hB1uDPIcwTKfPN+PMG9D+eybtoiJ
 Fj4ivEVG6XLaPXmnofRsC5HyQ9u79NfhRDoUgRhTlSE+9KaPbkJRAKO1zUQYY7K1j2iD
 GckA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798726205; x=1799331005;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LBe4vnbCqYMme41IVip5Hvyk1IILmY3gcW4Nai06I9o=;
 b=ekrVURN7HQlSqtoA7tEORWpqQeqMNRlytg2rNGEyB6l4/4/IEVZhsljTMAu0O7bcYj
 xp+SaOjBlxz3ntQIZ3oW0rz9YKVD5/Z4j9k9g0B5eQWdBcYVDUxoR4VwSbZrFV3YMBGm
 r90RZyNjHSzTSgCGGxLWAcNBr+k0aDhnMME9sD00cSqUbKVVDvthzqVUnavtrmhJRUTu
 /Feq3B8vuMJwsVspKcs3dgqwM+bevxEysBoVNFWeF3rlZPJdObZAnlKG/LKDvwoUmvkv
 5Bcu0Nq+lVpYSfVdPhdZr94sEC85VNSxH+rhQyy4slHdY6ESjbXLZRai6Uz5UTHkFmqH
 fJFQ==
X-Gm-Message-State: AB4q+uEwFACRe15Mes5dRhlIa1PSY9d1t3GGPAYE3dQU58FD2VroUWjj
 E+zqZ7+sjhg+6CkavgAX9HbVvarO9B8uTKUbNUdxqfKCud2FUxXfBj0d3RxyXeUW/qlQuT8J2Bp
 +3ITgTppijOBM9B/Wwn0ZkfAkXbfrg30=
X-Gm-Gg: AZFdTZcsCTYzjeQhPVgMFNKgkhLF8AB8d/EbIrQolczxvm3Wzquhruq0Rc281yFF5TB
 05wN27iYscn4ZGmFas1V765i1BEy3Og2wyFoEMwKljpNwqRkXJ4NEkuF9YNQVl03BH+4GH4en6s
 b3zVfW8bFof37qcAsNm8JZ0Hfg2GMrvHlpZpHrjw6tFuBYeu2/uiUAzLyhOglP4V0QtMxbHTmbW
 mrUgZVafHOBgsMNIxs5bluyTgY3ck0wScopmF4SWMOzZraFPZCc/FvTPH36vzF65QkTak4fT8w0
 F7sfy5mzI+az+f4BxM9zuctp3HoR9x8KkhcZOVGhQORUlKddSHSBK+OzTAj/1KlTfNmyym0U61m
 fpKbkmW481SXKWtRy2GQ2buUEOaGY9txoMNFyI6yaXtnpY/DjTg1x4pzXmRzHIYcsNuiprKWWKl
 LY0Vi2DJ+OjthNYCSVdRB+9Bc4HBWE16rYHV6W+LRxi4ryQXM=
X-Received: by 2002:a05:6512:b94:b0:5c5:85b8:2df5 with SMTP id
 2adb3069b0e04-5c5a3ae5a9bmr6731542e87.1.1798726204753; Thu, 31 Dec 2026
 06:10:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229201219.465980-1-dario.binacchi@amarulasolutions.com>
 <20261229201219.465980-3-dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261229201219.465980-3-dario.binacchi@amarulasolutions.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Thu, 31 Dec 2026 11:09:52 -0300
X-Gm-Features: Aa3M54q3PHROD3tB6fTZodqlFTH2IrCj0JVc20_doA1Cj_EGgWoOm-Zcka_jHD0
Message-ID: <CAOMZO5A_B7oxVee+ai9xFE7AjuMCfH9_aPuza9hutyXsMfdbRw@mail.gmail.com>
Subject: Re: [PATCH v5 2/3] phy: dphy: Correct lpx parameter and its
 derivatives(ta_{get, go, sure})
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: u-boot@lists.u-boot-project.org, simon.holesch@bshg.com, 
 michael@amarulasolutions.com, linux-amarula@amarulasolutions.com, 
 Liu Ying <victor.liu@nxp.com>, Vinod Koul <vkoul@kernel.org>, 
 Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 5:12=E2=80=AFPM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:
>
> From: Michael Trimarchi <michael@amarulasolutions.com>
>
> Upstream linux commit 3153fa38e38af5.
>
> According to the comment of the function phy_mipi_dphy_get_default_config=
(),
> it uses minimum D-PHY timings based on MIPI D-PHY specification.  They ar=
e
> derived from the valid ranges specified in Section 6.9, Table 14, Page 41
> of the D-PHY specification (v1.2).  The table 14 explicitly mentions that
> the minimum T-LPX parameter is 50 nanoseconds and the minimum TA-SURE
> parameter is T-LPX nanoseconds.  Likewise, the kernel doc of the 'lpx' an=
d
> 'ta_sure' members of struct phy_configure_opts_mipi_dphy mentions that
> the minimum values are 50000 picoseconds and @lpx picoseconds respectivel=
y.
> Also, the function phy_mipi_dphy_config_validate() checks if cfg->lpx is
> less than 50000 picoseconds and if cfg->ta_sure is less than cfg->lpx,
> which hints the same minimum values.
>
> Without this patch, the function phy_mipi_dphy_get_default_config()
> wrongly sets cfg->lpx to 60000 picoseconds and cfg->ta_sure to 2 * cfg->l=
px.
> So, let's correct them to 50000 picoseconds and cfg->lpx respectively.
>
> Note that I've only tested the patch with RM67191 DSI panel on i.MX8mq EV=
K.
> Help is needed to test with other i.MX8mq, Meson and Rockchip platforms,
> as I don't have the hardwares.
>
> Signed-off-by: Liu Ying <victor.liu@nxp.com>
> Link: https://lore.kernel.org/r/20220216071257.1647703-1-victor.liu@nxp.c=
om
> Signed-off-by: Vinod Koul <vkoul@kernel.org>
> Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

Reviewed-by: Fabio Estevam <festevam@gmail.com>
