Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8115606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 10:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qLxoKGt8;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SwdJFDES
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A68A340650;
	Fri, 11 Dec 2026 10:11:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yC-mMCXvq1b6; Fri, 11 Dec 2026 10:11:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E9FA240AB8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796983900;
	b=st+CcT9IuYO+quhh76NkUrwQVgXv0cJFaWdnNq26olR4sMUBVkq6aeMX9qNblXJr/fRC
	 k6sMHSCIJeH6OlUmKMUeAhxjO+zvnL2m51k1WEEsyzKTenk2Cbrv5oXOgrzZ81n3opXFu
	 EAZy6GrjLnrZ/feraqJcQkWDAI+J5L8bJkYTPeDrVTefH/PGkJ8wUpm6FISn4NZeP8lvk
	 Gpo6MIUJrIh8ObsCylbOOJua+Yce2AOaC30FVqULWp8ET4ZqAYJJ7fKb3TOgYbaxQlWpe
	 TOsK9Dthli5et7smltm8R+ynSFfmbvcpwTxF836YQYf/8byYhjfWTMOCPX7VxZrcBKA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796983900;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=5oKKg1ktEwajN39F/hKsL1sGGZiUikeQQfXdCq8dOsE=;
	b=j6KaX1/N+Ud0EQr0McRUCLU95Ty/gXeg6NqPSfQYfGA+7UMmSvYcpL3skDre3+anx54K
	 C8YWtJWy7OyWtG5TcKtiPsrylXWhPMHVObDuR3caT2fXSqfxfyRxVKc6bmyULhEckyK7f
	 VCRv/g1LpkPCAkiZEsyCzSboyemPHRBvH20A2xxG5kzxTPO/9ilWUuxtDwCpx2XoFXfvH
	 Pshu/CkC5E1A/2pLY+Qa/RA7GDZ517S7YvPfi3s7cdGNmhIfPOR+ZsIbuYaXZiT9NKE+E
	 xAu/emKriUi/Inb0QRe5Nifu+RFfwwcKVHpDAGkmVN0OajhBK2kFb83trnt7wXnBtzg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796983900;
	bh=5oKKg1ktEwajN39F/hKsL1sGGZiUikeQQfXdCq8dOsE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qLxoKGt8Zii+ybqLG6wp6orJ5OPdr7ApmX+Uh6yIWyLSU+UCyhsNtd/QPU0fn16IV
	 U9fQDc/pylCN4fLbOo/FWetE8SWyN9BTMbVADZBUHik2WQT+ZHqtXq1dtS5D0tFlx/
	 0RLsHZoKiVf4AAe/mLdTX+7NR2FR3vweWIj2G6pKYRrf99EnpFkTt5NoMDMv3CchUU
	 +NP6Dj/fSy7rWXhhYaUnGP3h24lCpALvh4wSHqKpPeW5njMy+JRJ2n5AufOEkYtbOp
	 iaGkUUcXHx0470ZajpI9TxysWLLV4MofEEV+JtYSXVFs01ldx4nsAJnZB/esbyIvdD
	 iAn0hzmulM1eA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E9FA240AB8;
	Fri, 11 Dec 2026 10:11:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A63B2AF2
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:11:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 96E2E60627
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:11:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8u5ddZqsJN9p for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 10:11:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C5496605D4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=SwdJFDES
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C5496605D4
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 10:11:32 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bc1c1fd5bfso6366385e9.1
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796983890; x=1797588690;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5oKKg1ktEwajN39F/hKsL1sGGZiUikeQQfXdCq8dOsE=;
 b=SwdJFDESWVos5iFrb+lvkLz+3+6PE/mZCtLGeRNVnerFucvf12G94aIwiU42n2QhAO
 Xq18DCzrM8665XPZYFRRKLo0f++OmLgE12NjYZFjX/ui7CMHWEIexnnVhLConP8CdOIr
 pLDV6cHPxmYf2FA5qJw5Z+TW5sn6xy1PhJv2fGa9EahsuPkRx0ZTBcVXz11KlEO2NQFx
 63I/o4qqBd2OjFPRkWGy2hrSuMYiLNx48AtL+76OufweP9AN+jIAqK9rUvrWID+4EVFT
 sX6r9c24GWrxoNbrT3oalCHvZHxdxB3rNV/c9m5mSGf0hlH4RyEYqW3pX1kU9e8m8Hla
 aIVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796983890; x=1797588690;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5oKKg1ktEwajN39F/hKsL1sGGZiUikeQQfXdCq8dOsE=;
 b=DaXTcbkxle31OMvrJDZZ7dx5Qgssb5eYWhqz38fjEA7X4gkNb/DtCZyrvmALmKvSa/
 45MZh9RsMhp0ux9ai9qROs1Qzmg3WBU04JwdCyqBB2VN8/nQEyYWeNcTOfTVsHt+gJMm
 WytELtuWnhpV6XYx4mScQHCrsNEoRNiplGObDi1zD2Zn25a2SVvJNZUPBx6xvRujJ35A
 RnOlSMfrIOWf71GNkQMdnGV9P8vwd3rh/HjnLDZrQh8dmJdb+KKSdnXeMPmFlb7KH3PF
 rLoe6lWRoU/CDoxwKpYRJsg6VSnn1Yj9rr9IG3gWKt+RBXh/YiNXqCcuUGkNBwfwyuRI
 U+Bg==
X-Gm-Message-State: APuU4Z/pVlttn3XngxwME9J0KAW3tPydnlwEIQj1vhUYHTT7sArudv3z
 /cts1ZtBi5gUFgnHwFUdB91SImu7/do22ZiJ5489vpHnZh20uwc8BR0qGGk/fOdzIh0=
X-Gm-Gg: AZFdTZd8RDojt5ce5kmRWt9ZqhQhqhSdecNjUQGZBRKV7ZZq/inQODGpWFRJGJ0f/3X
 rQKqFqu546QDOE6N8aZBG9XgOBRkDnfXinxopr5a0gBhi+ZndRMZ7gxdLupAP3LWDEHxrJ7FR+V
 PEDgXiSMnxQ1/lp4Rbl94zaP73qcwd1Cd9/X4HOGCPkkluBmvu5aa1GgWRO3ARx2NgnH5xG3yrL
 KHpKWPn3K5r61pBKSO4+an8Tv1LVYdlmwP4c+wN0+6BnFDV3fMODhbFHXa6PQdHyIoMA93HM064
 D8gy4Zz1shfP/8tLX3B9gKyEd9jxH2RlaNu9fixtG85AUVsbbruINrNoD1iBc4tfLOKb9nvZWfJ
 9zu8GNwZ6aHskdcG17dcZbc0CPxYttgbVCrWscyRj6q+d5XlL8+XqUXtLCkaRMV207BmPTsfKFU
 zIyunckGiZ6r/cWN2A6mROYl2CXMJrGaGNIV2Kz9S8kP8ksGV62GvBSeLd6W+vxtnvkvo8tjz3Q
 a+G+4rR/mO4JPTJFHbsWf7eQzPyW14nmJOqRvVslm0EPcrwxvJIOJd5Dkn1joUCFxBoEsjXu4A+
 FqNAXCE8tHuRf4/3OejnaldTPaPTNtpfnugfjEhx4iIQUln9YHJsbdhKUipiCc/DvLUs25Ms+CV
 H9yXlECqxIRmSJ+sa7+XgFx+39lSnCGw1QoKm1EXwLablz1suIYembxdncuu6jGsQOQQutotZAy
 Jw0vq0MVoimQ==
X-Received: by 2002:a05:600c:c094:b0:4bb:8503:69f4 with SMTP id
 5b1f17b1804b1-4bc27a591a0mr30555235e9.5.1796983890297; 
 Fri, 11 Dec 2026 02:11:30 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3f7dc4089sm1268727f8f.42.2026.12.11.02.11.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 02:11:30 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Fri, 11 Dec 2026 11:11:28 +0100
Subject: [PATCH v3 1/6] clk: spacemit: k3: add UFS reference clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-k3-pico-itx-add-ufs-support-v3-1-5623243c47e6@baylibre.com>
References: <20261211-k3-pico-itx-add-ufs-support-v3-0-5623243c47e6@baylibre.com>
In-Reply-To: <20261211-k3-pico-itx-add-ufs-support-v3-0-5623243c47e6@baylibre.com>
To: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>
Cc: Lukasz Majewski <lukma@nabladev.com>, Yixun Lan <dlan@kernel.org>, 
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 Guillaume La Roque <glaroque@baylibre.com>, 
 Trevor Gamblin <tgamblin@baylibre.com>
X-Mailer: b4 0.16.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Based on upstream Linux:
  8abba78dc0ee ("clk: spacemit: k3: Add UFS refclk clock")

CLK_APMU_UFS_REFCLK is defined in the K3 clock binding but not
implemented, so any consumer referencing it fails to get the clock.

Add it as a fixed /2 factor of pll1_d64_38p4, giving the 19.2 MHz UFS
reference clock.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Tested-by: Guillaume La Roque <glaroque@baylibre.com>
Tested-by: Trevor Gamblin <tgamblin@baylibre.com>
Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 drivers/clk/spacemit/clk-k3.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/spacemit/clk-k3.c b/drivers/clk/spacemit/clk-k3.c
index f4f1bb7bf04..e5ff23ee687 100644
--- a/drivers/clk/spacemit/clk-k3.c
+++ b/drivers/clk/spacemit/clk-k3.c
@@ -1121,6 +1121,8 @@ CCU_MUX_DIV_GATE_FC_DEFINE(CLK_APMU_UFS_ACLK, ufs_aclk, ufs_aclk, ufs_aclk_paren
 			   APMU_UFS_CLK_RES_CTRL, 5, 3, BIT(8),
 			   2, 3, BIT(1), 0);
 
+CCU_FACTOR_DEFINE(CLK_APMU_UFS_REFCLK, ufs_refclk, ufs_refclk, "pll1_d64_38p4", 2, 1);
+
 static const char * const edp0_pclk_parents[] = {
 	"lcd_pxclk", "external_clk",
 };
@@ -1601,6 +1603,7 @@ static struct clk *k3_ccu_apmu_clks[] = {
 	&dsi4ln2_dpu_aclk.common.clk,
 	&dpu_aclk.common.clk,
 	&ufs_aclk.common.clk,
+	&ufs_refclk.common.clk,
 	&edp0_pxclk.common.clk,
 	&edp1_pxclk.common.clk,
 	&pciea_mstr_clk.common.clk,

-- 
2.56.1

