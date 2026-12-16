Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83775606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 13:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wgIuBj9m;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ge+N4CLW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5502982175;
	Wed, 16 Dec 2026 13:08:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sBxrWcTuGSuZ; Wed, 16 Dec 2026 13:08:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A20A7810EE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797426534;
	b=bybryeGIDEcPmd1zpvAvvQp8Gbkjrrs+em+Pn/wZgK8jm9i93B74DwQXdBz8I3Ug4WQC
	 lIALbhTkrxQo5Gr4Qf6jUVUGWhkLPqhE7Ynf6Y89g6Yl3y9BGsGTQmNzzNDyRvsOsMfXf
	 ItqPCBe3zlXz73irU4tNMPJFsjCNKai4dObRW4AdBc1ktYumuzs/bLLK3ikTLG/Sao4FV
	 mGVrLIeIYZp2HM+bwH3bDeseOyAmgGouTUEv89wvOx+l0SwCtjG9yG5FEq0r9vgFLfFE4
	 XotW2h22QVi6o/w5K97Oj3kk/CSf1HpHo22ZCuM9TNW8xouPgCuUI1FrEZXehwYVl4g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797426534;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ZqaoXsrUF34NJ84RWoC/mZQJCBoe8vx+MxQxVw7Du24=;
	b=WyADrViCAnPfqdh55iocVnv0519J40D5wyO728pzLs8MbJLIyWOaVs5ioJHfFhkLkBbi
	 RCwyNAXFtWIvuQIbUJsycmBUDex4UgmBbDX6vdYCaVU/+scB8YzjygOwwzftThf3T379N
	 R7lO87/tiPGKWD9ET2utwmODkdOebz352H66pnyp1lCImRc8aQCPnBh3gg8jGAqJbV31T
	 x/7ltPCnN6Ub4jZSrCpLOkAH+2rA5j9v2C8AR9eHB+JaFHLcAZS7kA8yu6uPNN9ZEA2Em
	 eqYM464EZWRg8lpqK3ALaRRz5aWt8txp15tTIxZCaX78iRGvLLNLK9puD5Aqpa/Z6Aw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ge+N4CLW;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797426534;
	bh=ZqaoXsrUF34NJ84RWoC/mZQJCBoe8vx+MxQxVw7Du24=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wgIuBj9mgs4jMtqcdEEH1Mltbj9Hpvd0j4ef1uIOolc6YneokmU2qr4eQyRGW1Tik
	 mOYJoVOr8+WgsiTWxemzXw06xxZYIcu6k1D7/y3WrqneI0+a8Q4QR9mW7L99yJTrAw
	 bA1X5qa9iDp72RG0Xa3sRYLY+/VDdHj8+aZwiqnn67e0iGTHokDQJa5aeGjaCWkZ8V
	 RxCkzJPGJjupVMxLmQ1KFLYulrZsusgUw5+1QTkXAsVj9ucbXPcCpuvJ6wCe8Rj1bL
	 vzrwqn9inU0Xu+MFonX1Hh9hJDMB7YSO+1rmxY+MQ9+RXtc4cHpHko5oZxe7VPbpih
	 il3oOTMvHQBnw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A20A7810EE;
	Wed, 16 Dec 2026 13:08:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 804E6F3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:08:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 722BE82170
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:08:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lA9ACvGrxPEs for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 13:08:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BA314810EE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ge+N4CLW
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BA314810EE
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:08:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6105861177;
 Wed, 16 Dec 2026 13:08:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21F041F00936;
 Wed, 16 Dec 2026 13:08:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797426531;
 bh=ZqaoXsrUF34NJ84RWoC/mZQJCBoe8vx+MxQxVw7Du24=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=ge+N4CLWVfpDOBf+xT8SJZyOk9iu3AE38e7I5Y6zjLFdW8EPwcJ/CwoXq5Y1zYssK
 oQ0KJsIRFAIzxHrFzX/KEsURAkoAEWIS6DRpZGDVxM6BasHh2GDkrgxqglSEsE9coZ
 xa1fDW/RIjiG+xAUAXng0C9WLyIgLwhEYJdrQyf00jRUzUJdUo5CP99+JCk2Wdh0Ij
 KlbWfP4FcOZEgc6EBi1eu+m4bS3EKYSQnvdN/iuf5snw5jLF5NHCIQVgwKSAoRqDNC
 RabaduzLf0U/i7yzHVFgCIToEeI6RO8uB3fsSshDAc30jr6qwuXhZ+/+jXw+1niP9j
 QZG8UyNOnVasQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 5/5] clk: qcom: sa8775p: add SGMI reference clock
From: Sumit Garg <sumit.garg@kernel.org>
To: Manikanta Mylavarapu <manikanta.mylavarapu@oss.qualcomm.com>
Cc: trini@konsulko.com, lukma@nabladev.com, jerome.forissier@arm.com, 
 casey.connolly@linaro.org, neil.armstrong@linaro.org, sumit.garg@kernel.org, 
 varadarajan.narayanan@oss.qualcomm.com, balaji.selvanathan@oss.qualcomm.com, 
 aswin.murugan@oss.qualcomm.com, royzah@gmail.com, 
 deepak.g10@oss.qualcomm.com, dlechner@baylibre.com, 3305708832@qq.com, 
 macpaul.lin@mediatek.com, jstephan@baylibre.com, jbx6244@gmail.com, 
 dlan@kernel.org, anshuld@ti.com, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io, kelam@qti.qualcomm.com, gpotnuru@qti.qualcomm.com
In-Reply-To: <20261124090210.2560500-6-mmanikan@qti.qualcomm.com>
References: <20261124090210.2560500-1-mmanikan@qti.qualcomm.com>
 <20261124090210.2560500-6-mmanikan@qti.qualcomm.com>
Date: Wed, 16 Dec 2026 18:38:41 +0530
Message-Id: <179742652141.2855751.136686730504525680.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1389;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=p8ePlocY1YjUgRYt0DPWU0sBUEYV0vVSYqKC9xEuoCY=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVeqPncIicZTuYtG5K/F376w1+u3e9jS8/K1HBePvbn
 3mxFUYzOkpZGMS4GGTFFFlSv36btk3oX22o1QkemDmsTCBDGLg4BWAi060Y/mcbij8U+pSeV8pS
 +nOS9LxZhk7Sd6cwJsyImyMsyO7KmsbIsHSO21wfRjn9qTKbWG96/zkqFfypbdqPTrGAyUuub+Y
 p5wQA
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-24 14:32 +0530, Manikanta Mylavarapu wrote:
> From: Manikanta Mylavarapu <manikanta.mylavarapu@oss.qualcomm.com>
> 
> The SA8775P DWMAC SGMII SerDes consumes GCC_SGMI_CLKREF_EN as its
> reference clock.
> 
> Add the SGMI clock reference gate so the SerDes PHY driver can enable its
> "sgmi_ref" clock during power-on.
> 
> Signed-off-by: Manikanta Mylavarapu <manikanta.mylavarapu@oss.qualcomm.com>
> ---
> Changes in v3:
> - No code changes.
> 
>  drivers/clk/qcom/clock-sa8775p.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

> 
> diff --git a/drivers/clk/qcom/clock-sa8775p.c b/drivers/clk/qcom/clock-sa8775p.c
> index fd495b73635..65f8bd42a15 100644
> --- a/drivers/clk/qcom/clock-sa8775p.c
> +++ b/drivers/clk/qcom/clock-sa8775p.c
> @@ -227,8 +227,9 @@ static const struct gate_clk sa8775p_clks[] = {
>  	GATE_CLK_POLLED(GCC_UFS_PHY_PHY_AUX_CLK, 0x830a4, BIT(0), 0x830a4),
>  	GATE_CLK_POLLED(GCC_UFS_PHY_ICE_CORE_CLK, 0x8306c, BIT(0), 0x8306c),
>  
> -	/* EDP reference clock (used by UFS PHY) */
> +	/* Reference clocks */
>  	GATE_CLK_POLLED(GCC_EDP_REF_CLKREF_EN, 0x97448, BIT(0), 0x97448),
> +	GATE_CLK(GCC_SGMI_CLKREF_EN, 0x9c034, BIT(0)),
>  
>  	/* SDCC1 clocks */
>  	GATE_CLK_POLLED(GCC_SDCC1_AHB_CLK, 0x2000c, BIT(0), 0x2000c),
> -- 
> 2.34.1
> 


