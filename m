Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5B2606A33C
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sliYAd6Z;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jHigiP/V
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6EB4060B6C;
	Thu, 17 Dec 2026 08:49:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gTio5diwRHqs; Thu, 17 Dec 2026 08:49:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D01F760B8F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797497371;
	b=DH72Guwx4Ql+uMt5APb2uSyO0lAFgdOJMh+LfgX8wdaITpMO0sZq1VLrmrHmbOc9E/dS
	 u2cWJkzISjblDyy1JDTKtVECcGu5KOJevYm75rzzauzpMpuw19r/sN/GoCrUGFWCY5UmJ
	 y4r7YpPt8w+8uuic47z83HPei/9hqrIlZlM6ZxJF8u2LJ/JOMYOan6Gr4xkzmJiKyLtCd
	 Pc0MQZm0R4SY+W7mE40Q8m7NmsjHUIhJ63gq/bKpFukHLS9nwGe48Kh/NNRmp2gQHWz1/
	 Vzt+JTMtZfo2CmTAoFI06QVdAEf4kNUTlAt2jgyLF2B15MVznof0UlmJ1IViMdMnjPg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797497371;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=MfgNlauUwV1Fl4r+zPJOx7Dz3E9/8NxCUMI8iDh4be0=;
	b=PxvK26+aDLdngY4XeFqbOaLPc24tg5gWXJ9ezMs7xCjA4qaRtUmoNzQUwyYFl4V2pa58
	 Cg9ZdyrY07svIE52cVXaw7CrvkKz4Ksh9+/yhp92pU3XvO8ePuP99z7xIZyZXoX74lqGX
	 j7WIDhsHOX1Zc0ty/GasS43DKBXiJeEktLs9kM+LX1R+EARBngwJ3wx960bAQe7T4V3ib
	 xKvfLp8mgb4CzlEaaD0ySscAc8OgnSS62iYWiEMCLf5TG8n/+qb7JmG/V77CoGspnMcpc
	 KySLXxkwb11ZAmJNFFoKtFDqd8W+jXAWqhXJzYqR9k7+2uHkqLLe6Zh7k8ihLlgsrxw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jHigiP/V";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797497370;
	bh=MfgNlauUwV1Fl4r+zPJOx7Dz3E9/8NxCUMI8iDh4be0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sliYAd6ZV41YwSHimGDoyGAGT3fkSvUQr/nC9hMBVyI0B/fzk/UGvcfgntm+WvmEe
	 VSb2cua4Na1oBC3tWUjP87ca0MS4lZlaw+3tOD2sxqyj59TNQAwfxjhdMe8n7RX7NA
	 J8yzvcCVrWx+iYxR1JUmtrpn7e2DpKd0gB6FqZ8rx5j8gPIl+7TdG45PKtpMoH9qev
	 2AYgB0Yqk+1yKEm+b5E8E5KpZMS97QwhhT8KRVCLWWHM8pCdVMA5J1RBDDWJejJhau
	 4gko6urrZ5qUQpiV1f7Sop9XHaoPL75gaW0Hng4GbXQBT/ftIA7RSZgMSasoUYyOzN
	 dF4wmqAQUkaOA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D01F760B8F;
	Thu, 17 Dec 2026 08:49:30 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B8AF9169
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:49:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B659060B8F
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:49:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y-qXyydHL0iE for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:49:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 19F3C60B6C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=jHigiP/V
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 19F3C60B6C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:49:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9D6EB40A5D;
 Thu, 17 Dec 2026 08:49:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24B081F00936;
 Thu, 17 Dec 2026 08:49:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797497368;
 bh=MfgNlauUwV1Fl4r+zPJOx7Dz3E9/8NxCUMI8iDh4be0=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=jHigiP/VqsZJbEo/W4c2+k4qLxYqw/Lrdu2BW/JE0vImdSvJ+uRVfaGed42UO8ub0
 MIVBc7DD7u2o7WSBjCzq182ovPZdD15rc1oW6gyKHNu/FOVNtIlm34bHiewu/gwXt0
 1yPuee/IpsKX4yM6C8b5Nx4RE8gheoplixMPMPOBPQ+J+ySzfX4g7LPxJGC7k26Wr2
 BxDPZqfOQhHKURHY4Rgamod+hW+bFmKoTf7YQQG6JAgfRffnMhiwmZbNFDTKu9DnyF
 GxT7mAT4pHXZGCNCCEb+yjegMVCNOxy6aGF/bGhO7URaWd0izqlLlSgyBxRzBx04bo
 u5HSrhHGvK9Iw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 4/9] clk: qcom: sm8350: enable shared RPMH clock driver
From: Sumit Garg <sumit.garg@kernel.org>
To: Demeter Barna <me@fromdisposition.org>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io, Tom Rini <trini@konsulko.com>, 
 Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Biswapriyo Nath <nathbappai@gmail.com>, 
 Vitalii Skorkin <nikroks@mainlining.org>, 
 Erikas Bitovtas <xerikasxx@gmail.com>, Johan Jonker <jbx6244@gmail.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>, 
 Federico Amedeo Izzo <federico@izzo.pro>, 
 Michael Srba <Michael.Srba@seznam.cz>, 
 Quentin Schulz <quentin.schulz@cherry.de>, David Heidelberg <david@ixit.cz>
In-Reply-To: <20261114-sm8350-support-v1-4-414271f59474@fromdisposition.org>
References: <20261114-sm8350-support-v1-0-414271f59474@fromdisposition.org>
 <20261114-sm8350-support-v1-4-414271f59474@fromdisposition.org>
Date: Thu, 17 Dec 2026 14:19:00 +0530
Message-Id: <179749734086.26825.2547629054056713015.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=348;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=+2rqiIs8CU3sSAHSdoze69NxQSskY3laOplBzGhYdtQ=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVFzFeU9vJZfT1ZTnXz4g/LYc++kjvvb3ZhOXC89clG
 5UW2Z+U6ChlYRDjYpAVU2RJ/fpt2jahf7WhVid4YOawMoEMYeDiFICJlPgx/OH5y5amN9v/zdv8
 I24X+LIVy/ZE/y7Verv0XdWubzYXo7Yw/FNRcTr/KujWnOTTx5wMV/j8uup6cPvzs7uaFZsNld5
 ILmcCAA==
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> SM8350's RPMH_CXO_CLK is bi_tcxo_div2 as well. Register the
> "qcom,sm8350-rpmh-clk" compatible in the shared driver and have
> CLK_QCOM_SM8350 select CLK_QCOM_RPMH.
> 
> Signed-off-by: Demeter Barna <me@fromdisposition.org>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
