Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A3CA606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 07:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=q+RT+Oxw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEITIDN5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D3E0E81FB6;
	Thu, 17 Dec 2026 07:13:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nAhqof-lETdn; Thu, 17 Dec 2026 07:13:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2ACFD81FA9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797491585;
	b=l0kk9Y3EvNx4WUF7z5JuNANGzdUKss+2FCUA7/xxlmx8j0z7aJyL/cP/TRe9p9KIrSBz
	 KO6BrLXJTcaXVgivMPOFyuNGF0zZ7cslZPpybCHhVMb2CRSB3fdCeMfmcIv3yuibGjJhz
	 tUTHEB/jDJp+YF1jAdy42f9+X263cH5Z7dxOBmT2W3ZC1Wl+bVbzbNSh0nvLI0QZZJcCF
	 /6ydVZnamSFJXgH6ewYFKiwtv4bSxEnY9Ec7JXuWJMGGL+rVBG6fmrJLCUry65JUvgLVz
	 opqurWD2tfQRylSmFyJSIGQm7+PU+SUsVPCCilnzv2cBLKVhef0bD2KArVp4vopercw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797491585;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=TnU8ipCyaoKiZatZHneyTQkjNzQzh+dlzK1VP+cbThM=;
	b=E3aFqu5CS6ei9Bw5ZXYjqDY9JfjG4lJ9X/XeYk+xSWTFivbUkrXIhdu7imrnsDltly6s
	 iVB9TMN3k2q1nE69Z4eBeTL9BSTKONZb5T88hihxhiN1QtNMRhPn65mtewOc7SZGhFhGT
	 ZGuDWHrYQVnoPc4NeY/piHl1S3hjM823aVAHCqLntpvqrVP7gHUiLfRiSPLSD7tF979m0
	 KGLbe+ZdSLCu82iQz/D3YHsC5nniFdaV/r1VFCCw8aQNQMNxZeL70777+tvV7A1PTX4hU
	 mZZp//E36Y+07Wqe7Zmhvlig4psF9GN4hXly4bVs2bui1q8QTvKRMNPGK+rQ5T1nbjw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797491585;
	bh=TnU8ipCyaoKiZatZHneyTQkjNzQzh+dlzK1VP+cbThM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=q+RT+OxwluG9rFQCG1DQ/IQdZgNm7AJvMDmMCn4dEhjqlDwGsqxnrUNh1Y8ZDXT+H
	 rnsRx5HVjfUzbKrkARe8MlbbwWmx9CynH/cUl8/IiSRf+XlH3AjHx0WZOVWJMEudGo
	 IhAE1nbL7ivjBtZ3Q4V9FQkFpP77f84j2MBRsZSyfK4uHGa2QL6arFR5yFFv6mfGBy
	 aBLskFpiEv7A6wpt7SqykGR7kbzYcvRMztkIp1DAyXk2FQO1EmhnB4AtvFD65h7wUY
	 BATdsZFEpPSrNhU99Ud+3qCaid9DDUjy3BSarvFivBQTVfB/wrTnw09YQdK6RupfAJ
	 motVLL5iofRog==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2ACFD81FA9;
	Thu, 17 Dec 2026 07:13:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C2871105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:13:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B40BC40201
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:13:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DgTQyVfCGggE for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 07:13:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0AEE2400BA
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ZEITIDN5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0AEE2400BA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:13:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B2D0843C57;
 Thu, 17 Dec 2026 07:13:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CC271F00936;
 Thu, 17 Dec 2026 07:12:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797491581;
 bh=TnU8ipCyaoKiZatZHneyTQkjNzQzh+dlzK1VP+cbThM=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=ZEITIDN526O6+mAq2xp407NOl1xV4DvslDYF1NgfABz5dFbJjpU1Vp9PXSSQ7kfuj
 eAMi2bgRBwkWtlJ4XCXIkurav5PoczW6dfl+CmOa2sQcliIWouPW4mDEMH+jjb/VQg
 rDVixHxl/vTD8U+5yPye4UuUH3QBFwEM8lrC2RNVvTz3t/V6pUtl1gs5qr3YfJ46lY
 M+bgP2CvETOfWzhQrh2GNRTXaaRl3mchjAl5x/PXJbdlgX1o/fX4KlmDyhBGzB3iBS
 L82+WFqVitlGPShrhippKA32r6QvnoXEPNxQJLh/5kqZOqJuCoE0hWOYySMGbZX5ys
 An6if0xSKZ51A==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] arm: dts: monaco-evk: Add qcom-hwinfo node
From: Sumit Garg <sumit.garg@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
In-Reply-To: <20261021-monaco-hwinfo-v1-1-d28858f6913b@oss.qualcomm.com>
References: <20261021-monaco-hwinfo-v1-1-d28858f6913b@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:42:56 +0530
Message-Id: <179749157615.26825.13128773984058877084.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1088;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=kzZ3Pb1YrYI7Nd6XzesFjRpAtnWYXuEhTAsbVCxpllc=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVu6t/3rr8PObVPIupB+bxz5wv/n3Pt33nr+x9WeRwo
 jNFvqmzoaOUhUGMi0FWTJEl9eu3aduE/tWGWp3ggZnDygQyhIGLUwAm8jae4Q+v+9ouTtYqiYn2
 p3x/OGwtl1G+4GkoMMn68e0pkSfY84sYfrOLe/B++XNkwuS9YiELHxzf8ODYVjPLfPY64V2Nrxs
 TYtgA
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add a qcom-hwinfo node in monaco-evk-u-boot.dtsi so the FIT
> multi-DTB selection code can read the boot cookie from IMEM and the
> HW version from TCSR on monaco-evk.
> 
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
>
> diff --git a/arch/arm/dts/monaco-evk-u-boot.dtsi b/arch/arm/dts/monaco-evk-u-boot.dtsi
> new file mode 100644
> index 00000000000..ac44b00677c
> --- /dev/null
> +++ b/arch/arm/dts/monaco-evk-u-boot.dtsi
> @@ -0,0 +1,16 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/ {
> +	qcom_hwinfo: qcom-hwinfo {
> +		compatible = "qcom,hwinfo";

This depends on the FIT multi-DTB selection series which is still under review, so
please send it along with that series.

Also, qcom,hwinfo isn't a documented binding. Rather than adding a U-Boot specific node
for every board, can't the code just look up the IMEM and TCSR nodes from the upstream DT
by their compatibles?

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
