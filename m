Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85967606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 17:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=C2vxuCHh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHCuqwk4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 628EC40DA6;
	Tue, 15 Dec 2026 17:16:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0As6jssv2C6d; Tue, 15 Dec 2026 17:16:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BE18C40D9B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797354998;
	b=H0rHvbHkAzsmsZv1CJqBwBtJvLaksPK+H7ov52jlIyAEJ8AScQVoo5qfQoMOZZCI/sUF
	 l8ffh/R0c6ZMKO0UHUxQY0T8Ck+2KrrNWMUaFsjEumvgfFw62BZUtlT9ZbpX77/uTOstY
	 Oojs9+Sc8supIfRdm+aYhCNBp7YotCT0hWHf/tEt+Q+xYvDAr3UpkC2h+2HCTWfeaIkG9
	 KKQsPtxdFZ0f11vI46qsiY0taj6qsZ3IC1Al82Is9bsgVjGFggAscTzmPMIpvSm6+rf5g
	 DKklB4uye8nCvFxQWm5xnA6NLP5Ozu5ZGXlPUzP0F7To/8S/N/LydifYuyAUE3P+KZg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797354998;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=sqUqoc75y0QTB8rN2K0R17/SxaAQV3Z1YoeDaTq4IRQ=;
	b=RVJ/GgJM06DRhtNfZBN3bt2FVaFTHyBJpkUT1f2gRE8VFY27dojptb15NcdE9p+Lsv9i
	 vA3NJnEMUrov3FbqtB+aNJ9dpX4oitJ125EAOIGeOrakANwsT4GiwV+xerNMA3K7LO+R9
	 hx0WLGRkuj/japPtuirF3OdhSiFNQqAyWCiUKSQAjshKE3RwQd2bIA4WMR3V8xAS08GqH
	 M3mzelUp5Yw5k8sX04/IL13mIbk+gLRYM+pHovDvA3mTcnYVmhI2z76SdFvCe9g4b+uUC
	 VdaV/cPXubwgYgNYGwdtYF9jbhOAnJ7iqVXyEd24pUnz8W7lIXzg5wuIqQbO28NJQTA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797354998;
	bh=sqUqoc75y0QTB8rN2K0R17/SxaAQV3Z1YoeDaTq4IRQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=C2vxuCHhsLsz8uTHsUY4i4Gr7+eVLYoZH8fbsAoAqY1pIaf96uzrzhXdhPh2iBF1j
	 s2sLdLDkwtswLNVDo6woBQR3Et1+YXxI3RabXckG/nvcEu9YTqO+Vk87VTkvZlW+Tj
	 GfyS9+U885l31u9WWWaFWkY2cbqxiA4un78qaeiWfKV0KlimQdi00p9Q0rkjC2MlVO
	 pWBbuw/lp2MgnF5aakKDZBb+tMUdwk1cDCJfrpm+3gAx/6rWsiJYb34NWge6PS38Z9
	 RQDF3xOVwlOaVZLsIdmHtSR5Mkk0ENqyLsxq0YMDkAIxHtld8CFd1UqoN275gHfYrq
	 O7hwJ11Ze9OWw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BE18C40D9B;
	Tue, 15 Dec 2026 17:16:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 91A1C4AB
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 17:16:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 77D18400BE
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 17:16:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XvjTC9b8UgPT for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 17:16:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E8CE0400E4
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=conor@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=lHCuqwk4
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E8CE0400E4
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 17:16:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 61B92418EE;
 Tue, 15 Dec 2026 17:16:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C8811F00936;
 Tue, 15 Dec 2026 17:16:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797354992;
 bh=sqUqoc75y0QTB8rN2K0R17/SxaAQV3Z1YoeDaTq4IRQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=lHCuqwk4pGbnyvR83idWrumgYBhsQc3aku60CIt6hm3/GuRGpax+1YcRaGuXkJw4I
 z0lKhXOtlkNTHgbrqkaYpGEf3RApdZIHn2qJbXG5ty8VNSTWRkEiZv1G2VhG8HhUHy
 ckBB3LJQDHNf5T9B2JVIOAQ3VITFegr4YmGCPcsthFOzpTosUMPiyghjBj7uRl28R0
 M0kaxcFtKUqgDdobLzD9AJe5VQ4fababZXxH8JCA504f2kcATQkbldwh2O2n8SRT5T
 yHyfVckzMGJ+1BQE7e9sQZa2UvdzhQG8SQvvH1OBZOsLpLe94wDPX9ijZSYM2HZzd9
 IyZ25N1XfnFhQ==
From: Conor Dooley <conor@kernel.org>
To: u-boot@lists.u-boot-project.org
Cc: conor@kernel.org, Conor Dooley <conor.dooley@microchip.com>,
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>,
 Yao Zi <me@ziyao.cc>, Tom Rini <trini@konsulko.com>,
 Jamie Gibbons <jamie.gibbons@microchip.com>
Subject: [PATCH v1 5/5] riscv: mpfs: imply pinctrl drivers and subsystem
Date: Tue, 15 Dec 2026 17:16:05 +0000
Message-ID: <20261215171608.2884526-6-conor@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215171608.2884526-1-conor@kernel.org>
References: <20261215171608.2884526-1-conor@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Conor Dooley <conor.dooley@microchip.com>

Imply the pinctrl drivers for mpfs, and the derived pic64gx device, in
the cpu Kconfig option for the device. pic64gx is not an FPGA, so
pinctrl is mandatory to access some functions and going forward pinctrl
is going to be mandatory on beaglev-fire board for access to sd-card
due to some FPGA reference design changes.

Signed-off-by: Conor Dooley <conor.dooley@microchip.com>
---
 arch/riscv/cpu/mpfs/Kconfig | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/riscv/cpu/mpfs/Kconfig b/arch/riscv/cpu/mpfs/Kconfig
index 2f1855019f3..dd453bc38f1 100644
--- a/arch/riscv/cpu/mpfs/Kconfig
+++ b/arch/riscv/cpu/mpfs/Kconfig
@@ -35,3 +35,9 @@ config MICROCHIP_MPFS
 	imply MPFS_SYSCONTROLLER
 	imply DM_RNG
 	imply RNG_MPFS
+	imply PINCTRL
+	imply PINCTRL_FULL
+	imply PINCTRL_GENERIC
+	imply PINCONF
+	imply PINCTRL_MPFS
+	imply PINCTRL_PIC64GX
-- 
2.53.0

