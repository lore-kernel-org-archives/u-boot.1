Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F3C4606A68B
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 13:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aLGpLOAd;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=GsNoMZQe
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A386C61BF4;
	Fri,  4 Dec 2026 13:59:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zckQDhKat2xb; Fri,  4 Dec 2026 13:59:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EE64061772
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796392765;
	b=rFDLoDfwYiJTohpw9efv83kVpMgqEZUNluSjCio8mWNS3yTER5u6c0EIDj+MnYS3CzJz
	 D0iheOVKK8r06TrxBBRYpJkyMEk9Om6jstpHY2UYEMzuTs3+OXIbE1EeDy4MuYi5zh8/X
	 sngV58MkjwAGZQcWiVTyhVZfQbo2Fp4NhB8asr7wCy6ccI1WGNyZNI/jOCCxifFo0siob
	 XSS5o5OPKteaPB0IUAelqm3HqEdSti1HKCcZiF9PkhFFLOG9rHrpQ0BMkMujZviE6Q7wO
	 Mqm+Dy1vQSCUK0tHUm2xoVPnq7fH/fKw3TswS11mM9uoZ8Gxg86etXny1tDV3sucRgQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796392765;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=6+kAxRaJwGc+hf/V9MNDTqYjwBrqUvF636cjXERFVs0=;
	b=IDNUWNlC8WQM7tThD+YJ39+E0UyU64cqn1VL3ByyAaPq+Fb5R5qOMOsVXginfX7O3tWE
	 SBWWSX5j5PRc4JHb8iMbwsAJ4sd9+j6cnielb616F/1eRqhFbNmNd+MyeiEMlAnNPERUt
	 6KnCi9GKTWVZXR5Sing1YEhsqcAlC50wOtx2DyQgbiKO81Ro6tnnT4ji5dOgcbxwHWl8h
	 6v7pGfTYwK8WcnX4XT0rc/B8GBeZKH7gxMOe3c5JyTDpxvXM44kODyx7ZwcC0kQT3lZdv
	 v1Z8nTZcnvio4II+JFFMi0lww+ZgqVOilXGdEXsZQbdR9hmYjlf7D5NqaxtibJp63JA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796392765;
	bh=6+kAxRaJwGc+hf/V9MNDTqYjwBrqUvF636cjXERFVs0=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=aLGpLOAdAzolJ3vPstyGbAvi98MBbcDOu5qBqgzxnqC8CeNWXfgfBoqtYydt0zejv
	 D6imCIfrPDM7+1LUw6QTkCDd6oIAXsx9UrvzCPV/5L8opLDcCcY0WoHfHrhaD2VJHr
	 xLABVAIi6cd/qnzmRWKwU/9spR4JGbmnAK1eTk0gZluDcY1CD4STI5pxrt+wphLK9P
	 c4CRaZAET0wMOlnYOzkFzx1NtO6Kvxm4Pr/QKWffSrzusUO/GoAdbHnU89jl9Ag5rR
	 rRexPIfKIN+llLv54cEfzkO/u3ZORj9iXkb7Ps26fCX/CxJ4Fxp1q+UVsrBJfuEoRD
	 liYCwxZPGd2Gw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EE64061772;
	Fri,  4 Dec 2026 13:59:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 529409BA
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 13:59:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 43EAC40DB5
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 13:59:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W1Y6yWj0BRwj for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 13:59:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E4D5740AB1
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com;
 envelope-from=heinrich.schuchardt@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=GsNoMZQe
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E4D5740AB1
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 13:59:20 +0000 (UTC)
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 80E8D40F9A
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 13:59:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1796392757;
 bh=6+kAxRaJwGc+hf/V9MNDTqYjwBrqUvF636cjXERFVs0=;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
 b=GsNoMZQesVMSSx7WOT7i7m5/ll11qB8MJMSdTfag7YNd986jwXIMsqKXEcPwjZkvE
 0WIie31oUSkB92s4fOS6TrTdRuJUZBk59utHN/N0I2yCRRqzzPljoIWfyZ26FuHB/j
 ugW41vOnwtYFNt1+t8nrxF9fEJfG3zEojyxCaOwDQoUU6iB6ag3WwfbHNzwCxNu8BL
 uYg10hPHEl5Yx5EYUbS78qUq1IYbj9d8Tq7cH5DQ2bU5ovVRCzGlNI0D8jvD7tk9si
 x9UqqIITOn2Rm1T3yzncsFq1twbnXRympibCqrLPLI0EtVC5iGkdNsrluV9LElr3Ft
 QJPu3VwoScRpne9R94Xo5c0mfXtLIqo0xAbn0eT4nDtpmwhwOYi3iHldwLhqukn19g
 K1Rl7e+EcW7LMna48KJOuIwhE8ywwB4McfVvjghrz0CDOTUbcVO6jT4gMRH/VtVqAn
 boQEdeMjToivUqjPFK9oQMWvNLM6xiu3igRiJhm4id9+lyjSxg6LbBtmxv7ZsZapPJ
 UGUtu9OAuHTAnMG0DvGVYoJ+QPdjkGrqS0lEXP9ukDSGUSTUdC1XVz1IXgAP76nhQ2
 CLpfhfgOY+Nb3dT3QkTte56/AFfB6ahSJ3XHC7rS41nbuJlI3ugZBnXXtY5oVadtiH
 fxDXiFef0IOWXZ8uy9uDdhDs=
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-4925ef75fc4so684492f8f.1
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 05:59:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796392757; x=1796997557;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6+kAxRaJwGc+hf/V9MNDTqYjwBrqUvF636cjXERFVs0=;
 b=Kg/x4CbkCxn4EybnvT9cWxET1XlDyhKYEVYqfXo89dMYIMGh7g8f9c/+SoucnCw10g
 gvknn8+oCML1S3R4wa8LUYBzzbiEuTB6+KbN5Sm4TfiiyQVnuuQRwu7kno6dZ8XCSdD/
 29Tb3wLrYOQf3y+24Kt231SecuhIrFBPidjRH/mV6IlxQ23SnnJrOPF4f3hiD9wi1u6B
 5fdgIQzxnzNzcmm6Oz1ogRn5bE/JcJeZHqMCb704W9dl9otI2oodEegwGoro8ZgG7NCX
 unISJAXS47dfWXMcG4aqV5PC+fIlPlXCS3iSH1mYcxIdlSPVeuuO6I/hYN6KbPadtZZz
 qPJg==
X-Forwarded-Encrypted: i=1;
 AL+hErHE2lqXWGh03q37IAII18UYm/O+7KPC0DnyHtSWFmUHGJMhCZ5EN5ZLlxlwjWae7tELN60OT+c=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/KuDhvK0La7Di1yiO0QaaTijDI5dXnmfymcGHF0Ztg1PCh6IjQ
 2IsWnMtd1TRwXwoULU2c3nrviziL53CnDKTskIU97gAlooasBrWypdoiAbAbqzoHQC+fhyFoPxE
 +tgoLUgXe3xrpE/rXbhgTOcfLbt4nsIR4SzvJoBiL73iVM5DK+OxPLq6oL+bji06AMlTsbPFq7j
 cUMSQZSTus1A==
X-Gm-Gg: AZFdTZcOiK2ApEKHdCSMxKkEYvgC4M9kYmB7O8/g+san99bXKxY6ZHxQA49QWoobGSe
 wSuAEDTTDWRt0smpT6HnJibx+/eMwq0v67e/h7ZfUuYA8DprbKL+/xxaCpM0+tcW5iBOZmAqIpc
 FjjAfyIdkTVrtoHOZdAJa68KhVdCbhDRzk36MES6o8WSqC9yg+/sRzl4i8iBkctD/UtXpOV0gX8
 I85zT9bGrs9F4I3xv3kPduUQZbWQMuTSr7kOIyzuw82jcFQ/WxCJNeNgNh9D1hkxZne8CNwzQY5
 rFuhjFgD/tdUa/jqG2yRNF8DBuf8EGaDmHzX8LPaqMk6b6UfkhIHvK2ykos+b3fnkHSFqo6WJDR
 MJ8DIC+ug8PIFNJ9rtMIYB2u7Q8bZW9A7fyedpRB6927C6SLiyR5hCRzKyH1fcU2ZxkoCf32BKf
 cwIvC3KqNK4iHn1f8OGGoEduuTnF+RgQ==
X-Received: by 2002:a05:600c:c8c:b0:4bb:6814:7391 with SMTP id
 5b1f17b1804b1-4bbeb8cafb8mr39466575e9.25.1796392757021; 
 Fri, 04 Dec 2026 05:59:17 -0800 (PST)
X-Received: by 2002:a05:600c:c8c:b0:4bb:6814:7391 with SMTP id
 5b1f17b1804b1-4bbeb8cafb8mr39466165e9.25.1796392756697; 
 Fri, 04 Dec 2026 05:59:16 -0800 (PST)
Received: from workstation5 ([2a02:908:1242:30e0:1195:f4a8:52f9:b8d7])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea25cdc0sm59434005e9.4.2026.12.04.05.59.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:59:16 -0800 (PST)
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
To: Tom Rini <trini@konsulko.com>
Cc: Michal Simek <michal.simek@amd.com>,
 Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>,
 Johan Jonker <jbx6244@gmail.com>,
 Padmarao Begari <padmarao.begari@amd.com>, Bin Meng <bmeng.cn@gmail.com>,
 Tuomas Tynkkynen <tuomas.tynkkynen@iki.fi>,
 u-boot@lists.u-boot-project.org,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Subject: [PATCH 1/1] mtd: SYS_FLASH_CFI_WIDTH_32BIT for QEMU ARM and RISC-V
Date: Fri,  4 Dec 2026 14:59:13 +0100
Message-ID: <20261204135913.444510-1-heinrich.schuchardt@canonical.com>
X-Mailer: git-send-email 2.55.0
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QEMU for ARM and RISC-V uses

* 32-bit bus width
* Dual 16-bit chip layout

Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
---
 drivers/mtd/Kconfig | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/mtd/Kconfig b/drivers/mtd/Kconfig
index f6bd9f6f2e9..12e35296bb2 100644
--- a/drivers/mtd/Kconfig
+++ b/drivers/mtd/Kconfig
@@ -60,6 +60,9 @@ config FLASH_CFI_DRIVER
 choice
 	prompt "Data-width of the flash device"
 	depends on FLASH_CFI_DRIVER
+	default SYS_FLASH_CFI_WIDTH_32BIT if \
+		TARGET_QEMU_ARM_32BIT || TARGET_QEMU_ARM_64BIT || \
+		TARGET_QEMU_VIRT
 	default SYS_FLASH_CFI_WIDTH_8BIT
 
 config SYS_FLASH_CFI_WIDTH_8BIT
-- 
2.55.0

