Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D7D6606A32D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 16:32:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Um89O6UO;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qmMPFvl0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 612FD60B2C;
	Thu, 10 Dec 2026 16:32:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0JpIzzAR3jTi; Thu, 10 Dec 2026 16:32:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B977360B01
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796920362;
	b=Sv4mp10qWV5SUVSBUuisN8KbQjWILvQR4QmOLU/SIR2T6IPKbyeUkIJ0AaXhpmPnfyIy
	 wWZ4Jz7IrdnmaPeg8VPTXpTHXzztVqQz7LZyNFEOQYsoENkKpvQ31ANs3v+ye9LkZbPpA
	 3opbBsaL7z3G8xTFfdG1mA+P51Uy7RpBjgTl3ZmkW0ktkXdupV6arnK7/Y05qHkdHaknc
	 Z9cIAvg5sH71RVNLjRQ1i02S6IYn/D13DeYZiHO65TOW8amZMaPIbhVFOgZZAZoM2n73D
	 Jmx7PGVdh+uQsYdLMCw9+m+3JzJqRQAoz3dlEmrwCoLU50MjPdE6pu+aMatPD0N1QRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796920362;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ug4dVm6JVtRX4pFab7IudFYCtfCm7jNTy0D1SCiY/Ss=;
	b=Xry5/McvHRC6WoBpeaKHSVGymkXGoIlKx5K2hpGJXUDJq2hjaD99yuxV0THvFtDRPZ9b
	 5weOWNTtk+uvmmUvlUkvODn6Faif8qrRB7jq2F0EkOKBJIGjwEZdCsgfg+d5dZZcaSXHJ
	 hGnOFT5YFxvZsKU8nrcjDPhAS5BnGYZvpel0gMYsfu5ZBhNJJkqxeO2nsjTaxOxFYmhVg
	 qwvztIgaL3Qu+nooo8786Kl+FLI6BrI+Q+EoiERhLCTXd9MVvdKBgYXlMaMyPGM+CsU6t
	 dSxN2h9hyWtasSzkYEZTC/OVsPkRVDnhgC/pGzSszVdzxudzvBk9CyFagayTJM47zsw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796920362;
	bh=ug4dVm6JVtRX4pFab7IudFYCtfCm7jNTy0D1SCiY/Ss=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Um89O6UOY6SPcr6VojLUY4QLP29x0xBSW6Q8Hvp8lnYyYD3GWf8VLUsShUWAtaxrw
	 5GsHHKRFiE4WSAr+Oddk5QBJeSODeGPAPb+61q9kS/PG9Bwl6UoDkj1mkclIH7vQQV
	 91oM01k/0E006ivXtOwXqCSbL4ve0bS4Tm19qvNZ9UyHt5mCLRrbLzi08Wtutwzeyr
	 ihmk8PHnTEp7w2SJ0dNfQhbriapNZ1GXUXg1k0ctotWgUe9wBBX1623Rm5BZZNDtHg
	 RWicS+V1R27+LAJGnP2b2zFh7Y+FlH2M2ED7HDZjabUzyJVT8tGwrqLJXUlz4OVxV/
	 gus9OTqMUEO4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B977360B01;
	Thu, 10 Dec 2026 16:32:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id ECAD92FF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:32:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D8046400AA
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:32:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i2wM1igk-8ru for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 16:32:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3A9EE400A8
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=185.171.202.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=romain.gantois@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=qmMPFvl0
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3A9EE400A8
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:32:37 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 62F16C026E9;
 Thu, 10 Dec 2026 16:32:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C9F8B60861;
 Thu, 10 Dec 2026 16:32:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id BD1EE11ED009F; Thu, 10 Dec 2026 17:32:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796920353; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding; bh=ug4dVm6JVtRX4pFab7IudFYCtfCm7jNTy0D1SCiY/Ss=;
 b=qmMPFvl0/bFM50XlnZQzSSvn16YfCfrGm85ZYeA7uCDLNNLQkjcYS7tQMI0WFidd0RJq9R
 MXvgqFt6aHDbO5OtEy4oSzOrCthTPWLNALUidkQgiFb6OxceB8rkYSbjkn74LU4PrxrIvh
 LbcHo3vsc8qyLol5i3WrAM88YwYIBe+KVOpUJePyU2/ye0k0fQE/JYLL777KaQ0kG68aDS
 nsBqa4Ff/9M77sU3Ex35HgOrvQV9We5M9cBn6aSi7q9NnIMQz9+X22foaPEXbGbVU/EqmO
 XJhNvL0Y08rIhoVkyGEFFGc3/rS9lOPXQ/qdw27D03r2xcvog0YvSy6ba4/XUw==
From: Romain Gantois <romain.gantois@bootlin.com>
Subject: [PATCH v5 0/2] usb: gadget: Add Renesas RZ/N1 USBF driver
Date: Thu, 10 Dec 2026 17:32:16 +0100
Message-Id: <20261210-rzn1-usbf-v5-0-32c741284727@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2XOzU4DIRQF4FdpWIuBC2WoK9/DdMHPxWJ0MDAl/
 cm8u1CjYrohOcn5zuVKCuaIhTxtriRjjSWmuYXtw4a4g5lfkUbfMgEGiikAmi8zp8diA5VeKKn
 0ZFBK0vqfGUM83bZe9t+5HO0buqUP9MYhliXl8+1Y5b33s7sddiunjDLkRugwWQ3u2aa0vMf50
 aUP0pcr/NmJjX+q0C1ziA6tQaPurRgsiNGKZoX0fnLt8bvdvZW/lnPBRiubRa0NWB6YD/jfruv
 6BUbKtDZqAQAA
X-Change-ID: 20260622-rzn1-usbf-4d364687ae44
To: u-boot@lists.u-boot-project.org, u-boot@lists.u-boot-project.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Tom Rini <trini@konsulko.com>, Herve Codina <herve.codina@bootlin.com>, 
 Romain Gantois <romain.gantois@bootlin.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Julien Masson <jmasson@baylibre.com>, Johan Jonker <jbx6244@gmail.com>, 
 Lukasz Majewski <lukma@nabladev.com>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, 
 Carlo Caione <ccaione@baylibre.com>, Marek Vasut <marex@nabladev.com>, 
 Simon Glass <sjg@chromium.org>, Ralph Siemsen <ralph.siemsen@linaro.org>
X-Mailer: b4 0.15.2
X-Last-TLS-Session-Version: TLSv1.3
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello everyone,

This is version five of my series which adds support for the Renesas USBF
controller, which is used in the RZ/N1 SoC. This will facilitate exposing
USB gadgets from RZ/N1 SoCs in U-Boot.

The driver was ported from the Linux kernel. The following features were
removed to reduce the memory footprint of the driver, and to avoid
including features not relevant to U-Boot:

 - Suspend/resume
 - Handling of endpoints > 2
 - Dynamic detection of endpoint DMA capability (DMA capability is
   predetermined for each endpoint anyway).

Best regards,

Romain

---
Changes in v5:
- Added a comment to clarify why the driver calls into the USB gadget subsystem
- Added a Kconfig dependency on USB_GADGET_DOWNLOAD
- Added Mattijs's rdby
- Removed some people from the Cc list.
- Link to v4: https://patch.msgid.link/20261130-rzn1-usbf-v4-0-e88a2b1f0dfe@bootlin.com

Changes in v4:
- Added a comment to explain why AHBBINTEN has to be read
- Refactored VBUS handling to use the vbus_session() mechanism
- Added back some missing dev_info() and dev_dbg() calls
- Link to v3: https://patch.msgid.link/20260723-rzn1-usbf-v3-0-34dd7c4ddd99@bootlin.com

Changes in v3:
- Mentionned all removed features in commit log.
- Style corrections in Kconfig.
- Added a call to usbf_detach() in remove().
- Matched indents with Linux driver and stubbed spinlock handling.
- Link to v2: https://patch.msgid.link/20260702-rzn1-usbf-v2-0-00ceecebaea6@bootlin.com

Changes in v2:
- Provided the original Linux commit hash.
- Corrected a few spelling mistakes.
- Link to v1: https://patch.msgid.link/20260625-rzn1-usbf-v1-0-0e1a38f7b82c@bootlin.com

To: u-boot@lists.denx.de
To: u-boot@lists.u-boot-project.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Tom Rini <trini@konsulko.com>
Cc: Herve Codina <herve.codina@bootlin.com>
Cc: Romain Gantois <romain.gantois@bootlin.com>
Cc: Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: Marek Vasut <marex@denx.de>
Cc: Julien Masson <jmasson@baylibre.com>
Cc: Johan Jonker <jbx6244@gmail.com>
Cc: Lukasz Majewski <lukma@nabladev.com>
Cc: Marek Vasut <marek.vasut+usb@mailbox.org>
Cc: Carlo Caione <ccaione@baylibre.com>

---
Herve Codina (1):
      usb: gadget: Add Renesas RZ/N1 USBF controller support

Romain Gantois (1):
      linux/list.h: Add list_is_first()

 MAINTAINERS                       |    5 +
 drivers/usb/gadget/Kconfig        |   10 +
 drivers/usb/gadget/Makefile       |    1 +
 drivers/usb/gadget/renesas_usbf.c | 3162 +++++++++++++++++++++++++++++++++++++
 include/linux/list.h              |   10 +
 5 files changed, 3188 insertions(+)
---
base-commit: 1ad83fc54fad0ee7d073d4f1d4a5f31a0401bfc3
change-id: 20260622-rzn1-usbf-4d364687ae44

Best regards,
--  
Romain Gantois <romain.gantois@bootlin.com>

