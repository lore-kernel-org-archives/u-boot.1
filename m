Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D426606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YlsQpnX4;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GBHs325E
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 35DA541160;
	Thu, 17 Dec 2026 13:33:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 20vczCIJljj7; Thu, 17 Dec 2026 13:33:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 348B341156
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514384;
	b=EJc2wgeDXNTx9UOPUpgkLq+MOlEY3HWdy210M8im22P203cV0kjXMsWe+jABBXMVkYtx
	 GyIl3af6SvY/mTILNJOhJji+mZhdipbFws18zxu4Xg34v4Ad5JotWAVlSSMGRMO3wXD/1
	 iSd37RrMlYkRNSj40+K8q83V8ZxCvpqhJ3WmXI/23TkTxOaTtVi4pcFNDKDb9TqVvcD86
	 RNAVjpGH4DxDQf+V7Xw9oyWsnMeKEewKhQdSt4GAF8R/0OSMi1VuPqeSvoGd5wVDghasx
	 07Mmh6W9fCco1enfDXPlHKdhBKe5a0xsJ4HdMjJ96zAi5NDtGrD9+PTkOIE/sP1lfyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514384;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Last-TLS-Session-Version:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=I9aGSGin+IT+OR0OMtPuLH53AUtav5y83RAPMAhGZrw=;
	b=C0FgTxuoA6uVbJoMqnQrSbj1csvdEbSkb5Qm8kXbBsKYS8FWvopdI8m5DzZDkwVkU9qL
	 t4n/fG8MrkklYlSwDVqwHFOFDBpkrAKb83dxoTq6wowG61wg6Wq1L5X8CmPnDPIwIx0hA
	 FunvjKOZBTVI39AQIw9j4TW3xiPzsRPS+nEdSdsdXd+41ayRSHpA7pL7mooVR65Na2x5E
	 Rz9nKHw9BAuFnvpbdAkqvqnLHZ5KIw/EAQiXe74ybV8E6YIPG3ycAxBIFU0b95DW25qhR
	 kIRRrzAXblvq3atAaxKFLN5ZTvQTQKC3Fqp/aAiu9l+gWWGfrHFpnMP185g83s3IR+w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514384;
	bh=I9aGSGin+IT+OR0OMtPuLH53AUtav5y83RAPMAhGZrw=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=YlsQpnX4LpGKJCOPsGXiVYcsC2xQWACyIZ22qOgvx9LPQ+9br+59gZb4TNAhtG41M
	 35d+42bw3mMmpK8AJ5sf1KN9i6WN9p+wIjXMrV3anlznRtJ6VoOwQy05WzzBmUxhVD
	 +6dNWvxUD3YXM4eP+uVQ6UPDUv0iB4nH/h6+794iKjvwge0GYT6TerT0ejqdn0zagx
	 9nzbDI1YsDwJUvqEtGNGj8cHFsrBEkKrVEAYutM56WLBKiE5f8mZVmahcYqNzB7cCS
	 Nzd0jx4KdOR+QwezAx/eYGbZRLRmbQ0huaKN595S9y0E+NN63NDjWfzAUzMk0OsTyz
	 nS2BvQluyqxaA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 348B341156;
	Thu, 17 Dec 2026 13:33:04 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id BE151364
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 09:48:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B01B660B49
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 09:48:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zHWe9oTHfspW for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 09:48:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 61FFC60601
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=185.246.84.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=antonin.godard@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256
 header.s=dkim header.b=GBHs325E
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 61FFC60601
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 09:48:31 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 9CB6F1A1AFA;
 Thu, 17 Dec 2026 09:48:28 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 70D8A604ED;
 Thu, 17 Dec 2026 09:48:28 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 600A9103C1C52; Thu, 17 Dec 2026 10:48:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797500907; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding; bh=I9aGSGin+IT+OR0OMtPuLH53AUtav5y83RAPMAhGZrw=;
 b=GBHs325Eg7hBDi05iAgBIVul9NesuYbRwHysOSWZkPpLVFYkX9gtURvdzO1T76zxJnJIwn
 USaWN4Vh5G0+e5nMMphQflnln2eA7bAI3gPbYTdNXuIOqjVocUjHK/iSCXg3pRngcf+5ze
 oVWc7biBDIMIq45vr56fo4OkWqYDYErgXZ/lDn1YkLyEKgxm8Hi6mYto0u42reFkmxHOG5
 wjihzJLEno1I/8O7rSHqeWZDx1PW6HzRgGNZ3qaFCHx+JWzXpRUbzVOz/QGg5jvo96P5Z+
 mcOZOBZXaxhdlKWIIF/WDwBp5B4gYCz5DIN1MxW6Vr1ukbVsJZdRaZFXBvIAsA==
From: Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH 0/2] arm: mach-k3: am62px: support reading bootmode for non SPL
Date: Thu, 17 Dec 2026 10:48:12 +0100
Message-Id: <20261217-bootmode-am62p-v1-0-8e128857f49f@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrDXRRqpxFbEY7WAkVFpEIu6uW
 L7F/xdECkwR6uyCQAdH9kuCzDOwIy4DCXbJoAqlpZKV6LzfZu9I4KzVKqwz0qAr+xIRUrQG6vn
 8hk37O+7dRHZ7L3DfDw3aGZlyAAAA
X-Change-ID: 20261217-bootmode-am62p-cd818ad4f4aa
To: Etienne Carriere <etienne.carriere@st.com>, 
 u-boot@lists.u-boot-project.org, op-tee@lists.trustedfirmware.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Bryan Brattlof <bb@ti.com>, 
 Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Joakim Bech <joakim.bech@gmail.com>, Jens Wiklander <jenswi@kernel.org>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Markus Schneider-Pargmann <msp@baylibre.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=946;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=BgFCTBuwseUKFk8bCrreqIQOrJsgNcJeYw+49qovvCM=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrI6/g+Bj2SkR+ofLMVgR+iWk7N2G1LvjULqRUc
 Ep3HDux+/6JAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayOv4AAKCRDRgEFAKaOo
 NjK2EACpmb68rXAkY2so0iomLAdNDS03mV4XTAyTWsOXJPW0q30ApbKcLwVHSXiM+UjIa6Ebs/O
 2Ckv+MYop7NghSnibnv9uqxw9mUgEc2XzAuxvp7pAPdFcSKhlMt6gp0PA9iYtp2313yHA7z1HVa
 rx3yAaBS1makI96ht0sZVrdbYE5bETFI0Qke0bdZ27X9wv3agQ61ekCtcEa81SREKBcglOnY9oU
 dAkDhtarA6JUyTMjX4ZGmokCW/HQqU3dTI9iMPWr0qJ94YyQwbOHw18M1TqED9uZD2vRY6v9MBO
 qZSa6HlB82lxZ1ABwNaCafA+7UR9e9W/IqWsXUex+/AvQOlc1sTKF58Z5i4RZpFPL4h4rWEEL3s
 zxMe4medI7DzCSFPrfsKu8BcCFbewq15fJuVg91TfVAor66+2EszuoYP0eyPYyIvYZO+2YLBTTv
 TilXnE9tDdhukpy5+Lzad1SasgXaXpmuS8wXi7Txvvl07LpwAOP3OozYVzwVS4GGgYL3drr2ND2
 LjNTkikqM3KiXcfpzWMmEHpjDV+Ithd5AxZ5Ik6u8PYHyXNBT6eJsTYSwRh6mb/nHWk4sb77OJ0
 nbhxLs22bp9XGD314/0N1aorbupeQLsBq3QSfm54vVHwj10zvj6R8wy8SiXpACSEjP+qOhLbyi4
 x3LyqtQVUC24oNQ==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:32:37 +0000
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

This series replicates what is done for the AM62 and AM62A SoCs to copy
the bootindex to OCRAM (patch 1/2) and provide a way for non SPL builds
to obtain the boot mode information (patch 2/2). For example, this is
useful for U-Boot on A53 to know where to store the environment
depending on its current boot mode (eMMC/SD/...).

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
Antonin Godard (2):
      arm: mach-k3: am62px: copy bootindex to OCRAM for main domain SPL
      arm: mach-k3: am62px: provide a way to obtain boot device for non SPLs

 arch/arm/mach-k3/am62px/Makefile      |   1 +
 arch/arm/mach-k3/am62px/am62p5_init.c | 107 ++++------------------------------
 arch/arm/mach-k3/am62px/boot.c        | 106 +++++++++++++++++++++++++++++++++
 3 files changed, 117 insertions(+), 97 deletions(-)
---
base-commit: b931b651a1f0af844c8045fb6eb35c8e34c04630
change-id: 20261217-bootmode-am62p-cd818ad4f4aa

