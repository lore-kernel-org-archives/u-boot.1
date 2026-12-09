Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6247F606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 05:18:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RB5TFKr2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BSvBbSjl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 31FE54054D;
	Wed,  9 Dec 2026 05:18:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9tI5kxNorS06; Wed,  9 Dec 2026 05:18:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 83C744059C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796793496;
	b=pxj8t4ixCAdjMsjzmd4t4xiwZsmgwlb2ND5q8xkGCcsg/jkKieEekTe+fTgsrryvREYK
	 EbdL19MAki0Ii0eNwWoTxBLaEzPtp2X1AgATvhFcZhVNqB2qi4Utj0xPF/33QH1VwaJo7
	 x74aKXrTeRGZXjLvhxe0dbNluzxpoGP0Tqw8W0avqTDG/NS22+wBX3/jj4eWq8o/qoQpd
	 Q5YjzaRdn+H7oXLXwsVveKtRbaZbhWnKXsx+q8d04tWbrcy13NXMc2vsOZRBcP1jW9jEF
	 MDrW5bMTk0GtLqkCPOIhfwcmSauQ743MB9mXqvN65DgE9b+C8vnmv7SLUlew9Zl77Zg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796793496;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=e47ag+FcJgufBMCJb8b37LfS4kX4LaGvkUJYbgEzkcQ=;
	b=HOnGTbAVdYEo+DnZS4J8ZNX0JPWBxzaDqZcZ4YV2on/nk0aEfmczFT+y7ZeCUI1nsNnq
	 D+eAH/2oUrbY1ti+BpkGfltN3ze0SNN2P0xV44lgM98OVLTtGX93qRJm++/XW5VdwFyLB
	 p2ABjdwwQ+snzwD4ZDeJcSlQ1TdVDS19UIE4MDbyZmivIE7GkWLTEDgE4G3n+hWJLiQCa
	 Iu0SurK5fhMFIYmYjlVcruQJvpgkWcEQKn6thnzS8dTrX14LQqhfA5bnjeNLv3NrXcPYo
	 X9lfbrZWoNsXLFAfYnVtGIN4ksqJ6bJNsaK//WszBtsiuUQtz/o3pnPB7c3V5jwmp9A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796793496;
	bh=e47ag+FcJgufBMCJb8b37LfS4kX4LaGvkUJYbgEzkcQ=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=RB5TFKr23bU3ERNls5gxok5+zMFrACYP8X7alBYCnWZBWUVus3DWhgxkbopY21PeO
	 DmyiYvrbxu6zLRtM7ymVagUNjpy2c0GuAoYeJB1kurEcOtf9RCnp2vhN0dQTCKSnde
	 7fv1/RBkWPiPWtQSCgVcwFTezEDBL3clAxn0rQ18bpW6B9BSy/Qa7ppvLgWdNbUqAK
	 JEHx2yxRRfOCV7iWQUWNQIwuq8E4zIqInK1jq2r3k8Etghq9kM7WPK7X8chyZZw4/F
	 2zrgxv+ohSy/ypU+fiptOqPDNX5qiMLj23P6g2SgyN0dY4kzwZ1jCMElSFOP+mZo4s
	 BlVw4sy5Ulrgw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 83C744059C;
	Wed,  9 Dec 2026 05:18:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CE72E1BF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 05:18:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C071760720
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 05:18:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tp00OMSi_HdW for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 05:18:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 32E5E606D9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::42c; helo=mail-pf1-x42c.google.com;
 envelope-from=jim.t90615@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=BSvBbSjl
Received: from mail-pf1-x42c.google.com (mail-pf1-x42c.google.com
 [IPv6:2607:f8b0:4864:20::42c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 32E5E606D9
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 05:18:13 +0000 (UTC)
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8e0aee413c2so306403b3a.2
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 21:18:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796793493; x=1797398293;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=e47ag+FcJgufBMCJb8b37LfS4kX4LaGvkUJYbgEzkcQ=;
 b=BSvBbSjlGl95D/1VJ7vAIYcDL7OuADQzqxeOmkBw68Rxm03wwLY9n4CxPTELK0HTjJ
 rKK5JQ8ebeldnOGV4gv//cxvNOPhHKY8hwDcSsXNWTIMFgxaUddwb6HmH29WV47DhgKY
 f8sGMD5I0jm72RxLCPPhNQSlqY2sKtNNP3pNiCUMMMJTtPmmGYq8vKUYY0NUQ2Iwdy6y
 qOx4rK6OHy9h2YOmGhX6DfyX8WTu8wPEUKcgV9u3x937s8c+VGHroBfOUmf+MlylZNAm
 ghMPvWLepc9sGZFfpqi6Ep/mMG/ro2rll97o7WcfPYKUccMFR69bpPll9hDGU3EFs7GU
 5lgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796793493; x=1797398293;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e47ag+FcJgufBMCJb8b37LfS4kX4LaGvkUJYbgEzkcQ=;
 b=W+SnRMQ6XBHAcI4NOAcY8EiCiRd2/ar1IKjQ29tKlOoC7xuysNP2vu4vRDauOSISrV
 hNAH9+wyUCN8ClJ3mqP+pfCsskG/TdgoaXfl1Tu/7PD1dQXlHf/SdOt5E6wJH6Bsrqrz
 qLxamlg9U18CImninfeyD6hZ9dtAR1Nl0QCv7+FQxGqzONN0OgH33EGdjKNT9h2heY6R
 9leIofROZ4tkpDF2bY3oXmoJlZurla6IybN9y/75Bqh2EyFTQ9gUH/qtV32SxQ8E4Y0s
 hek/RR1iEHjqcW8rSIaODfmZTlmDJmFbEMSjSHnWoeNXwpoYyI5ibVYqJO8A7SUxcNx5
 vELA==
X-Forwarded-Encrypted: i=1;
 AL+hErFo0rKsXRLwPfnwHai+fVsI6flpfLhnUiicXkkX7N7Y0/byj9zo/AIS/Gi/To4oqcSeVW8OVNk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF/IRmgiPMH2BSM038X18Rc/7xLzyXCOd6hH7EluaWmVTd1JOkL
 4HWRmnorM/vmKsBabb1qIOluIj9ygm21JkUr6pFoxZnnPbZfvVdK2qL6
X-Gm-Gg: AZFdTZdZwhQeVEQHyvZS/rdEHuGu/JD+N1VLXT++0Fmy+H3Ii+3TBap51uXQNr37JHG
 SrTvsRCGsrCue05ApPn5efIki6nAaC4u0by6L16RYN1fvAnPh93/WaI29frYFVSP1TesFTwCYvL
 aDGSv4oMIuYOYHC3SfvK/Mp3tPNloQnon1yefhSZIiVqqKeFUgkD1VQNQKpZOSVYtxKNpCHR5ZE
 2Kg3/5S57mFS88S9yiISMm6myEXZPkKna64yHvQ7/Ssz3vQFKIFldju6VeY6J3TOsoYRjkmJXSM
 xORuahMq9ZyF74U+ugQUaSSZOKsmdGID4Jt8TrJ1VY2kS5Y8mA2Q+7NeE2sjkuq2xbxZiEJWtRE
 S49nwT+jzCGdBogOSFO0DwBE3GWEFCHVCJIa6cQ/+CHSgph+XFyDDZALS2O1Z1NqP/n4qY6SSfc
 vNv5jnGD2xGNvh/Ps6nNecmeIKPfYA9KNyyGXZi1IDD+Ie43PfLT3AWemb7s65KaA9uBCMZB+pl
 ihi0twEYNbhy8DaM2XspU0akXUGDIVslujnRHk0+6jBU+vVq22bsiH16B0cdlLLKB68XiD03Vx9
 dvK4jW1rkabz5z/SMpNBsKw9T84tg6URQb+q0t8SA7c1nkRHApSsuqaS
X-Received: by 2002:a05:6a00:4b54:b0:8e2:1c28:59c2 with SMTP id
 d2e1a72fcca58-8e4ff1f5457mr1984217b3a.30.1796793492750; 
 Tue, 08 Dec 2026 21:18:12 -0800 (PST)
Received: from cs20-buildserver.. ([2402:7500:502:1f:3a41:debd:4113:989])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e4f5ee83cbsm883180b3a.0.2026.12.08.21.18.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 21:18:12 -0800 (PST)
From: Jim Liu <jim.t90615@gmail.com>
X-Google-Original-From: Jim Liu <JJLIU0@nuvoton.com>
To: JJLIU0@nuvoton.com,
	jim.t90615@gmail.com,
	trini@konsulko.com
Cc: u-boot@lists.denx.de,
	u-boot@lists.u-boot-project.org
Subject: [PATCH] arm: dts: npcm8xx: Add PCIe root complex node
Date: Wed,  9 Dec 2026 13:18:05 +0800
Message-Id: <20261209051805.3428411-1-JJLIU0@nuvoton.com>
X-Mailer: git-send-email 2.34.1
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the PCIe root complex node to the NPCM8xx common dtsi, disabled by
default, and enable it on the NPCM845 EVB with the PERST# GPIO
(GPIO120), a DMA window covering DRAM and a Gen2 link speed.

Signed-off-by: Jim Liu <JJLIU0@nuvoton.com>
---
 arch/arm/dts/nuvoton-common-npcm8xx.dtsi | 16 ++++++++++++++++
 arch/arm/dts/nuvoton-npcm845-evb.dts     |  9 +++++++++
 2 files changed, 25 insertions(+)

diff --git a/arch/arm/dts/nuvoton-common-npcm8xx.dtsi b/arch/arm/dts/nuvoton-common-npcm8xx.dtsi
index 6866005336f..9707fe3bdcc 100644
--- a/arch/arm/dts/nuvoton-common-npcm8xx.dtsi
+++ b/arch/arm/dts/nuvoton-common-npcm8xx.dtsi
@@ -79,6 +79,22 @@
 			status = "disabled";
 		};
 
+		pcie: pcie@e1000000 {
+			compatible = "nuvoton,npcm845-pcie";
+			device_type = "pci";
+			reg = <0x0 0xE1000000 0x0 0x1000>,
+				<0x0 0xE8000000 0x0 0x1000>;
+			bus-range = <0x0 0xF>;
+			#address-cells = <3>;
+			#size-cells = <2>;
+			#interrupt-cells = <1>;
+			ranges = <0x01000000 0 0xe9000000 0x0 0xe9000000 0 0x01000000
+				0x02000000 0 0xea000000 0x0 0xea000000 0 0x04000000>;
+			resets = <&rstc NPCM8XX_RESET_IPSRST3 NPCM8XX_RESET_PCIE_RC>;
+			nuvoton,sysgcr = <&gcr>;
+			status = "disabled";
+		};
+
 		fiu0: spi@fb000000 {
 			compatible = "nuvoton,npcm845-fiu";
 			#address-cells = <1>;
diff --git a/arch/arm/dts/nuvoton-npcm845-evb.dts b/arch/arm/dts/nuvoton-npcm845-evb.dts
index 5d6da401b7d..0661ccb102b 100644
--- a/arch/arm/dts/nuvoton-npcm845-evb.dts
+++ b/arch/arm/dts/nuvoton-npcm845-evb.dts
@@ -247,6 +247,15 @@
 	status = "okay";
 };
 
+&pcie {
+	pci-ep-rst = <&gpio3 24 GPIO_ACTIVE_LOW>;	/* gpio120, PERST# */
+	/* RC is Gen2 x1 but trains at 2.5 GT/s; retrain to 5 GT/s after link up */
+	max-link-speed = <2>;
+	/* one PCIe-to-AXI window covers all of DRAM, for NVMe / e1000 DMA */
+	dma-ranges = <0x02000000 0x0 0x00000000 0x0 0x00000000 0x0 0x80000000>;
+	status = "okay";
+};
+
 &i2c0 {
 	status = "okay";
 };
-- 
2.34.1

