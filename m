Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD4D5606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 19:27:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sVfso4lR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B974040C3C;
	Fri, 11 Dec 2026 19:27:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uXRB0ikwPxeH; Fri, 11 Dec 2026 19:27:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1CD3440C5E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797017272;
	b=U8rI5b6ElT9DI5H/Al+SSqI5DBJXovfZ0v3NCf3zOqv3NBq2R1DYCec/ASDNCN4di6l1
	 ifKUX5tXwmA/WC9EFYUNBDpVoZPA+/6jSo/3A0sNYSD/xA+0kSUtFgy5i6BxuoTuAwxPf
	 DX3HIq+Z0yvEUHyMN/t6e2g1RBZQfL1HAoeKAuorVmYP6/ReXBvu2764H5wx3wHtG/RwV
	 6jwoJxpjnM/u5P9T+5m+TUKeOuYFcIXMOtVe3VL7AtvL3FJgdTDRcPlA8wWUCC3jX/wIE
	 i71nGJm3cZb65ERIDTSFlBV129boFBJaCJcU1BNZ9NqhS9N2mqmnR0jQDeVpStnfwpQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797017272;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 In-Reply-To:References:Subject:To:Cc:Message-Id:Date:From:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=qnCjvCDTWUGh9bVNsMnnW1GiD7Zktis+Ou5JktcCLK8=;
	b=N8opRek28TAQNktJvZYmyIRnUi43xmOvr3D1E25GS4IX//9EG1WkODQ39omAcT95lueY
	 8+CkYA1m3Vgt2TbPVTtlkUjNnLrZ4f3Mg5ns/veBC11g0d8EDYMhm+U3xvO9yPY6yg1rW
	 No4ZzUT5dHWerDGt/XsX2/FtEWt5VFB+1zFV/X9aWRA/gqMltFfCqRlsewE91nfkO9cqA
	 UC2oAXlUWiDEZivEs00RB9UIt8jDNARv4ZGlItWOsU2jTjfIXFh5bS0IlPdp9IJyLYqO+
	 gjkctDnIRIYteDDuuSnTTW6Q7Asfv9gWPhLmWRKCksLoMnkmhENkDWSGpuyl7aQC1GQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797017272;
	bh=qnCjvCDTWUGh9bVNsMnnW1GiD7Zktis+Ou5JktcCLK8=;
	h=In-Reply-To:References:Subject:To:Cc:Date:From:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sVfso4lRxZmYV294oNV4iuHj6AQSq0XcEK9+DtSSD9lYz7YwJC9ER6mp3xQRAebqd
	 MO78WYVrHBHHHhoUIbGnyTIWXwPy4aKuPYjvMf17KjGiDdGmMdzJQJ/pMJMTfoJs/g
	 Hz7F7VV7/ayIW2QOA81TC7oXga5/+KASaK5aba7sW1aXBQa9uhqiQfA98ENqcrDKbD
	 NOs/pVdtFwwCio2TFYb/tUfL3SEqCizezZhW6HeHq75rHuKL2i7044yzxmt4z4ZmSx
	 AkP94OrD5DViJq0zLivmYoud+0QUyaT8iT0n5PlosKdgXBxQl9sVv7hLyaudIxLJLL
	 bTkboay2dtrwA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1CD3440C5E;
	Fri, 11 Dec 2026 19:27:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 463381BF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 19:27:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 29D5B81DFB
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 19:27:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hDtPlRDgqH6s for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 19:27:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1E57580E7E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=213.95.11.211
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=213.95.11.211;
 helo=verein.lst.de; envelope-from=duwe@lst.de; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=lst.de
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1E57580E7E
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 19:27:47 +0000 (UTC)
Received: by verein.lst.de (Postfix, from userid 2005)
 id BC57968D15; Fri, 11 Dec 2026 20:27:43 +0100 (CET)
In-Reply-To: <20261211192538.48AD568C7B@verein.lst.de>
References: <20261211192538.48AD568C7B@verein.lst.de>
Subject: [PATCH v2 4/4] configs: Enable DWC3 on RPi5
To: Peter Robinson <pbrobinson@gmail.com>, Matthias Brugger <mbrugger@suse.com>
Cc: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Casey Connolly <casey.connolly@linaro.org>, Anshul Dalal <anshuld@ti.com>,
 Michael Srba <Michael.Srba@seznam.cz>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Junhui Liu <junhui.liu@pigmoral.tech>, Johan Jonker <jbx6244@gmail.com>,
 Guodong Xu <guodong@riscstar.com>, Raymond Mao <raymond.mao@riscstar.com>,
 Michal Simek <michal.simek@amd.com>, Yixun Lan <dlan@kernel.org>,
 Simon Glass <sjg@chromium.org>, Volodymyr Babchuk <volodymyr_babchuk@epam.com>,
 Oleksii Moisieiev <Oleksii_Moisieiev@epam.com>,
 Anders Roxell <anders.roxell@linaro.org>, u-boot@lists.u-boot-project.org
Message-Id: <20261211192743.BC57968D15@verein.lst.de>
Date: Fri, 11 Dec 2026 20:27:43 +0100 (CET)
From: duwe@lst.de (Torsten Duwe)
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

From: Torsten Duwe <duwe@suse.de>

The RP1 chip contains 2 DWC3 blocks. Now that we can access the RP1,
enable the drivers. No further patches or glue code required.

Signed-off-by: Torsten Duwe <duwe@suse.de>
Reviewed-by: Simon Glass <sjg@chromium.org>
Tested-by: Simon Glass <sjg@chromium.org>  # rpi5
---
 configs/rpi_arm64_defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/configs/rpi_arm64_defconfig b/configs/rpi_arm64_defconfig
index 5db4293702e..dcf127326a8 100644
--- a/configs/rpi_arm64_defconfig
+++ b/configs/rpi_arm64_defconfig
@@ -60,8 +60,10 @@ CONFIG_SYSINFO=y
 CONFIG_SYSINFO_SMBIOS=y
 CONFIG_USB=y
 CONFIG_USB_XHCI_HCD=y
+CONFIG_USB_XHCI_DWC3=y
 CONFIG_USB_XHCI_PCI=y
 CONFIG_USB_DWC2=y
+CONFIG_USB_DWC3=y
 CONFIG_USB_KEYBOARD=y
 CONFIG_USB_HOST_ETHER=y
 CONFIG_USB_ETHER_LAN78XX=y
-- 
2.51.3

