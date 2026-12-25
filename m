Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2738F606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 07:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vH7qY9mu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvuXkTHf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D9FF640689;
	Fri, 25 Dec 2026 07:53:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KrgsgXFCV4XD; Fri, 25 Dec 2026 07:53:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 45E304068B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798185198;
	b=KL5QSrn9f3nFkgf0m6J/1XgY5c47jcjDqSo2/uCYTU3TBC3BVUEVGTrispapB4eNTI11
	 z+sw8esd/b1UjkRC7pNR4ND8Qx+fEEsVK/X5ahKkxpV2i/5CfxQ/I+xMSuwAVz7niG1v/
	 8sdKGJNmty9yCIY7QFXp2pDfl70Dkjp8NO/0w5+7YZi4wA+gvGGeLM5g6kIOGz+0By5+5
	 jWuXgozC7v+G85yvXAfYI/4nUXFSTR9sh0E9WaM1fvaFXdWA7BtIQYH1xfRbf9dQIqpG/
	 21yLLas/w384qFOtjTDT0NijIrQ9eRqOZ95hOTcIBG8NJmA6mtDe1E8+2IJMStzNwUQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798185198;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=W0UZ/sIDuUDPAN9mQu4X0tiGRDNttx2a22JvqKsVSdI=;
	b=cwdb5gvfrlRTYFGI8SShAJRhcAYyE4p7MKlugqoY6pXY+k7UxFNYPFJ/C1SUuI3LBp37
	 DlwvwnJ1G5AC6iNzPtj3XeLb73dYSRDDFHqUPQiR+1hJbuxV7OSNda0sGtP1w9ZaGKPPE
	 XXUeFjSgnmgDrlxvjEOLvVtA1QvrbwNCugxni9RragX0Ptg0lMApeC1qfCcX61fGGhLju
	 KWSDx3btCvcuaunogv+o3HNxhYxZPtX/t7BCfQgL1mAqhyrmXNErEYDKCOhCl03UESimK
	 G36Xi2XRwboG9VGPmVDCLcPEoCRrSnm0y9xEeCqy198FdoUmEBG/P+ZcOEVfECKig1A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798185198;
	bh=W0UZ/sIDuUDPAN9mQu4X0tiGRDNttx2a22JvqKsVSdI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vH7qY9muQpwwkGSNO8B9WAh4ONnbhU7QQjwKsFC8u9veHQ5YQ9YYO6+JuD2CuoEiF
	 ukqsmdeLXmbob4nPXTe35jNC/pwPx4dSSDUX4a3BLNx2NhKYxafqJN4VTchv6uRRdg
	 ElyS3F4ilgX/Yn7liojYE3TQ5icLiCv8uUMPyRo4+CKqIavfZqBnlTcv63G3MtB5y/
	 wwTrgFZ57nFh+stzADuXOPAyyAhPd3W61N1iPYsY3JvxERzdcfMNFYIY/RjTltrLCm
	 da+HWSBAMsby7tVH5S0plj+fHy+29f5MoZQa7s4DxM7kNmClx0F1uM69MTIVwXPreu
	 YTwo2heDIN17g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 45E304068B;
	Fri, 25 Dec 2026 07:53:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C4B78389
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 07:53:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A9FBC80E43
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 07:53:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SSnkmYxZajHv for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 07:53:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 15E7F80E25
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=FvuXkTHf
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 15E7F80E25
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 07:53:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6269240E32;
 Fri, 25 Dec 2026 07:53:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C5D21F000D9;
 Fri, 25 Dec 2026 07:53:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798185193;
 bh=W0UZ/sIDuUDPAN9mQu4X0tiGRDNttx2a22JvqKsVSdI=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=FvuXkTHfEgJ/AwabsZumw+Q45Q9AcM/CEKk25/jJIQi5AWhoU+7WbMIEMkiquX8d6
 b40EcWnGVM1dD4qn4MojaXdIYJIu7GTUqf3YNhfwnTdX86YAGJA7qHFzGt4wu1NijM
 YjE+9UwiyxT5qmBgpAd+HuHS7gNVi84DV/YsKoFA15w1Q7z0hxVgNc0KDjx4xvVzTW
 6TV275lFdmCuzh2OGIfegiJ6cDL2qWC5k4FGD5/r5udV89ZLTODd6rGlwmVSe0lmwH
 jB9Cl1UfBMzeCBIGhxDqeO5XrN7uCISLTYpqDTEElg1EGWUBcz6NPtnU48l1DKCquM
 uFkL95W4O053Q==
From: Yixun Lan <dlan@kernel.org>
Date: Fri, 25 Dec 2026 15:52:27 +0800
Subject: [PATCH 1/6] riscv: dts: spacemit: k3: enable SD card
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-05-spacemit-sdhci-com260-v1-1-76fd472c3536@kernel.org>
References: <20261225-05-spacemit-sdhci-com260-v1-0-76fd472c3536@kernel.org>
In-Reply-To: <20261225-05-spacemit-sdhci-com260-v1-0-76fd472c3536@kernel.org>
To: u-boot@lists.u-boot-project.org
Cc: Yao Zi <me@ziyao.cc>, Tim Ouyang <tim609@andestech.com>, 
 Leo Liang <leo.liang@sifive.com>, Tom Rini <trini@konsulko.com>, 
 Guillaume La Roque <glaroque@baylibre.com>, 
 Junhui Liu <junhui.liu@pigmoral.tech>, 
 Julien Stephan <jstephan@baylibre.com>, E Shattow <e@freeshell.de>, 
 Yixun Lan <dlan@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1054; i=dlan@kernel.org;
 h=from:subject:message-id; bh=pcj08DlsqSAQplmYYv8CQ88XFdJ2Gd0Tll91+qjCCGs=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrLiDRQczyH4A+7BM7IPGJ/wutT71sCmj60EmeU
 Eo9Ym8FYHmJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCay4g0RsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+0pXRAAgy2mV8q/vSpoXaISiFYj0j80rgO2OFVzUX10KnvpGd/a92UjZLWu0
 B8a5yN6gWVNN5phXKNpgNpslQPKewbZTGvBVl4Hs07AOqi04PpCos+/pExbAuRjePCvpgjBj/ex
 uLerBdjn/Z32u+LGS9ykciooxZV+EJwS6+7Az9f/TiDLXG1lNzFKxV2slAiXl2JI+mFvkRa/xpc
 UHlGTQqXrBsC9YR1M0GT7Ea7hD4vKxk0EXYd0XifE+jnGOSSno8BLMIDUoq+onHVwvgDVW4aGEc
 Ee/6T5s/Otl/VIgD76KX9TZk8hbXkNE3nS2cGArwKlScrh7txQlYmPFm7nB8jq8W/x2hEJ7xbaX
 1aPS68J5At32FhuumC7T3cA1iHUkH2/rxC3LuPtl/5LJV4iSyxMo4B+cwqhcQa/PgWmFA2XvuQQ
 gt9vb86v7rUbkdgXXeJRe39F+bkk/A/sEb5u9pGjU+wkZTJogLpitBvS3AOrCU5Nitv4NBqGDxM
 EFN1QPqlfpD6ElIVFBIra4mts6DOCGMtbk/Wq55lHyioWZ7H5JO/C8R74YKgqlmVBiPzFPI6M02
 oPuUiUiD8B0uIxs8NfhjhOFdIxbvrb3FmyU8GTW5xznXxVwltHdp0aFLPaxfVNmFgG59Akipc4f
 RShXZQsjDT3kdHcgBymtcBzHVw55NI=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To enable Micro SD card for CoM260 board in SPL phase, the
bootph-pre-ram marker need to add to device tree, so the
SDHCI's DT node info can be retailed in device tree used
at SPL phase, which the device will be enabled there.

Set max-frequency for driver to select high frequency clock.

Signed-off-by: Yixun Lan <dlan@kernel.org>
---
 arch/riscv/dts/spacemit-k3-u-boot.dtsi | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/riscv/dts/spacemit-k3-u-boot.dtsi b/arch/riscv/dts/spacemit-k3-u-boot.dtsi
index 01194ceb9c7..2a57a9a7554 100644
--- a/arch/riscv/dts/spacemit-k3-u-boot.dtsi
+++ b/arch/riscv/dts/spacemit-k3-u-boot.dtsi
@@ -19,6 +19,18 @@
 	};
 };
 
+&mmc1_cfg {
+	bootph-pre-ram;
+
+	mmc1-data-cmd-pins {
+		bootph-pre-ram;
+	};
+
+	mmc1-clk-pins {
+		bootph-pre-ram;
+	};
+};
+
 &i2c2 {
 	bootph-pre-ram;
 
@@ -47,6 +59,11 @@
 	bootph-pre-ram;
 };
 
+&sdhci0 {
+	bootph-pre-ram;
+	max-frequency = <204800000>;
+};
+
 &syscon_apbc {
 	bootph-pre-ram;
 };

-- 
2.56.1

