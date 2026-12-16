Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D21B606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 13:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=J+RgNtfj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhaba9yV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id ACA7A821A6;
	Wed, 16 Dec 2026 13:41:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FxWLg54khNDC; Wed, 16 Dec 2026 13:41:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CF34382199
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797428477;
	b=LbMfbCQx5t/cG+F7NMaKTvW9PLKUJ2QaglokPs7KfohLNep9GIowajs2A4OwxrdJlY1j
	 o18OEarn4o76EBrDDe17XV95xEDwgnsiPYnUa7SEEpm8PvALhgd4QDGEo1Z6toQnRuj+H
	 MilQAGLC0UgGvvvyNN9YccOS1dsr6KfL0rMdiNb7ocBE7IyKCa7jtoGSs1icTPeuHoryD
	 kgJM+/Y2plA/rHidYNh6Y1TBtbsApn1cPuez9liDjCOeg82gJHTzJM5g2PBkEqibtP99j
	 XUDMaXWszGeMWwK5gmVXJmLu8pka2nVcFWJMwwyykC3TG6HhOqLObaVbXi9BlbrLwyQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797428477;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=g6YiJFFQzDf4AAREpbnVM39JwYRVHuUqyuMaWI25dfQ=;
	b=L1E/zuo9dt0Y80yfmpTVMF8A9pMB6h0dITiHFkfzhRxA7pbQd+ZIvuJAurtQ5zNrZjWi
	 C6VYxCyFrhbhxoWaZc9R2qF588UfBO7JxYFDYISUlEuOhpS8IUlre5Vt4UEBeqNUbOOMu
	 iqejPkzTmruug2ZRyFxKFBS013MtApB+aFADQE89t52QL5G5/JzW5kN0lrsLI08RVLXPI
	 hhqtUO2ljnzIymcjFH8ErlQpUxfjDNA04ct5Jvhr+W5IefmEGbt/LDnnkN7dRzJt6f5jQ
	 LFbfjSl+wWzH0ph4PO4rbuSp04CzeNKpp7t8FDSey4S97v6m6/lL/7gS2Q1PV78cfUA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797428476;
	bh=g6YiJFFQzDf4AAREpbnVM39JwYRVHuUqyuMaWI25dfQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=J+RgNtfjRB2j2T/I3VwfsV6z22EyYXdwDnLIGL5PHPiwuG75Qo6nOH8LqftcOus5q
	 7TlFwgh1/pIWp0pwzeC5edd2dOjv0rMjLe+6Gun1yyVLGRAqHckCUhxF2OZEc22dfj
	 rjrqesot+B3cNkfvyUBBCWDUXLWd8kKrFASukOOE/faNvqoWjy6A+jYX54ek6XmJOn
	 omBX2lABIvQMtiK/T86w58cBZ+j+Zw1Im11G/QcDJ/7lO8ZnDXvsxKhvgTsIV1QJRS
	 SPx4lotG3UlgbEzmZGcQ0T3eyZCUPGjctlXtyLTZCu951pj0ONHQW8En/4dIznU1N+
	 CZuIpNnwJ14KQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CF34382199;
	Wed, 16 Dec 2026 13:41:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DB4C4111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:41:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CD64260874
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:41:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4uk6buPzoakn for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 13:41:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 02FC86087E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=mhaba9yV
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 02FC86087E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:41:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1921B43CEA;
 Wed, 16 Dec 2026 13:41:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 542861F00936;
 Wed, 16 Dec 2026 13:41:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797428474;
 bh=g6YiJFFQzDf4AAREpbnVM39JwYRVHuUqyuMaWI25dfQ=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=mhaba9yVFkuAEj7wjtDgbOvGGGHboXKmPWD270cs9E5Yp/Hl82wNlX+H0jrCTIXNm
 1X9WhWsakgOqMerM59YjOmPRwRts3K9elxEfjkfNcM7aEo3WKZubqWqtF/gMRHO7fk
 /OegZvRFsde5O+Pxrb8cwa6qzV6knrvCfy0petGO64jZapaOUG9pn0XszI89nQ3JjE
 4sLxcwQS3UBnmMR5bQgbWhwVMXNYsLy9Tj737l+RYSLd5GvHa6Fa+yZw4YkhW3Tpcj
 sQA5VqQ7RmURqdcka3EQKpEmCsYoVpf0oKW6oUMrX8y0XxaMk3EY9C+r41NoucDn3A
 0/Z00nftmHkdg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] soc: qcom: smem: check mmu_status before mapping regions
From: Sumit Garg <sumit.garg@kernel.org>
To: Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, u-boot-qcom@groups.io, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Sumit Garg <sumit.garg@kernel.org>, Tom Rini <trini@konsulko.com>, 
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>
In-Reply-To: <20261203212019.1628891-1-tyler.baker@oss.qualcomm.com>
References: <20261203212019.1628891-1-tyler.baker@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:11:06 +0530
Message-Id: <179742846684.2855751.2902002604244514239.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1117;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=jD5LPAxSh8TwlNNCOLiIbBsoIa/O48rIBYtTYPnHX+g=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVpnzzvte1/cNtuzmfTrX1v/V9skDn1Bbff3ZBm6/E/
 f5gGuHY21HKwiDGxSArpsiS+vXbtG1C/2pDrU7wwMxhZQIZwsDFKQATOfmT4X/GgUxRsXtJf6cU
 bdO2Uw2/72tS/eD8x0n7DizdsX/fm2vnGf57r2MXt095muzw5rNy3NSZhf8/Lm9nXLwjVVRcMrb
 x7i9eAA==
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> qcom_smem_init and qcom_smem_map_toc use dcache_status to decide if
> mmu_map_region is safe. dcache_status only reads SCTLR.C, which an
> earlier boot stage can leave set with the MMU off. Before relocation
> there are no page tables yet, so mmu_map_region walks an unset
> gd->arch.tlb_addr and hangs.
> 
> This shows up when U-Boot is entered at EL2 from the Gunyah exit and
> the board reads SMEM from fdtdec_setup to size RAM. qcs9100-ride does
> both since commit b0f80cb42ff9 ("dts: qcom: remove hardcoded memory
> maps"), and now hangs right after XBL. At EL1 SCTLR.C is clear, which
> is why it has gone unnoticed.
> 
> Use mmu_status instead, as Aswin suggested when the driver was posted.
> 
> Fixes: b429ef216098 ("soc: qcom: smem: adjust for U-Boot")
> Suggested-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
> Link: https://lore.kernel.org/u-boot/6ce5b9ab-d6b3-47d2-81f9-56b4ee1edc67@oss.qualcomm.com/
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
