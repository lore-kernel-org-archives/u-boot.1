Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 787C9606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 21:49:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=U/1Fkhnr;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=xAF86eyz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4EE2F60A97;
	Thu, 17 Dec 2026 21:49:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7Zr6vqbNvJCE; Thu, 17 Dec 2026 21:49:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E084C60B56
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797544197;
	b=O09l5qmTZG5LitROe1hnZl1aSIALODXeKiKb4+Z2wP3p+xZ/YNRPNeb8ojz33KPCTc+o
	 zqoLxnnkyLGiBG7ouTf0ZA15ZXXVzTGgwF2dGRkJtZZskDrXRPkRMYOUNRAcXtEjYC5Eu
	 HISSVHM+8yClZg458gkOUZx6ua3VNil1wmgFEvCRZ3N504k4Wi+6xmC9Ie3w7U/+7zBKO
	 ek+4nFTbFhZdPd8O9viihF/wRQ0TI4SBHlcclBlupSVpmQgWeU2QDmr1KotOUeutv4FwK
	 6BxZmkInnMuOS2/pjh9zcHG7S0ExmhUb4ir+RSvoxvVoi8E6LuW0pLCd8qA/9q24XJQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797544197;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=uzleOiXpfmcbgGhrTi11SlPhfVsG5MlulMJtRTn/PDs=;
	b=GQg8eYCBzt5xdO/ayDNUkO7NI2FV+aCZJ2c7GkQPZ8uGx/SE0IQvveGSdzt+lKjSgvn4
	 i5uKNBM8MSbhqNyztDMGSB9tcQCAbF8ybR2iiDI/Se3WUILj2XHK5STr4rbtPfV/gzAl8
	 2Xb6g0iNYGCHdB9lBipyk9ho+1e6kG+CEuG6hkUrAzZk5BO2QoSaDuNWNyKAg5PxxUHVS
	 hRIII7/pGV0UbIiWKSUL4sZep0MWpYKStSETiGy/P/4BT9OAaQxNKltnN5ejCrAb5d0cE
	 E4erdzXNRypXzEFyoNxMP2gIsvplyDLu+mXqaXJRc2ZT24UBhJF/+i4j/eIQSOHYr7A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797544197;
	bh=uzleOiXpfmcbgGhrTi11SlPhfVsG5MlulMJtRTn/PDs=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=U/1FkhnrJOhMGNR46/E2GnW7muC8VkeZJzO6mY0xwk7fntb4V5hVt43CXLpHszHRx
	 nlEQe8lX042zps9qYrlyQBw7v2bzP0tc4+u+T0jdP1K4Ed69i21Z6SZxDwPWg9olEw
	 oUnfy8SrlMWJKDq1WFijNE12aBLdJJB2t74jiCgcFjt1IOSTh31akXQKa8KA9yqnVu
	 pYWxynViGwyn1IasC88s6c6o8AhJudMfLpFN3TzmC1nSfmfYBtY7GCMYEAAoH0iu3z
	 UzrK/xFdXEtYhAz4/yOgnCWdF0r1ThAJqpak+eOVVpE92Cq8lxuQcMSYWmH9h6OHsm
	 oQ91uCjRlDA5g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E084C60B56;
	Thu, 17 Dec 2026 21:49:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3C46E2B1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 21:49:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3931F402AE
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 21:49:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C8rZp4wQeC8o for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 21:49:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A570D40286
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::102"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::102; helo=mout-p-102.mailbox.org;
 envelope-from=marek.vasut+usb@mailbox.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256
 header.s=mail20150812 header.b=xAF86eyz
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org
 [IPv6:2001:67c:2050:0:465::102])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A570D40286
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 21:49:53 +0000 (UTC)
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jr4FT32PhzKqSg;
 Thu, 17 Dec 2026 22:49:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797544189;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=uzleOiXpfmcbgGhrTi11SlPhfVsG5MlulMJtRTn/PDs=;
 b=xAF86eyzD7UCL9NETACFmiA/G3F095Zpk5/mFRr0/Q9Ct/QbyA//3AbKDlLga8XJqWPWKW
 fs+1mPivrjMyO59gAyssimDZE6UnWFEQnL86gRDS46I5SWNjf0NUiPmtf3DlcYoXxfslMB
 EMmGBi5Z4X1jDas1KCgNs/e5B+Nk07Jn6gqj8uMbscPJsRyPuea6rCVYh/Ig8vR+Sosk8B
 DAUZmkD/zzOKoipmyqA9BFUeSFylVW+fBRCr4r6THeU7JKvY0y0xXoOs1Nc0VQ85w7VLRx
 v+yP8trBmMddGtqad+1ISqBfdj0kolPmsKPQv/9rJqpuAx6AqvrxSR4XkyGI1g==
From: Marek Vasut <marek.vasut+usb@mailbox.org>
To: u-boot@lists.u-boot-project.org,
	Tom Rini <trini@konsulko.com>
Cc: Marek Vasut <marek.vasut+usb@mailbox.org>,
 Anders Roxell <anders.roxell@linaro.org>,
 Jens Wiklander <jenswi@kernel.org>,
 Jerome Forissier <jerome.forissier@arm.com>
Subject: [PULL] u-boot-usb/next
Date: Thu, 17 Dec 2026 22:49:05 +0100
Message-ID: <20261217214938.269370-1-marek.vasut+usb@mailbox.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-ID: 5e9471ca09cc00bce68
X-MBO-RS-META: oh6kfjknjzsgzxcciusxguh4zmxxh7eg
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DWC3 sync.

The following changes since commit b931b651a1f0af844c8045fb6eb35c8e34c04630:

  board: stemmy: Read persistent radio addresses (2026-12-16 16:55:13 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-usb.git next

for you to fetch changes up to 74251aafc98a630d8c1aab77d0904fb48e793205:

  configs: imx6dl_mamoj: drop partition support from SPL (2026-12-17 16:15:26 +0100)

----------------------------------------------------------------
Anders Roxell (33):
      x86: asm: io.h: add rmb() and wmb()
      dm: add helpers needed by the resynced DWC3 code
      reset: add reset_control_assert() and reset_control_deassert()
      phy: cadence: use reset_control_assert() from reset.h
      usb: phy: add the usb_phy helpers needed by the resynced DWC3 code
      usb: gadget: adapt the gadget API after the resync
      usb: gadget: udc: make udc-core build in U-Boot
      usb: host: xhci: fix up after the resync
      usb: dwc3: core: remove the code U-Boot does not use
      usb: dwc3: core: bring back the U-Boot entry points
      usb: dwc3: core: adapt to the U-Boot APIs
      usb: dwc3: adapt io.h, the Makefile and the TI glue
      usb: dwc3: make gadget and ep0 build in U-Boot
      usb: dwc3: ep0: flush and invalidate cache around ep0 transfers
      usb: dwc3: gadget: flush and invalidate cache around transfers
      usb: dwc3: core: flush the event buffer after allocation
      usb: dwc3: make the am62 glue build in U-Boot
      usb: gadget: ci_udc: move to the udc-core registration
      usb: gadget: ci_udc: set endpoint capabilities
      usb: gadget: dwc2_udc_otg: fix up after the resync
      usb: gadget: fix up the function drivers after the resync
      usb: gadget: at91_udc: register with udc-core
      usb: gadget: atmel_usba_udc: fix up after the resync
      usb: gadget: atmel_usba_udc: set endpoint capabilities
      usb: gadget: at91_udc: set endpoint capabilities
      usb: musb-new: fix up after the resync
      usb: musb-new: set endpoint capabilities
      usb: mtu3: fix up after the resync
      usb: mtu3: set endpoint capabilities
      usb: cdns3: fix up after the resync
      usb: dwc3: enable SUSPHY again after xhci is registered
      configs: am65x_evm_r5_usbdfu: drop partition support from SPL
      configs: imx6dl_mamoj: drop partition support from SPL

Jens Wiklander (60):
      usb: dwc3: restore to original v3.19-rc1 kernel import
      usb: dwc3: import from kernel v3.19
      usb: dwc3: import from kernel v4.0
      usb: dwc3: import from kernel v4.1
      usb: dwc3: import from kernel v4.2
      usb: dwc3: import from kernel v4.3
      usb: dwc3: import from kernel v4.4
      usb: dwc3: import from kernel v4.5
      usb: dwc3: import from kernel v4.6
      usb: dwc3: import from kernel v4.7
      usb: dwc3: import from kernel v4.8
      usb: dwc3: import from kernel v4.9
      usb: dwc3: import from kernel v4.10
      usb: dwc3: import from kernel v4.11
      usb: dwc3: import from kernel v4.12
      usb: dwc3: import from kernel v4.13
      usb: dwc3: import from kernel v4.14
      usb: dwc3: import from kernel v4.15
      usb: dwc3: import from kernel v4.16
      usb: dwc3: import from kernel v4.17
      usb: dwc3: import from kernel v4.18
      usb: dwc3: import from kernel v4.19
      usb: dwc3: import from kernel v4.20
      usb: dwc3: import from kernel v5.0
      usb: dwc3: import from kernel v5.1
      usb: dwc3: import from kernel v5.2
      usb: dwc3: import from kernel v5.3
      usb: dwc3: import from kernel v5.4
      usb: dwc3: import from kernel v5.5
      usb: dwc3: import from kernel v5.6
      usb: dwc3: import from kernel v5.7
      usb: dwc3: import from kernel v5.8
      usb: dwc3: import from kernel v5.9
      usb: dwc3: import from kernel v5.10
      usb: dwc3: import from kernel v5.11
      usb: dwc3: import from kernel v5.12
      usb: dwc3: import from kernel v5.13
      usb: dwc3: import from kernel v5.14
      usb: dwc3: import from kernel v5.15
      usb: dwc3: import from kernel v5.16
      usb: dwc3: import from kernel v5.17
      usb: dwc3: import from kernel v5.18
      usb: dwc3: import from kernel v5.19
      usb: dwc3: import from kernel v6.0
      usb: dwc3: import from kernel v6.1
      usb: dwc3: import from kernel v6.2
      usb: dwc3: import from kernel v6.3
      usb: dwc3: import from kernel v6.4
      usb: dwc3: import from kernel v6.5
      usb: dwc3: import from kernel v6.6
      usb: dwc3: import from kernel v6.7
      usb: dwc3: import from kernel v6.8
      usb: dwc3: import from kernel v6.9
      usb: dwc3: import from kernel v6.10
      usb: dwc3: import from kernel v6.11
      usb: dwc3: import from kernel v6.12
      usb: dwc3: import from kernel v6.13
      usb: dwc3: import from kernel v6.14
      usb: dwc3: import from kernel v6.15
      usb: dwc3: import from kernel v6.16

Jerome Forissier (3):
      usb: host: re-import xhci-ext-caps.h from kernel v6.16
      usb: gadget: re-import epautoconf.c from kernel v6.16
      usb: udc: re-import udc-core.c from kernel v6.16

 arch/x86/include/asm/io.h                 |    2 +
 configs/am65x_evm_r5_usbdfu_defconfig     |    2 +
 configs/imx6dl_mamoj_defconfig            |    2 +
 drivers/phy/cadence/phy-cadence-sierra.c  |   18 -
 drivers/phy/cadence/phy-cadence-torrent.c |    2 -
 drivers/usb/cdns3/ep0.c                   |    8 +-
 drivers/usb/dwc3/Makefile                 |   11 +-
 drivers/usb/dwc3/core.c                   | 1693 ++++++++----
 drivers/usb/dwc3/core.h                   | 1064 ++++++--
 drivers/usb/dwc3/debug.h                  |  432 +++
 drivers/usb/dwc3/dwc3-generic.c           |    8 +-
 drivers/usb/dwc3/dwc3-layerscape.c        |    8 +-
 drivers/usb/dwc3/dwc3-omap.c              |    2 -
 drivers/usb/dwc3/ep0.c                    |  740 ++---
 drivers/usb/dwc3/gadget.c                 | 4233 ++++++++++++++++++++---------
 drivers/usb/dwc3/gadget.h                 |   98 +-
 drivers/usb/dwc3/glue.h                   |   36 +
 drivers/usb/dwc3/io.h                     |   23 +-
 drivers/usb/dwc3/linux-compat.h           |   16 -
 drivers/usb/dwc3/ti_usb_phy.c             |    2 -
 drivers/usb/gadget/at91_udc.c             |   83 +-
 drivers/usb/gadget/atmel_usba_udc.c       |  106 +-
 drivers/usb/gadget/ci_udc.c               |   92 +-
 drivers/usb/gadget/composite.c            |    2 +-
 drivers/usb/gadget/dwc2_udc_otg.c         |   89 +-
 drivers/usb/gadget/epautoconf.c           |  290 +-
 drivers/usb/gadget/ether.c                |   21 +-
 drivers/usb/gadget/f_acm.c                |   20 +-
 drivers/usb/gadget/f_fastboot.c           |   10 +-
 drivers/usb/gadget/f_mass_storage.c       |    5 +-
 drivers/usb/gadget/f_rockusb.c            |   11 +-
 drivers/usb/gadget/f_sdp.c                |   12 +-
 drivers/usb/gadget/f_thor.c               |   19 +-
 drivers/usb/gadget/udc/Makefile           |    1 +
 drivers/usb/gadget/udc/udc-core.c         | 1147 +++++++-
 drivers/usb/host/xhci-dwc3.c              |    4 +-
 drivers/usb/host/xhci-ext-caps.h          |  158 ++
 drivers/usb/mtu3/mtu3_gadget.c            |   10 +
 drivers/usb/mtu3/mtu3_gadget_ep0.c        |   16 +-
 drivers/usb/musb-new/musb_gadget.c        |   21 +-
 drivers/usb/musb-new/musb_gadget_ep0.c    |   24 +-
 drivers/usb/musb-new/musb_uboot.c         |   53 +-
 include/dm/device_compat.h                |   11 +
 include/dm/read.h                         |   51 +
 include/linux/usb/ch9.h                   |   25 +-
 include/linux/usb/dwc3.h                  |    1 -
 include/linux/usb/gadget.h                |  529 +---
 include/linux/usb/phy.h                   |   57 +
 include/reset.h                           |   32 +
 49 files changed, 7709 insertions(+), 3591 deletions(-)
 create mode 100644 drivers/usb/dwc3/debug.h
 create mode 100644 drivers/usb/dwc3/glue.h
 delete mode 100644 drivers/usb/dwc3/linux-compat.h
 create mode 100644 drivers/usb/host/xhci-ext-caps.h
