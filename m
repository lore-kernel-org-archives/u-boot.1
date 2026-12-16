Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D74AF606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:33:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iGGCcbIB;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AFC4vFMe
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B4ED660F7E;
	Wed, 16 Dec 2026 11:33:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jyZrtoIP76s9; Wed, 16 Dec 2026 11:33:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1097960F35
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420802;
	b=Fi4WMkMd8Nuu4aqS/VJ6JoMa9+Nx5mx6slhheR6f7DKl/rJPwHjMxv6IeJ86dVKNd+Er
	 nAFX+RAAisZe8StWiDHjmx4Xrfz944p4ykkwJ2IK5pVgtRl5RG4kh04HJUwE5a3+9XG3A
	 UrwPOTN9oubjp6GR3DQtUcL3IIu8/nL/IJXsfbE1e6sN1tViHHNzKlJTE6DlRJjrmsXjn
	 8RPy/xh8ZLspboHWA2GqOp5/yDdRxQCvsRUw+3vg0sKgyhMhlfWFBWO0kH6Uf1moHaVz7
	 ennd6iU8/FPTAtCNoVeS3ic1ZvOABL+jGKunvU3c9k1HCzI2N++1OKHvBBZ7dJTJ+hA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420802;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=5M+FbCaKv63kzr85Qh3/X6j8FsFUjb2/p4gAR60Ig+k=;
	b=LUv1NEBgIz4um3Jt8G845qr4MH7KTYSdDCdTJX55VSUh2JGpNdlMaYWbe8hZ/irrdOMN
	 PRhkvNWhku43REjB52eaf9MikrGFh+oR9a9sWLCzKrNYW4qdO8HxdiYIachhccp4jx5SE
	 rJE92ozPGMTgv7FBPuIcLUEOhUzwS+GyR/AbQN7a9t6nOkgRFwj8FT/xFRTBXFeOHMoQJ
	 CkXtDuGzZATHr6dNhX1StN0L9F9O8im7SAFU5IY/sUvZ7mwSuvfEsBS+E8fO2lIAyWf6Z
	 ts70yNm9Xom4vSV0e484zI42WgSuEJIRs+GjGa2Chr4UUel9ZYmGucxPE8d2TQHALeA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AFC4vFMe;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420802;
	bh=5M+FbCaKv63kzr85Qh3/X6j8FsFUjb2/p4gAR60Ig+k=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=iGGCcbIBlc+hjgsxr/FmtqrMp1XGPyzJtkNusFEX9BZThQ+4olViBNRYTSOavZrmg
	 i4l2n7aI569Oivsw7M846RIFFyayyDGr/9S4vVeVONZMUboopoj6xY25Tmgh2EKWjY
	 JibbHIp1juvLT2P9iSRW8qBJt+IUnhdzm6tFAb91fV6zYMD46061VBvap2eg+3OlFO
	 nl/vf1Ngkb+zBRYX+RVnDlIzWneHr//U76lBLopySCw8gdKlA+9Wv3SMsVQumYuEnJ
	 BTu6mAxAcdnAXnOvw45HkFMPv+JEVeXVT1QARG1Ov1fCJVnDWOvFPb2oh0KWbGeus5
	 xvFvpepFQnTfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1097960F35;
	Wed, 16 Dec 2026 11:33:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 473771A6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:00:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2CD6060E3E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:00:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ngDYd6Q3QtfU for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:00:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A6AF160DE0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62f; helo=mail-ej1-x62f.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=AFC4vFMe
Received: from mail-ej1-x62f.google.com (mail-ej1-x62f.google.com
 [IPv6:2a00:1450:4864:20::62f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A6AF160DE0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:00:09 +0000 (UTC)
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-c52759d62feso35126866b.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 02:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797415207; x=1798020007;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5M+FbCaKv63kzr85Qh3/X6j8FsFUjb2/p4gAR60Ig+k=;
 b=AFC4vFMefvI10S1rnwzUtsubhv90rMCWMundGh0A0kgGhS+UuhExQC5Erw46Utb0yK
 +F2JAZF6x7X6vsLlZklwYHYHOe2zX1lCH2sSPDLLbVK4VDPs8oScxr9p5SLvmEqfzloA
 nDA4wixjqPygYySOLRpqgLAD4oluhjWg9ji2LhNj5skbgslf9yaojJpfuK921KPEXUS6
 IAkjMektXvIX9hdYy2L3puLRAdGcLc3Q36tO6VME8X0G68Dy0D78o4RhLreI5rrtQ6iO
 HuM5wpOJWisHWKz1wyVDuqC/figzHT8Gzc9rFj2YaIpBz96mn/VtqsZAbYdyCUnZb+4v
 Li7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415207; x=1798020007;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5M+FbCaKv63kzr85Qh3/X6j8FsFUjb2/p4gAR60Ig+k=;
 b=R2xI3ufihMBzkxLKP1whZ9K5z3lLqfUoFv5V6mJ/OCfFLEew97NlS2dkbhf/XPP1pl
 KCzbKghBCkj3EEYWFScZoQ4/GxyBLP3Ti6fmcG+YVayahhj2T38HwewgOZOtkQPms/UK
 S8WRnG9evNMJBG2yWLkEemLQN4jaB2GJiTc96am/A4C+0LBxhlJuw1Jx6Tq5Lbo7vIXB
 jevhXZQuoxceZZ6XxwYceEnTARN2cQjXsRADYdxP3UD7bnnZ+/m31nqJFvryqToRmtrQ
 j6f3gzteSCiBHQtar4eAI9cBaXJUZq3R0+kLtNNpDsilsAzXlTX5oBG6y/kTpp3Vkz9P
 CyQA==
X-Gm-Message-State: AB4q+uG1DYOLPBm65IUgdPbLqpsv2V0vK5K72UY1ZLu+Y6dZPOBulRQS
 Ensg0RDZnOIHdF9znZcHKYVrcULbYbiT1Wqi3NxOVsG2tzZejiokxBxWLv9U4cMk33kI4A0ad9P
 N2lgF
X-Gm-Gg: AZFdTZd1fS20Sn/rzdnxYK4T1DGj5jXlrxCG2p60ysE15lIS7QuVDZRnVE4N03Ec+gh
 wcfRJdysxgqqAFs0c8ZYbsyAx9kxFLXUXdhWwg9n6s70kiWumGdn2XP6nWDHqOMKr+5lPYMUcxp
 njonq/vKXgtoqim8JREMRFla7Ch2KKGiMDZAunJO/E62SEtUjEMB9I+TTIn51696YkQgaL9gqH5
 Tykat0qd+gpElCRV3QcgyU6sU5r0Eh0o+qMHMYbXX3EG1H9EZnc8ne+FupbFfcEUTYIlJvJNp8I
 6NtD8nalSvGfq4PeA9rL7aEc68Dmd3EsOxZFr6VUWsJ8RLzGCu72YIL9KXiNSndeZFzTkQy23aL
 CB0MTg4MtoX34SpMpIsvZ3mn4J00d4n/Iy7dOWqwI7Yd9yUOcnWPdBG9eIpRsuobZOZziKXleNp
 5vDL4lVZhjnqTagwvJrcCaDgG+iM+okHWN8lRhw0/xXzh5CBIIQ8tpwdc4rqlLPFgLLU7EzHRdu
 vpgACBY8IJLpbDmaVFu1kkahqAwSd8B+opPryK4b4laFOTm0BEmd35zvxLJ5n3CC3i/qP2cKl9Y
 H8ONp3a7zT8BGncsIUtSaMbNku8zwtMqwueoluEdNKgF2dhkGMPOzXnz2q6/X25aRnqqtvWNOlW
 p1DYbHhfwfw99VphdMPhrK30I5jjG86neUNOpnlEsjc0RhNMOUVIq
X-Received: by 2002:a17:906:2689:b0:c55:8120:fe58 with SMTP id
 a640c23a62f3a-c566e4286c8mr160685466b.1.1797415207235; 
 Wed, 16 Dec 2026 02:00:07 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670e90714sm63123166b.13.2026.12.16.02.00.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:00:06 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Anders Roxell <anders.roxell@linaro.org>
Subject: [PATCH v13 00/33] usb: dwc3: part 2, make the resynced code work
Date: Wed, 16 Dec 2026 10:59:26 +0100
Message-ID: <20261216095959.2079218-1-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 11:31:20 +0000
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This is part two of two. It applies on top of part one [1], which resets
the DWC3 driver and imports it up to Linux v6.16. Part one alone breaks
the build for every board that enables DWC3. This part adds back the
U-Boot glue, the XHCI and UDC updates and the build fixes, so the tree
builds and the gadget works again. It builds on Jerome's work [2].

The two parts have to go in together, on top of next (673981ba9307).
I resend part one as v13 too, because the v10 patches do not apply on
next with plain git am anymore.

The resynced epautoconf matches endpoints on their caps field instead of
on their name. Five UDC drivers never filled that in, so each one gets a
patch next to its other fixup: at91_udc, atmel_usba_udc, ci_udc, musb-new
and mtu3. With those and dwc2, every UDC driver in the tree sets caps.

The last two patches turn off SPL partition support in
am65x_evm_r5_usbdfu and imx6dl_mamoj. After the resync their SPL is a
bit too big, and CI failed on them with v12.

Build tested one board per driver: every DWC3 glue layer in the tree,
dwc3 on riscv (spacemit_k1), RK3588 and RK3399, the AM62 R5 SPL and DFU
configs, dwc2 with and without DM_USB_GADGET, at91_udc, atmel_usba_udc,
ci_udc with SPL SDP, musb-new on sunxi and in the am335x_evm SPL, and
mtu3. 34 boards, no compiler warnings.

Ilias found a few bisect gaps, so I built eleven of the boards at every
patch. Gadget configs build again from patch 21, the other UDC drivers
from their own fixup patch.

Tested on hardware with v10, per vendor:

- AMD/Xilinx: Love tested and sent a Tested-by.
- TI: DFU and ums on BeagleBoard-X15 (me), and on AM62p and BeaglePlay
  (Anshul).
- NXP: ci_udc with ums on an i.MX93 board (me).
- Amlogic: gadget and host on Khadas VIM3 (Mattijs).
- Rockchip: host on RK3399 Puma, same as master (Quentin). RK3588
  Tiger had two regressions, see below.

Tested on hardware with v11:

- NXP: ci_udc with ums on i.MX93, chainloaded from the vendor U-Boot.
  Three ums rounds, the host read 64 MiB each time. It needs usbotg1 in
  peripheral mode.
- TI: dwc3 ums on BeagleBoard-X15, the host enumerates it at high
  speed. That is where I found the event buffer bug in patch 16.
- Rockchip: host on RK3399 Puma and RK3588 Tiger (Quentin). The two
  Tiger regressions from v10 are gone, and he sent a Tested-by:

  Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3399 Puma usbdrd_dwc3_1
  Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger usb_host1_xhci + usb_host2_xhci
- Rockchip: host and gadget on RK3576, a Flipper One and an RK3576 EVB1
  (Alexey). No regressions against master, and he sent a Tested-by:

  Tested-by: Alexey Charkov <alchark@flipper.net> # Rockchip RK3576

v12 only had review fixes, and they do not change what the code does.
So the v11 hardware tests above still hold. I also ran dwc3 ums on
BeagleBoard-X15 with v12. The host enumerates it at high speed, and
what it reads back matches what U-Boot wrote to the card. ci_udc ums on
i.MX93, chainloaded like for v11, works too.

v13 does not change the driver code, and I did not test it on hardware.

One thing is still open.

Anshul sees a single "unknown endpoint event 0" line on AM62p during
enumeration. I got the same line on the X15 from the event buffer bug
that patch 16 fixes. I think it is the same on AM62p, but I have not
tested it.

The branch has both parts [3].

[1] part one, subject: [PATCH v13 00/63] usb: dwc3: part 1, reset and
    import from Linux v6.16
[2] Jerome's adaptation work: https://lore.kernel.org/all/20251121153812.2076440-1-jerome.forissier@linaro.org/
[3] https://github.com/roxell/u-boot/tree/usb_dwc3_sync_v13
[4] v12 part two: https://lore.kernel.org/u-boot/20261121115335.548142-1-anders.roxell@linaro.org/

v12 -> v13:
- Rebased on next (673981ba9307). I resend part one as v13 too.
- New patches 32 and 33: turn off SPL partition support in
  am65x_evm_r5_usbdfu and imx6dl_mamoj, so their SPL fits again.
  (Tom, Marek)

Older changes are listed in v12 [4].

Cheers,
Anders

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

 arch/x86/include/asm/io.h                 |    2 +
 configs/am65x_evm_r5_usbdfu_defconfig     |    2 +
 configs/imx6dl_mamoj_defconfig            |    2 +
 drivers/phy/cadence/phy-cadence-sierra.c  |   18 -
 drivers/phy/cadence/phy-cadence-torrent.c |    2 -
 drivers/usb/cdns3/ep0.c                   |    8 +-
 drivers/usb/dwc3/Makefile                 |   11 +-
 drivers/usb/dwc3/core.c                   | 1774 +++++----------------
 drivers/usb/dwc3/core.h                   |   39 +-
 drivers/usb/dwc3/dwc3-am62.c              |  424 +----
 drivers/usb/dwc3/dwc3-generic.c           |    8 +-
 drivers/usb/dwc3/dwc3-layerscape.c        |    8 +-
 drivers/usb/dwc3/dwc3-omap.c              |    2 -
 drivers/usb/dwc3/ep0.c                    |  117 +-
 drivers/usb/dwc3/gadget.c                 |  727 ++-------
 drivers/usb/dwc3/gadget.h                 |    4 +-
 drivers/usb/dwc3/io.h                     |   36 +-
 drivers/usb/dwc3/ti_usb_phy.c             |    2 -
 drivers/usb/gadget/at91_udc.c             |   83 +-
 drivers/usb/gadget/atmel_usba_udc.c       |  106 +-
 drivers/usb/gadget/ci_udc.c               |   92 +-
 drivers/usb/gadget/composite.c            |    2 +-
 drivers/usb/gadget/dwc2_udc_otg.c         |   89 +-
 drivers/usb/gadget/epautoconf.c           |    2 -
 drivers/usb/gadget/ether.c                |   21 +-
 drivers/usb/gadget/f_acm.c                |   20 +-
 drivers/usb/gadget/f_fastboot.c           |   10 +-
 drivers/usb/gadget/f_mass_storage.c       |    5 +-
 drivers/usb/gadget/f_rockusb.c            |   11 +-
 drivers/usb/gadget/f_sdp.c                |   12 +-
 drivers/usb/gadget/f_thor.c               |   19 +-
 drivers/usb/gadget/udc/Makefile           |    1 +
 drivers/usb/gadget/udc/udc-core.c         |  935 ++---------
 drivers/usb/host/xhci-dwc3.c              |    4 +-
 drivers/usb/mtu3/mtu3_gadget.c            |   10 +
 drivers/usb/mtu3/mtu3_gadget_ep0.c        |   16 +-
 drivers/usb/musb-new/musb_gadget.c        |   21 +-
 drivers/usb/musb-new/musb_gadget_ep0.c    |   24 +-
 drivers/usb/musb-new/musb_uboot.c         |   53 +-
 include/dm/device_compat.h                |   11 +
 include/dm/read.h                         |   51 +
 include/linux/usb/ch9.h                   |   25 +-
 include/linux/usb/dwc3.h                  |    1 -
 include/linux/usb/gadget.h                |  529 ++----
 include/linux/usb/phy.h                   |   57 +
 include/reset.h                           |   32 +
 46 files changed, 1409 insertions(+), 4019 deletions(-)

-- 
2.53.0

