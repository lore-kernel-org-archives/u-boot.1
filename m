Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14967606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 07:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Nh8jHTeX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZbKdOOv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E0E4860671;
	Thu, 17 Dec 2026 07:59:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Sl-AYTCt_802; Thu, 17 Dec 2026 07:59:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 50FB660A97
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797494361;
	b=B+dMVB+0XWw5WCs9xWUu0pAg5rBjm27hEnPejsDbZZSR/d3hxdbEpKAllVfXhKbPAJNM
	 kVgEZHRs73B2i4qW4xf7SD5tOdja9sowt5dbABJnwdwisLZ++8q7nXK9fvBxsCgah/MYK
	 WArHQEUrD6Wo+SmtS8vSBBk7H4Sm+cvbuPE0/ftL/ML7Ls+hBfVCt7HFXRt4fO9v/nn+d
	 bnhxUlpw6FUcKQwihXEoLYDde0Hl9tfNSLwtflFFh7yBaITr0soD4FdpIAZZEG0mH7XDj
	 8JSi7nZsiysiHyHLprxiG+2sBz0ufaZGjTaIGU6ziVMQLbat7LOimrpI97PRV+oyhOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797494361;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=C/RNlbNM7k5KHdDLoVvRQu5Sygf/rZT4vQiriWcxZTw=;
	b=cNkdrePle6fERsUIp1peEUB5szwLhlFVO2NZ9y0lvdDqyHe1UWckHylT+EQBClUioz61
	 6xHRHRryxFnE1WMDO4zLNP0hbHcdM3EW9TRmgvn3ypsgBX5j9kaugj812esqPMzML5jTt
	 /45zv/UEaxpbGE39LL2kPTI5I7JY7DHH7gA196lk9BB1ng8BT8RtlQd/CnLbWgBMMKjbY
	 uUHexM3HUmfzdKi397sWUzrqBg1VtTCJBklDwqC1f9bYDqoeQ//iUbgn2rmkY/qnPmce+
	 d/A8sWn/uXtJIpcQpGUaso6jQTcEPNu2LTfdCwQlrjMIKLa7TGHRXjS9DkyViusZchA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797494361;
	bh=C/RNlbNM7k5KHdDLoVvRQu5Sygf/rZT4vQiriWcxZTw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Nh8jHTeXRzov/vbT1mcSJuDQk0PBip4x85kuV4WC1TOpVn+nMwdlCgnOdauej+YaO
	 8puuF3s+RPcU7npV6jhXPEhKKj4iU7GJ/Fga5TkNy55IkmDvwjbL0i2STC2utxWJuK
	 yPq3WoSCqfJphzNBCJF076+v7iXgRbjNmJB1q51tgeR5BgM77rtOY4KoxD8iSM6B0f
	 E9+Cr2TyYHoq/F7NX+ecsrETmaxz2sCaQwmnuN7UyHH3otbtKryXpHOCOGoh/92E0a
	 hb6f8ItXoAeKCxdYKuULhbPEDSUrks/Yzr5lv0PrdoBkRUPvtfPMIrAcGXKhO0ezv7
	 Dwc9IgxgZI58g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 50FB660A97;
	Thu, 17 Dec 2026 07:59:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 18B0F1A6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:59:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C2F9E8207D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:59:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yA-amGeByq-4 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 07:59:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0A7A2820CD
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=kZbKdOOv
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0A7A2820CD
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:59:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 51E9F4115E;
 Thu, 17 Dec 2026 07:59:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EB8C1F00936;
 Thu, 17 Dec 2026 07:59:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797494357;
 bh=C/RNlbNM7k5KHdDLoVvRQu5Sygf/rZT4vQiriWcxZTw=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=kZbKdOOvpk2CLi0UmmjtXtA+cXLb6kX9mYQRgwPpxoTOxSEvQkhEdzyZ6mYn8SKPq
 UgMKXxgqu5KS1GXQABy0iRrRrtQHhajfLrpWUnZ9cT+MtTDq4dZRzBA/AQK82JAFPB
 tSCdv++5quZgilBgBoXK2qg6K85qa/1nJAAYEfDdBg2nYeAAjtlBrnW1i2hXlAdxks
 b0kKFMo17cdLXeV2onPKD3WCC5TE6cDdHC56R/rZs/K7wZ5JZl8L1EXcg3GFGSuM/A
 PfdyKsSnIKEJL0ddtbxaDAyl1ieEkVK7OXCG9ZZ2mHFiwSwAToSHmpZd9X+MPEswuz
 3R6kMJrXqfo0Q==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/2] configs: qcom_defconfig: enable RPM regulator driver
From: Sumit Garg <sumit.garg@kernel.org>
To: Biswapriyo Nath <nathbappai@gmail.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io, Tom Rini <trini@konsulko.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Vincent Jardin <vjardin@free.fr>, Johan Jonker <jbx6244@gmail.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Michael Srba <Michael.Srba@seznam.cz>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 ~postmarketos/upstreaming@lists.sr.ht
In-Reply-To: <20261127-qcom-rpm-regulator-v1-2-c150ea719275@gmail.com>
References: <20261127-qcom-rpm-regulator-v1-0-c150ea719275@gmail.com>
 <20261127-qcom-rpm-regulator-v1-2-c150ea719275@gmail.com>
Date: Thu, 17 Dec 2026 13:29:01 +0530
Message-Id: <179749434133.26825.6856859363114588791.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=232;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=VoNJPkm5n4xLDizb9pQxd0MFiDpA9tO73MOzoS3X/Vw=;
 b=kA0DAAoW1BqjeU3rPJwByyZiAGsjlkqiP6HIxGKLDImYov2QCSW5AhrkJOlV0B1PDhLzJIUhB
 4h1BAAWCgAdFiEEZfX2lrYS/n1VOsgM1BqjeU3rPJwFAmsjlkoACgkQ1BqjeU3rPJwVQAD/cUxZ
 N4YFgoGyHyZ3Kaa6L8q0ij6Tt3urOAMRb75xbG4BAIRQTYvzLcvP76fgcb02/RRbVxbEs6ze3fK
 mX4O08/IE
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Enable RPM regulators by-default for Qualcomm SoCs.
> 
> Signed-off-by: Biswapriyo Nath <nathbappai@gmail.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
