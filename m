Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C291D606A33B
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 07:02:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XEa/3iSU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ecn/0ike
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9AEAB80F7C;
	Sat, 12 Dec 2026 07:02:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9pr1MYP1WFuV; Sat, 12 Dec 2026 07:02:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8C56D81F6D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797058970;
	b=faZ6lJOKH/bKpIAsX40htDnT3bXwVDwg1RiEzhoRQSZnw05b5jMJst8HUjsKLONf67IP
	 lJn58cZinkg/MKao8RjbXGe9cDOP/65wRoeYY0WFf70j5hWOfSArwNpfpLmBTyRhIvvDD
	 VeznvEr4hI1gc4BSMIm3TpGxN3uBPd/3QN8q4bp/2PVRBXc2hvgIpFt/iMQFlY3totJ2L
	 ggViHYAmSr6hIeV2ZCCwA0uqBUUmC1b9UpFiVS7ek01whOsVGvVZPDUCZijVB/B5rOPye
	 nghUz9XisVP0aB57DOCQJHavD1sJJlSr2FM95J9nyvLI8XspoRRIsvGWDt7sWN/mgAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797058970;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=gq6duIWtvL/eIIMnP0pmIreYFC/FtKJOFyPPVg9ZpE0=;
	b=gL4OwtmQmIkTQ5mNkrlU6sNCLlkqDVWWxKQDAgrUrmMg8j5Edwnv61ecPRN2LMr+rqOJ
	 r8+eoZjm/QxHvKAJR28Dyoufesh7lpfFXCmO+wt+d25A2LMCPL78h7d5MQui9sEkhYLWr
	 HNaT16xBMZm6OOgyg04BT/AZWVeK7fqmOWe2jlD+Y7ka8+3LXKkXkGKnyDCaZZTbAih1k
	 iaBZ0ou+4aQAJv/6672MckNhinUekQz8nMFEvZi88OVL0sAYc/IyByVfmQYHpn+sB+Swx
	 14VC0/AhUExR/VRzXnuCNCqSMjA3CS0Tx1Cpf4tuq7wrcq2kYGuzaO2UQFIfyv5AxxQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797058970;
	bh=gq6duIWtvL/eIIMnP0pmIreYFC/FtKJOFyPPVg9ZpE0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=XEa/3iSUeaKJCZ4nCubta9BKqj73kUALrYCflHWKdNuJH87PYnj8drRYKG+7RK6qR
	 raj1KiLOXSsNMXzQowpSgQ63Kzy8r6O9X/SFWqlgp0IFbJF2xYM2LB8dksnESx9B/2
	 xRdLt1ea1/cgAtlh3vPbdftELHDlPyqck63i34gHE8qGEyzmkxCKOtPtAjdXyW5Uwu
	 wsVNq9JA63xAojiMAKidTA29EoqCZIsK8R5UJQ8XXG3iF5H76e/fR/VaYnovVvDlNd
	 dtercwnYoVuJvr8No5SbnUfguN3GmEIQXJqWLClZTHIAQUp1QOVVOli+fgTAuL83X4
	 UPhgAMC2+tNCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8C56D81F6D;
	Sat, 12 Dec 2026 07:02:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id ED8F1750
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DF5C560B7C
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cDjtFo17G0GB for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 03:35:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 49BD260821
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+guptarud.gmail.com@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Ecn/0ike
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 49BD260821
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A751E40B17;
 Sat, 12 Dec 2026 03:35:13 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id EF2101F01565;
 Sat, 12 Dec 2026 03:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797046513;
 bh=gq6duIWtvL/eIIMnP0pmIreYFC/FtKJOFyPPVg9ZpE0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=Ecn/0ikeFAjd0dcNRbIjY59dTp3qeVTXxSifyQMTsmAZfP6vWc98CchQjDnI3vzfz
 bW3/VyyMLuLiiz3rGWJ+Kqf+3PEoPrM9+/nyirZfphjKng8anpYYz0Svvivq+iVsEQ
 2AN4eWeOX1OSieonvMpVf6IDEtqruwPty3q7oC7hzEg2GO1VL8TjVNrI3JtBLM/sk4
 RDgu6A6RwBn/7fNCQL9PE2c6ZvrmGPv1zj9ICG1qMfgnsWuPbuwZMWSYl4QfL1AJ8i
 7YhLSExh6FNcgncjsGXUrPy/2znlO9iPBhOprSZGE9d/6OsXmH6xgOvjPX+hGS/TEq
 8vL70AX11or2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 62BCF52C4A;
 Sat, 12 Dec 2026 03:35:12 +0000 (UTC)
From: Rudraksha Gupta via B4 Relay <devnull+guptarud.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 19:35:15 -0800
Subject: [PATCH 09/10] rockchip: binman: Emit u-boot-rockchip-maskrom.bin
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-ppp-v1-9-5752d3cc0ed1@gmail.com>
References: <20261211-ppp-v1-0-5752d3cc0ed1@gmail.com>
In-Reply-To: <20261211-ppp-v1-0-5752d3cc0ed1@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Quentin Schulz <u-boot@0leil.net>, 
 Tom Rini <trini@konsulko.com>, Anatolij Gustschin <ag.dev.uboot@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, Marek Vasut <marex@nabladev.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Peter Robinson <pbrobinson@gmail.com>, Rudraksha Gupta <guptarud@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797046507; l=2906;
 i=guptarud@gmail.com; s=20240916; h=from:subject:message-id;
 bh=NQoukw7LBT8CDhxElcjyiLKUNdHoyZOR0yshiay4hic=;
 b=dVQm6yRZHpl4ry19lqxAnWsp53S5xApMFW13397nRkK70RSo+KmQhCvbqwBbQfEdzlSTAcmUT
 hTPXZUql4z2BHqKMuREFPkI+YHL1lpY7+2ftkzPgbeFuYtVO59/5buq
X-Developer-Key: i=guptarud@gmail.com; a=ed25519;
 pk=ETrudRugWAtOpr0OhRiheQ1lXM4Kk4KGFnBySlKDi2I=
X-Endpoint-Received: by B4 Relay for guptarud@gmail.com/20240916 with
 auth_id=211
X-Original-From: Rudraksha Gupta <guptarud@gmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Sat, 12 Dec 2026 07:02:22 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: guptarud@gmail.com
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Rudraksha Gupta <guptarud@gmail.com>

With ROCKCHIP_MASKROM_IMAGE, binman builds the raw MaskROM stages
u-boot-rockchip-usb471.bin and u-boot-rockchip-usb472.bin. Also wrap
them in u-boot-rockchip-maskrom.bin, an RKBOOT image that
"rkdeveloptool db" can load directly.

Move the two stage definitions into templates so both images share
them, and document the new image in doc/board/rockchip/rockchip.rst.

Signed-off-by: Rudraksha Gupta <guptarud@gmail.com>
---
 arch/arm/dts/rockchip-u-boot.dtsi | 35 ++++++++++++++++++++++++++++++-----
 doc/board/rockchip/rockchip.rst   | 13 +++++++++++++
 2 files changed, 43 insertions(+), 5 deletions(-)

diff --git a/arch/arm/dts/rockchip-u-boot.dtsi b/arch/arm/dts/rockchip-u-boot.dtsi
index 4ba6a87e78a..fd885b6e94c 100644
--- a/arch/arm/dts/rockchip-u-boot.dtsi
+++ b/arch/arm/dts/rockchip-u-boot.dtsi
@@ -228,9 +228,7 @@
 #endif /* CONFIG_ROCKCHIP_SPI_IMAGE */
 
 #ifdef CONFIG_ROCKCHIP_MASKROM_IMAGE
-	simple-bin-usb471 {
-		filename = "u-boot-rockchip-usb471.bin";
-
+	usb471_template: template-usb471 {
 #ifdef CONFIG_ROCKCHIP_EXTERNAL_TPL
 		rockchip-tpl {
 		};
@@ -241,8 +239,7 @@
 #endif
 	};
 
-	simple-bin-usb472 {
-		filename = "u-boot-rockchip-usb472.bin";
+	usb472_template: template-usb472 {
 		pad-byte = <0x00>;
 
 		u-boot-spl {
@@ -260,6 +257,34 @@
 		};
 		};
 	};
+
+	simple-bin-usb471 {
+		filename = "u-boot-rockchip-usb471.bin";
+		insert-template = <&usb471_template>;
+	};
+
+	simple-bin-usb472 {
+		filename = "u-boot-rockchip-usb472.bin";
+		insert-template = <&usb472_template>;
+	};
+
+	simple-bin-maskrom {
+		filename = "u-boot-rockchip-maskrom.bin";
+
+		rockchip-rkboot {
+			chip = CONFIG_SYS_SOC;
+
+			code471 {
+				type = "section";
+				insert-template = <&usb471_template>;
+			};
+
+			code472 {
+				type = "section";
+				insert-template = <&usb472_template>;
+			};
+		};
+	};
 #endif /* CONFIG_ROCKCHIP_MASKROM_IMAGE */
 };
 #endif /* CONFIG_SPL */
diff --git a/doc/board/rockchip/rockchip.rst b/doc/board/rockchip/rockchip.rst
index dd53a651c62..db9e0de2b0c 100644
--- a/doc/board/rockchip/rockchip.rst
+++ b/doc/board/rockchip/rockchip.rst
@@ -357,6 +357,19 @@ cannot locate any boot firmware and falls back into Mask ROM mode:
 * NAND: connect pin 8 and 9 of the NAND flash with a needle.
 * eMMC: connect the clock line to ground.
 
+Booting U-Boot in Mask ROM mode
+^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
+
+When ``CONFIG_ROCKCHIP_MASKROM_IMAGE`` is enabled (e.g. via
+``board/rockchip/rockchip-ramboot.config``), binman emits both the raw
+``u-boot-rockchip-usb471.bin`` / ``u-boot-rockchip-usb472.bin`` stages
+and a combined ``u-boot-rockchip-maskrom.bin`` RKBOOT container that can
+be booted directly into RAM using ``rkdeveloptool``:
+
+.. code-block:: bash
+
+        rkdeveloptool db u-boot-rockchip-maskrom.bin
+
 Flashing
 --------
 

-- 
2.56.1


